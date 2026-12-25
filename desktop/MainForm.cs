using Microsoft.Web.WebView2.Core;
using Microsoft.Web.WebView2.WinForms;
using System.Diagnostics;
using System.Drawing;

namespace Project365.Desktop;

internal sealed class MainForm : Form
{
    private readonly WebView2 _webView;
    private readonly string _appFile;
    private readonly string _userDataFolder;
    private bool _initialized;

    public MainForm()
    {
        Text = "PROJECT 365";
        Name = "Project365MainWindow";
        StartPosition = FormStartPosition.CenterScreen;
        WindowState = FormWindowState.Maximized;
        FormBorderStyle = FormBorderStyle.Sizable;
        MinimizeBox = true;
        MaximizeBox = true;
        ControlBox = true;
        ShowInTaskbar = true;
        MinimumSize = new Size(980, 680);
        BackColor = Color.FromArgb(10, 16, 29);
        AutoScaleMode = AutoScaleMode.Dpi;

        _appFile = Path.Combine(AppContext.BaseDirectory, "Project365.html");
        var dataRoot = Path.Combine(
            Environment.GetFolderPath(Environment.SpecialFolder.LocalApplicationData),
            "PROJECT 365");
        _userDataFolder = Path.Combine(dataRoot, "WebView2");
        Directory.CreateDirectory(_userDataFolder);

        var iconFile = Path.Combine(AppContext.BaseDirectory, "app.ico");
        if (File.Exists(iconFile))
        {
            try { Icon = new Icon(iconFile); } catch { }
        }

        _webView = new WebView2
        {
            Dock = DockStyle.Fill,
            DefaultBackgroundColor = BackColor,
            AllowExternalDrop = false,
            ZoomFactor = 1.0
        };
        Controls.Add(_webView);
        Load += MainForm_Load;
    }

    private async void MainForm_Load(object? sender, EventArgs e)
    {
        if (_initialized) return;
        _initialized = true;

        if (!File.Exists(_appFile))
        {
            ShowFatalError("The PROJECT 365 application files are incomplete. Repair or reinstall the application.");
            return;
        }

        try
        {
            var environment = await CoreWebView2Environment.CreateAsync(
                browserExecutableFolder: null,
                userDataFolder: _userDataFolder);

            await _webView.EnsureCoreWebView2Async(environment);
            var core = _webView.CoreWebView2;

            core.Settings.AreDefaultContextMenusEnabled = true;
            core.Settings.AreDevToolsEnabled = false;
            core.Settings.IsStatusBarEnabled = false;
            core.Settings.IsZoomControlEnabled = true;
            core.Settings.IsSwipeNavigationEnabled = false;
            core.Settings.AreBrowserAcceleratorKeysEnabled = true;

            core.NewWindowRequested += (_, args) =>
            {
                args.Handled = true;
                OpenExternalUrl(args.Uri);
            };

            core.NavigationStarting += (_, args) =>
            {
                if (Uri.TryCreate(args.Uri, UriKind.Absolute, out var uri) &&
                    uri.Scheme is "http" or "https" or "mailto")
                {
                    args.Cancel = true;
                    OpenExternalUrl(args.Uri);
                }
            };

            core.ProcessFailed += (_, args) =>
            {
                BeginInvoke(new Action(() => MessageBox.Show(
                    this,
                    "The application view stopped unexpectedly. Close and reopen PROJECT 365. Your saved records are stored separately from the installed program files.",
                    "PROJECT 365",
                    MessageBoxButtons.OK,
                    MessageBoxIcon.Warning)));
            };

            core.Navigate(new Uri(_appFile).AbsoluteUri);
        }
        catch (Exception ex)
        {
            var message = "PROJECT 365 could not start its built-in Windows app view.\n\n" +
                          "The Microsoft Edge WebView2 Runtime is required. The installer normally adds it automatically when missing.\n\n" +
                          "Details: " + ex.Message;
            MessageBox.Show(this, message, "PROJECT 365 — Startup problem", MessageBoxButtons.OK, MessageBoxIcon.Error);
            Close();
        }
    }

    private static void OpenExternalUrl(string value)
    {
        if (!Uri.TryCreate(value, UriKind.Absolute, out var uri)) return;
        if (uri.Scheme is not ("http" or "https" or "mailto")) return;

        try
        {
            Process.Start(new ProcessStartInfo(uri.ToString()) { UseShellExecute = true });
        }
        catch (Exception ex)
        {
            MessageBox.Show("Could not open the external link.\n\n" + ex.Message,
                "PROJECT 365", MessageBoxButtons.OK, MessageBoxIcon.Information);
        }
    }

    private void ShowFatalError(string message)
    {
        MessageBox.Show(this, message, "PROJECT 365", MessageBoxButtons.OK, MessageBoxIcon.Error);
        Close();
    }
}