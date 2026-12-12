using System.Data;
using System.IO;
using System.Text.Json;
using MySqlConnector;

namespace WpfApp;

public sealed record AdminSession(int Id, string Name, string Email);
internal sealed record DashboardCounts(long Users, long Movies, long Buffet);
internal sealed record LoadResult(DataTable Data, DashboardCounts Counts);
internal sealed record FilmDependencies(long Screenings, long Bookings);

internal static class Database
{
    // A minta szerinti közvetlen ADO.NET kapcsolat, külön konfigurációban.
    private static string ConnectionString
    {
        get
        {
            var env = Environment.GetEnvironmentVariable("MIDNIGHT_DB_CONNECTION");
            if (!string.IsNullOrWhiteSpace(env)) return Configure(env);
            string path = Path.Combine(AppContext.BaseDirectory, "appsettings.json");
            using var json = JsonDocument.Parse(File.ReadAllText(path));
            return Configure(json.RootElement.GetProperty("ConnectionString").GetString()
                ?? throw new InvalidOperationException("Hiányzik az adatbázis kapcsolati karakterlánca."));
        }
    }
    private static string Configure(string connectionString)
    {
        // Az UPDATE az egyező sorokat számolja akkor is, ha az értékek nem változtak.
        var builder = new MySqlConnectionStringBuilder(connectionString) { UseAffectedRows = false };
        return builder.ConnectionString;
    }
    private static async Task<MySqlConnection> OpenAsync()
    {
        var conn = new MySqlConnection(ConnectionString);
        try { await conn.OpenAsync(); return conn; }
        catch { conn.Dispose(); throw; }
    }
    private static MySqlCommand Command(MySqlConnection conn, string sql, MySqlTransaction? tx = null,
        params (string Key, object? Value)[] parameters)
    {
        var cmd = new MySqlCommand(sql, conn) { Transaction = tx };
        foreach (var (key, value) in parameters) cmd.Parameters.AddWithValue(key, value ?? DBNull.Value);
        return cmd;
    }

