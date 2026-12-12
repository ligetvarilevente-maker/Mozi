using System.Data;
using System.Globalization;

namespace WpfApp;

internal enum Section { Users, Movies, Buffet }
internal enum FieldKind { Text, Number, Date, Choice, Multiline }
internal sealed record Field(string Key, string Label, FieldKind Kind = FieldKind.Text,
    int MaxLength = 100, bool Required = true, string[]? Choices = null, int Minimum = 0);
internal sealed record Column(string Key, string Label, double Width, bool Stretch = false, string? Format = null);
internal sealed record Filter(string Key, string Label, bool YearOnly = false);
internal sealed record SortOption(string Label, string Key, bool Descending = false);
internal sealed record FilterOption(string Label, string? Value);

internal sealed record SectionInfo(Section Section, string Title, string Singular, string Description,
    string Table, string Id, Column[] Columns, Field[] Fields, Filter[] Filters, SortOption[] Sorts, bool CanAdd)
{
    public string SelectSql => $"SELECT {string.Join(", ", Columns.Select(c => $"`{c.Key}`"))} FROM `{Table}` ORDER BY `{Id}`";
    public static SectionInfo Get(Section section) => section switch
    {
        Section.Users => new(section, "Felhasználók", "felhasználó", "Fiókok, elérhetőségek és szerepkörök kezelése.",
            "regisztracio", "id",
            [new("id", "ID", 58), new("nev", "Név", 150, true), new("emailcim", "E-mail-cím", 190, true),
             new("telszam", "Telefonszám", 122), new("szuletesi_datum", "Születési dátum", 120, Format: "yyyy.MM.dd."),
             new("szerepkor", "Szerepkör", 100), new("regisztralt_datum", "Regisztráció", 142, Format: "yyyy.MM.dd. HH:mm")],
            [new("nev", "Teljes név", MaxLength: 100), new("emailcim", "E-mail-cím", MaxLength: 150),
             new("telszam", "Telefonszám", MaxLength: 30), new("szuletesi_datum", "Születési dátum (ÉÉÉÉ-HH-NN)", FieldKind.Date),
             new("szerepkor", "Szerepkör", FieldKind.Choice, 20, Choices: ["user", "admin"])],
            [new("szerepkor", "Szerepkör"), new("szuletesi_datum", "Születési év", true)],
            [new("Név (A–Z)", "nev"), new("Név (Z–A)", "nev", true), new("Legújabb regisztráció", "regisztralt_datum", true),
             new("Legrégebbi regisztráció", "regisztralt_datum"), new("ID (növekvő)", "id")], false),
        Section.Movies => new(section, "Filmek", "film", "Filmcímek, műfajok, korhatárok és leírások kezelése.",
            "filmek", "film_id",
            [new("film_id", "ID", 58), new("cim", "Cím", 200, true), new("mufaj", "Műfaj", 145),
             new("hossz_perc", "Hossz (perc)", 105), new("korhatar", "Korhatár", 90), new("leiras", "Leírás", 240, true)],
            [new("cim", "Film címe", MaxLength: 100), new("mufaj", "Műfaj", MaxLength: 50),
             new("hossz_perc", "Játékidő (perc)", FieldKind.Number, Minimum: 1), new("korhatar", "Korhatár (év)", FieldKind.Number),
             new("leiras", "Leírás", FieldKind.Multiline, 16000, false)],
            [new("mufaj", "Műfaj"), new("korhatar", "Korhatár")],
            [new("ID (növekvő)", "film_id"), new("Cím (A–Z)", "cim"), new("Cím (Z–A)", "cim", true),
             new("Rövidebb filmek elöl", "hossz_perc"), new("Hosszabb filmek elöl", "hossz_perc", true),
             new("Korhatár (növekvő)", "korhatar")], true),
        _ => new(section, "Büfétermékek", "büfétermék", "Terméknevek, ízek, méretek, kategóriák és árak kezelése.",
            "bufe_termek", "id",
            [new("id", "ID", 58), new("nev", "Termék", 140, true), new("fajta", "Fajta / íz", 155, true),
             new("meret", "Méret", 100), new("ar", "Ár (Ft)", 100, Format: "N0"), new("kategoria", "Kategória", 100),
             new("kep_url", "Kép URL", 180, true)],
            [new("nev", "Terméknév", MaxLength: 50), new("fajta", "Fajta / íz", MaxLength: 50), new("meret", "Méret (pl. kicsi, kozepes, nagy)", MaxLength: 20),
             new("ar", "Ár (Ft)", FieldKind.Number), new("kategoria", "Kategória", FieldKind.Choice, 20, Choices: ["sos", "ital", "szosz", "edes"]),
             new("kep_url", "Kép URL (nem kötelező)", MaxLength: 255, Required: false)],
            [new("kategoria", "Kategória"), new("meret", "Méret")],
            [new("ID (növekvő)", "id"), new("Név (A–Z)", "nev"), new("Név (Z–A)", "nev", true),
             new("Ár (növekvő)", "ar"), new("Ár (csökkenő)", "ar", true)], true)
    };
}

internal static class Display
{
    public static string Text(object? value) => value switch
    {
        null or DBNull => "",
        DateTime date => date.ToString("yyyy-MM-dd HH:mm:ss", CultureInfo.InvariantCulture),
        _ => Convert.ToString(value, CultureInfo.CurrentCulture) ?? ""
    };
    public static string FilterValue(DataRow row, Filter filter) => filter.YearOnly && row[filter.Key] is DateTime date
        ? date.Year.ToString(CultureInfo.InvariantCulture) : Text(row[filter.Key]);
    public static string FilterLabel(string key, string value) => (key, value) switch
    {
        ("szerepkor", "admin") => "Adminisztrátor", ("szerepkor", "user") => "Felhasználó",
        ("kategoria", "sos") => "Sós", ("kategoria", "szosz") => "Szósz",
        ("kategoria", "edes") => "Édes", ("kategoria", "ital") => "Ital",
        ("meret", "kozepes") => "Közepes", ("meret", "kicsi") => "Kicsi", ("meret", "nagy") => "Nagy",
        _ => value
    };
}
