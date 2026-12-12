using System.Globalization;
using System.Windows;

namespace WpfApp;

public partial class App : Application
{
    protected override void OnStartup(StartupEventArgs e)
    {
        CultureInfo.CurrentCulture = CultureInfo.GetCultureInfo("hu-HU");
        CultureInfo.CurrentUICulture = CultureInfo.GetCultureInfo("hu-HU");
        base.OnStartup(e);
    }
}
