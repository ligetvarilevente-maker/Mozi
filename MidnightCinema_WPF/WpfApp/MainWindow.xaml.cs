using System.ComponentModel;
using System.Data;
using System.Globalization;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Data;
using System.Windows.Media;
using System.Windows.Input;

namespace WpfApp;

public partial class MainWindow : Window
{
    private readonly AdminSession admin;
    private SectionInfo section = SectionInfo.Get(Section.Users);
    private DataTable? table;
    private bool busy, configuring = true;
    private string sortKey = "nev";
    private bool descending;
    public MainWindow(AdminSession admin)
    {
        this.admin = admin;
        InitializeComponent();
        AdminName.Text = admin.Name.Trim();
        AdminEmail.Text = admin.Email;
        Loaded += async (_, _) => await ChangeSectionAsync(Section.Users);
    }
    private void SetBusy(bool value)
    {
        busy = value;
        WorkArea.IsEnabled = NavigationPanel.IsEnabled = LogoutButton.IsEnabled = !value;
    }
    private async Task RunAsync(Func<Task> action)
    {
        if (busy) return;
        SetBusy(true);
        try { await action(); }
        catch (UnauthorizedAccessException ex)
        {
            MessageBox.Show(this, ex.Message, "Jogosultság", MessageBoxButton.OK, MessageBoxImage.Warning);
            OpenLogin();
        }
        catch (Exception ex)
        {
            SetStatus(Database.FriendlyError(ex), true);
            MessageBox.Show(this, Database.FriendlyError(ex), "Műveleti hiba", MessageBoxButton.OK, MessageBoxImage.Error);
        }
        finally { SetBusy(false); }
    }
    private void SetStatus(string message, bool error = false)
    {
        StatusText.Text = message;
        StatusText.Foreground = (Brush)FindResource(error ? "Danger" : "Muted");
    }
    private async Task ChangeSectionAsync(Section next)
    {
        await RunAsync(async () =>
        {
            configuring = true;
            section = SectionInfo.Get(next);
            table = null;
            AdatGrid.ItemsSource = null;
            AdatGrid.Columns.Clear();
            UsersButton.Tag = next == Section.Users ? "active" : null;
            MoviesButton.Tag = next == Section.Movies ? "active" : null;
            BuffetButton.Tag = next == Section.Buffet ? "active" : null;
            SectionTitle.Text = section.Title;
            SectionDescription.Text = section.Description;
            AddButton.Visibility = section.CanAdd ? Visibility.Visible : Visibility.Collapsed;
            AddButton.Content = next == Section.Movies ? "+ Új film" : "+ Új termék";
            AddButton.IsEnabled = false;
            EditButton.IsEnabled = DeleteButton.IsEnabled = false;
            SearchBox.Clear();
            FilterBox1.ItemsSource = null;
            FilterBox2.ItemsSource = null;
            FilterLabel1.Text = section.Filters[0].Label;
            FilterLabel2.Text = section.Filters[1].Label;
            SortBox.ItemsSource = section.Sorts;
            SortBox.SelectedIndex = 0;
            sortKey = section.Sorts[0].Key;
            descending = section.Sorts[0].Descending;
            foreach (var column in section.Columns)
            {
                var binding = new Binding($"[{column.Key}]") { Mode = BindingMode.OneWay, TargetNullValue = "—" };
                if (column.Format is not null) binding.StringFormat = "{0:" + column.Format + "}";
                var style = new Style(typeof(TextBlock));
                style.Setters.Add(new Setter(TextBlock.TextTrimmingProperty, TextTrimming.CharacterEllipsis));
                style.Setters.Add(new Setter(FrameworkElement.ToolTipProperty, new Binding($"[{column.Key}]")));
                AdatGrid.Columns.Add(new DataGridTextColumn
                {
                    Header = column.Label, Binding = binding, SortMemberPath = column.Key,
                    Width = column.Stretch ? new DataGridLength(1, DataGridLengthUnitType.Star) : new DataGridLength(column.Width),
                    MinWidth = column.Width, ElementStyle = style
                });
            }
            configuring = false;
            await LoadAsync();
        });
    }
    private async Task LoadAsync(string? successMessage = null)
    {
        SetStatus("Adatok lekérése…");
        ConnectionStatus.Text = "Kapcsolódás…";
        EmptyText.Text = "Adatok betöltése…";
        EmptyText.Visibility = table is null ? Visibility.Visible : Visibility.Collapsed;
        try
        {
            var result = await Database.LoadAsync(admin, section);
            table = result.Data;
            UserCount.Text = result.Counts.Users.ToString("N0");
            MovieCount.Text = result.Counts.Movies.ToString("N0");
            BuffetCount.Text = result.Counts.Buffet.ToString("N0");
            configuring = true;
            try
            {
                PopulateFilter(FilterBox1, section.Filters[0]);
                PopulateFilter(FilterBox2, section.Filters[1]);
            }
            finally { configuring = false; }
            ApplyFilters();
            AddButton.IsEnabled = section.CanAdd;
            ConnectionStatus.Text = "Adatbázis csatlakoztatva";
            ConnectionStatus.Foreground = (Brush)FindResource("Success");
            SetStatus(successMessage ?? $"Frissítve: {DateTime.Now:HH:mm:ss}");
        }
        catch
        {
            ConnectionStatus.Text = "Kapcsolati vagy lekérési hiba";
            ConnectionStatus.Foreground = (Brush)FindResource("Danger");
            EmptyText.Text = "A betöltés nem sikerült. Kattints a Frissítés gombra.";
            throw;
        }
    }
    private void PopulateFilter(ComboBox combo, Filter filter)
    {
        string? selected = (combo.SelectedItem as FilterOption)?.Value;
        var values = table!.Rows.Cast<DataRow>().Select(r => Display.FilterValue(r, filter)).Where(s => s.Length > 0)
            .Distinct().OrderBy(s => s, StringComparer.CurrentCultureIgnoreCase);
        var items = new List<FilterOption> { new("Mindegyik", null) };
        items.AddRange(values.Select(v => new FilterOption(Display.FilterLabel(filter.Key, v), v)));
        combo.ItemsSource = items;
        combo.SelectedItem = items.FirstOrDefault(x => x.Value == selected) ?? items[0];
    }
    private void ApplyFilters()
    {
        if (configuring || table is null) return;
        var selected1 = (FilterBox1.SelectedItem as FilterOption)?.Value;
        var selected2 = (FilterBox2.SelectedItem as FilterOption)?.Value;
        string search = SearchBox.Text.Trim();
        var compare = CultureInfo.CurrentCulture.CompareInfo;
        bool Match(string value) => compare.IndexOf(value, search, CompareOptions.IgnoreCase | CompareOptions.IgnoreNonSpace) >= 0;
        var filtered = table.Clone();
        foreach (DataRow row in table.Rows)
        {
            if (selected1 is not null && Display.FilterValue(row, section.Filters[0]) != selected1) continue;
            if (selected2 is not null && Display.FilterValue(row, section.Filters[1]) != selected2) continue;
            if (search.Length > 0 && !section.Columns.Any(c => Match(Display.Text(row[c.Key])) || Match(Display.FilterLabel(c.Key, Display.Text(row[c.Key]))))) continue;
            filtered.ImportRow(row);
        }
        // A DataTable megőrzi a számos és dátumos oszlopok valódi típusát, ezért a rendezés helyes.
        filtered.DefaultView.Sort = $"[{sortKey}] {(descending ? "DESC" : "ASC")}" + (sortKey == section.Id ? "" : $", [{section.Id}] ASC");
        AdatGrid.ItemsSource = filtered.DefaultView;
        foreach (var col in AdatGrid.Columns)
            col.SortDirection = col.SortMemberPath == sortKey ? (descending ? ListSortDirection.Descending : ListSortDirection.Ascending) : null;
        RecordCount.Text = $"{filtered.Rows.Count:N0} / {table.Rows.Count:N0} rekord";
        EmptyText.Text = "Nincs a keresésnek megfelelő találat.";
        EmptyText.Visibility = filtered.Rows.Count == 0 ? Visibility.Visible : Visibility.Collapsed;
        UpdateSelection();
    }
    private void UpdateSelection()
    {
        if (EditButton is null || DeleteButton is null || AdatGrid is null) return;
        EditButton.IsEnabled = AdatGrid.SelectedItem is DataRowView;
        DeleteButton.IsEnabled = AdatGrid.SelectedItem is DataRowView row && !(section.Section == Section.Users && Convert.ToInt32(row[section.Id]) == admin.Id);
    }
    private void Search_Changed(object sender, TextChangedEventArgs e) => ApplyFilters();
    private void Filter_Changed(object sender, SelectionChangedEventArgs e) => ApplyFilters();
    private void Sort_Changed(object sender, SelectionChangedEventArgs e)
    {
        if (configuring || SortBox.SelectedItem is not SortOption sort) return;
        sortKey = sort.Key; descending = sort.Descending; ApplyFilters();
    }
    private void Grid_Sorting(object sender, DataGridSortingEventArgs e)
    {
        e.Handled = true;
        if (table is null) return;
        descending = sortKey == e.Column.SortMemberPath && !descending;
        sortKey = e.Column.SortMemberPath;
        configuring = true;
        SortBox.SelectedItem = section.Sorts.FirstOrDefault(s => s.Key == sortKey && s.Descending == descending);
        configuring = false;
        ApplyFilters();
    }
    // A Border lekerekítése önmagában nem vágja le a gyermekelemeket.
    // Az egész táblázatot a keret belső sugarához igazítjuk, átméretezéskor is.
    private void TableSurface_SizeChanged(object sender, SizeChangedEventArgs e)
    {
        var surface = (Grid)sender;
        double radius = Math.Min(13, Math.Min(e.NewSize.Width, e.NewSize.Height) / 2);
        surface.Clip = new RectangleGeometry(new Rect(e.NewSize), radius, radius);
    }

