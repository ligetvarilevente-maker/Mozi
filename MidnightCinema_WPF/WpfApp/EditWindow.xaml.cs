using System.Data;
using System.Globalization;
using System.Net.Mail;
using System.Text;
using System.Windows;
using System.Windows.Controls;

namespace WpfApp;

public partial class EditWindow : Window
{
    private readonly SectionInfo section;
    private readonly AdminSession admin;
    private readonly int? id;
    private readonly Dictionary<string, Control> inputs = new();
    private bool saving;
    public bool AccessRevoked { get; private set; }
    internal EditWindow(SectionInfo section, DataRowView? row, AdminSession admin, int? id)
    {
        this.section = section; this.admin = admin; this.id = id;
        InitializeComponent();
        EditorTitle.Text = id is null ? $"Új {section.Singular} felvétele" : $"{char.ToUpper(section.Singular[0], CultureInfo.CurrentCulture)}{section.Singular[1..]} szerkesztése";
        Title = EditorTitle.Text;
        EditorSubtitle.Text = id is null ? "A csillaggal jelölt mezők kötelezőek." : $"Azonosító: {id}  •  A csillaggal jelölt mezők kötelezőek.";
        foreach (var field in section.Fields)
        {
            string value = row is null ? "" : row[field.Key] is DateTime date ? date.ToString("yyyy-MM-dd", CultureInfo.InvariantCulture) : Display.Text(row[field.Key]);
            var label = new TextBlock { Text = field.Label + (field.Required ? " *" : ""), Style = (Style)FindResource("FieldLabel") };
            FormPanel.Children.Add(label);
            Control control;
            if (field.Kind == FieldKind.Choice)
            {
                var choices = field.Choices!.ToList();
                if (!string.IsNullOrEmpty(value) && !choices.Contains(value)) choices.Add(value);
                var combo = new ComboBox { ItemsSource = choices, SelectedItem = value.Length == 0 ? choices[0] : value };
                if (section.Section == Section.Users && id == admin.Id && field.Key == "szerepkor") combo.IsEnabled = false;
                control = combo;
            }
            else
            {
                var textbox = new TextBox { Text = value, MaxLength = field.MaxLength };
                if (field.Kind == FieldKind.Multiline)
                {
                    textbox.AcceptsReturn = true; textbox.TextWrapping = TextWrapping.Wrap; textbox.Height = 115;
                    textbox.VerticalContentAlignment = VerticalAlignment.Top; textbox.VerticalScrollBarVisibility = ScrollBarVisibility.Hidden;
                }
                control = textbox;
            }
            System.Windows.Automation.AutomationProperties.SetName(control, field.Label);
            control.Margin = new Thickness(0, 0, 0, 15);
            inputs.Add(field.Key, control); FormPanel.Children.Add(control);
        }
        Closing += (_, e) => { if (saving) e.Cancel = true; };
    }
    private Dictionary<string, object?> Validate()
    {
        var values = new Dictionary<string, object?>();
        foreach (var field in section.Fields)
        {
            string text = (inputs[field.Key] is TextBox tb ? tb.Text : (inputs[field.Key] as ComboBox)?.SelectedItem?.ToString() ?? "").Trim();
            if (field.Required && text.Length == 0) throw new ArgumentException($"A(z) {field.Label} mező kitöltése kötelező!");
            if (text.Length > field.MaxLength) throw new ArgumentException($"Túl hosszú mező: {field.Label}.");
            if (!field.Required && text.Length == 0) { values[field.Key] = null; continue; }
            switch (field.Kind)
            {
                case FieldKind.Number:
                    if (!int.TryParse(text, NumberStyles.Integer, CultureInfo.CurrentCulture, out int number) || number < field.Minimum)
                        throw new ArgumentException($"A(z) {field.Label} értéke legalább {field.Minimum} egész szám legyen!");
                    values[field.Key] = number; break;
                case FieldKind.Date:
                    if (!DateTime.TryParseExact(text, "yyyy-MM-dd", CultureInfo.InvariantCulture, DateTimeStyles.None, out DateTime date) || date > DateTime.Today || date.Year < 1000)
                        throw new ArgumentException("Érvényes születési dátumot adj meg ÉÉÉÉ-HH-NN formátumban!");
                    values[field.Key] = date.Date; break;
                default:
                    if (field.Key == "emailcim" && (!MailAddress.TryCreate(text, out var address) || address.Address != text)) throw new ArgumentException("Érvényes e-mail-címet adj meg!");
                    if (field.Key == "kep_url" && (!Uri.TryCreate(text, UriKind.Absolute, out var url) || (url.Scheme != "http" && url.Scheme != "https"))) throw new ArgumentException("A kép URL-je http:// vagy https:// kezdetű legyen!");
                    if (field.Key == "leiras" && Encoding.UTF8.GetByteCount(text) > 65535) throw new ArgumentException("A leírás túl hosszú az adatbázis TEXT mezőjéhez.");
                    values[field.Key] = text; break;
            }
        }
        return values;
    }
    private async void Save_Click(object sender, RoutedEventArgs e)
    {
        if (saving) return;
        EditorError.Text = "";
        try
        {
            var values = Validate();
            saving = true;
            SaveButton.IsEnabled = CancelButton.IsEnabled = FormPanel.IsEnabled = false;
            SaveButton.Content = "Mentés…";
            await Database.SaveAsync(admin, section, id, values);
            saving = false;
            DialogResult = true;
        }
        catch (UnauthorizedAccessException ex)
        {
            AccessRevoked = true;
            MessageBox.Show(this, ex.Message, "Jogosultság", MessageBoxButton.OK, MessageBoxImage.Warning);
            saving = false; DialogResult = false;
        }
        catch (Exception ex) { EditorError.Text = Database.FriendlyError(ex); }
        finally
        {
            saving = false; SaveButton.IsEnabled = CancelButton.IsEnabled = FormPanel.IsEnabled = true; SaveButton.Content = "Mentés";
        }
    }
}
