using System.Windows;

namespace WpfApp;

public partial class LoginWindow : Window
{
    private bool busy;
    public LoginWindow()
    {
        InitializeComponent();
        Loaded += (_, _) => EmailBox.Focus();
    }

    private async void Login_Click(object sender, RoutedEventArgs e)
    {
        if (busy) return;
        ErrorText.Text = "";
        if (string.IsNullOrWhiteSpace(EmailBox.Text) || PasswordBox.Password.Length == 0)
        {
            ErrorText.Text = "Add meg az e-mail-címet és a jelszót!";
            return;
        }
        busy = true;
        LoginButton.IsEnabled = EmailBox.IsEnabled = PasswordBox.IsEnabled = false;
        LoginButton.Content = "Kapcsolódás…";
        try
        {
            var admin = await Database.LoginAsync(EmailBox.Text.Trim(), PasswordBox.Password);
            if (admin is null)
            {
                ErrorText.Text = "Hibás belépési adatok, vagy nincs adminisztrátori jogosultságod.";
                PasswordBox.Clear();
                return;
            }
            if (!IsLoaded) return;
            PasswordBox.Clear();
            var main = new MainWindow(admin);
            Application.Current.MainWindow = main;
            main.Show();
            Close();
        }
        catch (Exception ex) { ErrorText.Text = Database.FriendlyError(ex); }
        finally
        {
            busy = false;
            LoginButton.IsEnabled = EmailBox.IsEnabled = PasswordBox.IsEnabled = true;
            LoginButton.Content = "Bejelentkezés";
        }
    }
}