    // Normál görgő: függőleges görgetés; Shift + görgő: vízszintes görgetés.
    // A görgetősávok nem láthatók, de a teljes tábla elérhető marad.
    private void Grid_PreviewMouseWheel(object sender, MouseWheelEventArgs e)
    {
        if ((Keyboard.Modifiers & ModifierKeys.Shift) == 0) return;
        var viewer = FindScrollViewer(AdatGrid);
        if (viewer is null) return;
        viewer.ScrollToHorizontalOffset(viewer.HorizontalOffset - e.Delta);
        e.Handled = true;
    }

    private static ScrollViewer? FindScrollViewer(DependencyObject parent)
    {
        if (parent is ScrollViewer viewer) return viewer;
        for (int i = 0; i < VisualTreeHelper.GetChildrenCount(parent); i++)
        {
            var result = FindScrollViewer(VisualTreeHelper.GetChild(parent, i));
            if (result is not null) return result;
        }
        return null;
    }

    private void Grid_SelectionChanged(object sender, SelectionChangedEventArgs e) => UpdateSelection();
    private async void Users_Click(object sender, RoutedEventArgs e) => await ChangeSectionAsync(Section.Users);
    private async void Movies_Click(object sender, RoutedEventArgs e) => await ChangeSectionAsync(Section.Movies);
    private async void Buffet_Click(object sender, RoutedEventArgs e) => await ChangeSectionAsync(Section.Buffet);
    private async void Refresh_Click(object sender, RoutedEventArgs e) => await RunAsync(() => LoadAsync());
    private void ClearFilters_Click(object sender, RoutedEventArgs e)
    {
        configuring = true;
        SearchBox.Clear(); FilterBox1.SelectedIndex = FilterBox2.SelectedIndex = 0; SortBox.SelectedIndex = 0;
        sortKey = section.Sorts[0].Key; descending = section.Sorts[0].Descending;
        configuring = false; ApplyFilters();
    }
    private async void Add_Click(object sender, RoutedEventArgs e) => await ShowEditorAsync(null);
    private async void Edit_Click(object sender, RoutedEventArgs e)
    {
        if (AdatGrid.SelectedItem is DataRowView row) await ShowEditorAsync(row);
    }
    private async Task ShowEditorAsync(DataRowView? row)
    {
        if (busy || (row is null && !section.CanAdd)) return;
        int? id = row is null ? null : Convert.ToInt32(row[section.Id]);
        var editor = new EditWindow(section, row, admin, id) { Owner = this };
        // Az ablak maga ment, így adatbázishiba esetén a kitöltött mezők megmaradnak.
        if (editor.ShowDialog() == true)
            await RunAsync(() => LoadAsync(id is null ? "Új rekord sikeresen létrehozva." : "Módosítások sikeresen mentve."));
        else if (editor.AccessRevoked) OpenLogin();
    }
    private async void Delete_Click(object sender, RoutedEventArgs e)
    {
        if (AdatGrid.SelectedItem is not DataRowView row) return;
        int id = Convert.ToInt32(row[section.Id]);
        string name = Display.Text(row[section.Section == Section.Movies ? "cim" : "nev"]);
        await RunAsync(async () =>
        {
            FilmDependencies? dependencies = null;
            string extra = "";
            if (section.Section == Section.Movies)
            {
                dependencies = await Database.GetFilmDependenciesAsync(admin, id);
                if (dependencies.Screenings > 0)
                    extra = $"\n\nFIGYELEM: a filmhez {dependencies.Screenings} vetítés és {dependencies.Bookings} helyfoglalás tartozik. Az igen gomb ezek végleges törlését is jóváhagyja.";
            }
            if (MessageBox.Show(this, $"Biztosan törlöd a következő rekordot?\n\n{name} (ID: {id}){extra}\n\nA művelet nem vonható vissza.", "Törlés megerősítése", MessageBoxButton.YesNo, MessageBoxImage.Warning, MessageBoxResult.No) != MessageBoxResult.Yes) return;
            await Database.DeleteAsync(admin, section, id, dependencies);
            await LoadAsync("A rekord sikeresen törölve.");
        });
    }
    private void Logout_Click(object sender, RoutedEventArgs e) => OpenLogin();
    private void OpenLogin()
    {
        var login = new LoginWindow();
        Application.Current.MainWindow = login;
        login.Show();
        Close();
    }
}