    public static async Task<AdminSession?> LoginAsync(string email, string password)
    {
        using var conn = await OpenAsync();
        // A weboldal jelenlegi adatmodellje egyszerű szövegként tárolja a jelszót.
        // BINARY: pontos, kis- és nagybetűérzékeny jelszó- és szerepkör-ellenőrzés.
        const string sql = "SELECT id, nev, emailcim FROM regisztracio WHERE emailcim = @email AND BINARY jelszo = BINARY @password AND BINARY szerepkor = 'admin' LIMIT 1";
        using var cmd = Command(conn, sql, null, ("@email", email), ("@password", password));
        using var reader = await cmd.ExecuteReaderAsync();
        if (!await reader.ReadAsync()) return null;
        return new AdminSession(reader.GetInt32(0), reader.GetString(1), reader.GetString(2));
    }
    private static async Task RequireAdminAsync(MySqlConnection conn, AdminSession admin, MySqlTransaction? tx = null)
    {
        string sql = "SELECT szerepkor FROM regisztracio WHERE id = @id" + (tx is null ? "" : " FOR UPDATE");
        using var cmd = Command(conn, sql, tx, ("@id", admin.Id));
        if (!string.Equals(await cmd.ExecuteScalarAsync() as string, "admin", StringComparison.Ordinal))
            throw new UnauthorizedAccessException("Az adminisztrátori jogosultságod megszűnt. Jelentkezz be újra!");
    }
    public static async Task<LoadResult> LoadAsync(AdminSession admin, SectionInfo section)
    {
        using var conn = await OpenAsync();
        await RequireAdminAsync(conn, admin);
        var table = new DataTable { Locale = System.Globalization.CultureInfo.GetCultureInfo("hu-HU") };
        using (var cmd = Command(conn, section.SelectSql))
        using (var reader = await cmd.ExecuteReaderAsync())
        {
            table.Load(reader);
        }
        using var countCmd = Command(conn, "SELECT (SELECT COUNT(*) FROM regisztracio), (SELECT COUNT(*) FROM filmek), (SELECT COUNT(*) FROM bufe_termek)");
        using var countReader = await countCmd.ExecuteReaderAsync();
        await countReader.ReadAsync();
        return new LoadResult(table, new DashboardCounts(countReader.GetInt64(0), countReader.GetInt64(1), countReader.GetInt64(2)));
    }
    public static async Task SaveAsync(AdminSession admin, SectionInfo section, int? id, Dictionary<string, object?> values)
    {
        if (id is null && !section.CanAdd) throw new InvalidOperationException("Ebben a részben nem lehet új rekordot létrehozni.");
        if (section.Section == Section.Users && id == admin.Id && !object.Equals(values["szerepkor"], "admin"))
            throw new InvalidOperationException("A saját adminisztrátori szerepköröd nem vonhatod vissza.");
        using var conn = await OpenAsync();
        // A régi büfé táblában nincs AUTO_INCREMENT; a sorosítható tranzakció védi az ID-kiosztást.
        using var tx = await conn.BeginTransactionAsync(IsolationLevel.Serializable);
        await RequireAdminAsync(conn, admin, tx);
        // A dinamikus oszlopnevek kizárólag a Sections.cs rögzített listájából jönnek.
        var keys = section.Fields.Select(f => f.Key).ToList();
        var args = keys.Select(k => ("@" + k, values[k])).ToList();
        string sql;
        if (id.HasValue)
        {
            args.Add(("@id", id.Value));
            sql = $"UPDATE `{section.Table}` SET {string.Join(", ", keys.Select(k => $"`{k}` = @{k}"))} WHERE `{section.Id}` = @id";
        }
        else
        {
            if (section.Section == Section.Buffet)
            {
                // Újabb, AUTO_INCREMENT-es sémával is együttműködik.
                using var meta = Command(conn, "SELECT EXTRA FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'bufe_termek' AND COLUMN_NAME = 'id'", tx);
                string extra = Convert.ToString(await meta.ExecuteScalarAsync()) ?? "";
                if (!extra.Contains("auto_increment", StringComparison.OrdinalIgnoreCase))
                {
                    using var next = Command(conn, "SELECT COALESCE(MAX(id), 0) + 1 FROM bufe_termek", tx);
                    int nextId = Convert.ToInt32(await next.ExecuteScalarAsync());
                    keys.Insert(0, "id");
                    args.Add(("@id", nextId));
                }
            }
            sql = $"INSERT INTO `{section.Table}` ({string.Join(", ", keys.Select(k => $"`{k}`"))}) VALUES ({string.Join(", ", keys.Select(k => "@" + k))})";
        }
        using var cmd = Command(conn, sql, tx, args.ToArray());
        int affected = await cmd.ExecuteNonQueryAsync();
        if (affected != 1) throw new InvalidOperationException(affected == 0 ? "A rekord már nem található. Frissítsd a listát!" : "Több rekord rendelkezik azonos ID-val. A művelet visszavonva.");
        await tx.CommitAsync();
    }
    public static async Task<FilmDependencies> GetFilmDependenciesAsync(AdminSession admin, int filmId)
    {
        using var conn = await OpenAsync();
        await RequireAdminAsync(conn, admin);
        return await CountDependenciesAsync(conn, filmId, null);
    }
    private static async Task<FilmDependencies> CountDependenciesAsync(MySqlConnection conn, int filmId, MySqlTransaction? tx)
    {
        const string sql = "SELECT (SELECT COUNT(*) FROM vetitesek WHERE film_id = @id), (SELECT COUNT(*) FROM foglalt_helyek f JOIN vetitesek v ON v.vetites_id = f.vetites_id WHERE v.film_id = @id)";
        using var cmd = Command(conn, sql, tx, ("@id", filmId));
        using var reader = await cmd.ExecuteReaderAsync();
        await reader.ReadAsync();
        return new FilmDependencies(reader.GetInt64(0), reader.GetInt64(1));
    }
    public static async Task DeleteAsync(AdminSession admin, SectionInfo section, int id, FilmDependencies? confirmed = null)
    {
        if (section.Section == Section.Users && id == admin.Id)
            throw new InvalidOperationException("A saját, bejelentkezett fiókodat nem törölheted.");
        using var conn = await OpenAsync();
        using var tx = await conn.BeginTransactionAsync(IsolationLevel.Serializable);
        await RequireAdminAsync(conn, admin, tx);
        if (section.Section == Section.Movies)
        {
            var actual = await CountDependenciesAsync(conn, id, tx);
            if (actual != confirmed) throw new InvalidOperationException("A kapcsolódó vetítések vagy foglalások megváltoztak. Indítsd újra a törlést!");
            // Csak az admin külön jóváhagyásával törlünk kapcsolódó vetítést / foglalást.
            if (actual.Screenings > 0)
            {
                using var bookings = Command(conn, "DELETE f FROM foglalt_helyek f JOIN vetitesek v ON v.vetites_id = f.vetites_id WHERE v.film_id = @id", tx, ("@id", id));
                await bookings.ExecuteNonQueryAsync();
                using var screenings = Command(conn, "DELETE FROM vetitesek WHERE film_id = @id", tx, ("@id", id));
                await screenings.ExecuteNonQueryAsync();
            }
        }
        using var cmd = Command(conn, $"DELETE FROM `{section.Table}` WHERE `{section.Id}` = @id", tx, ("@id", id));
        int affected = await cmd.ExecuteNonQueryAsync();
        if (affected != 1) throw new InvalidOperationException(affected == 0 ? "A rekord már nem található." : "Több rekord rendelkezik azonos ID-val. A művelet visszavonva.");
        await tx.CommitAsync();
    }
    public static string FriendlyError(Exception ex) => ex switch
    {
        MySqlException { Number: 1045 } => "Az adatbázis elutasította a kapcsolatot. Ellenőrizd az appsettings.json fájlban a MySQL felhasználót és jelszót.",
        MySqlException { Number: 1049 } => "Nem található a mozi adatbázis. Importáld az SQL-fájlt, vagy ellenőrizd az adatbázis nevét.",
        MySqlException { Number: 1062 } => "Ez az e-mail-cím, telefonszám vagy azonosító már létezik az adatbázisban.",
        MySqlException { Number: 1451 } => "A rekord más adatokhoz kapcsolódik, ezért nem törölhető.",
        MySqlException { Number: 1205 or 1213 } => "Egy másik művelet zárolta az adatokat. Frissítsd a listát, majd próbáld újra.",
        MySqlException { Number: 0 or 1042 or 2002 or 2003 } => "Nem sikerült kapcsolódni a MySQL/MariaDB szerverhez. Ellenőrizd, fut-e, és helyes-e a cím/port.",
        MySqlException { Number: 1146 or 1054 } => "Az adatbázis szerkezete nem egyezik a projekt SQL-fájljával. Ellenőrizd a táblákat és oszlopokat.",
        FileNotFoundException => "Nem található az appsettings.json konfigurációs fájl.",
        JsonException => "Az appsettings.json fájl nem érvényes JSON.",
        _ => ex.Message
    };
}
