// Local-Notes.exe: Local Notes for Windows in a single file.
//
//   Local-Notes.exe              open Local Notes. When run from anywhere but its install folder
//                                (for example Downloads), it first offers to install itself.
//   Local-Notes.exe --install    install for the current user without asking (no admin rights needed)
//   Local-Notes.exe --uninstall  remove the program again (Settings > Apps uses this). Notes are kept.
//
// Local Notes is a web page embedded in this program. The program writes the page to one fixed place,
// %LOCALAPPDATA%\LocalNotes\Local-Notes.html, and opens it in an Edge app window. The page always opens
// from the same place, so the browser keeps its notes storage between launches. Nothing is uploaded
// and nothing is sent anywhere: the page itself blocks all network connections.
using System;
using System.Diagnostics;
using System.IO;
using System.Reflection;
using System.Runtime.InteropServices;
using System.Text;
using System.Windows.Forms;
using Microsoft.Win32;

[assembly: AssemblyTitle("Local Notes")]
[assembly: AssemblyProduct("Local Notes")]
[assembly: AssemblyDescription("Notes and to-dos that stay on your computer.")]
[assembly: AssemblyCompany("Naga15")]
[assembly: AssemblyCopyright("MIT licence")]
[assembly: AssemblyVersion("1.0.0.0")]
[assembly: AssemblyFileVersion("1.0.0.0")]

static class Launcher
{
    const string AppName = "Local Notes", ExeName = "Local-Notes.exe", Version = "1.0.0";
    const string RepoUrl = "https://github.com/Naga15/local-notes";
    static readonly string Local = Environment.GetFolderPath(Environment.SpecialFolder.LocalApplicationData);
    static readonly string InstallDir = Path.Combine(Local, @"Programs\Local Notes");
    static readonly string InstalledExe = Path.Combine(InstallDir, ExeName);
    static readonly string PageDir = Path.Combine(Local, "LocalNotes");
    static readonly string PageFile = Path.Combine(PageDir, "Local-Notes.html");

    [STAThread]
    static int Main(string[] args)
    {
        string dryRunOut = null;
        bool install = false, uninstall = false, quiet = false;
        foreach (string a in args)
        {
            if (a.StartsWith("--dry-run=")) dryRunOut = a.Substring(10);
            else if (a == "--install") install = true;
            else if (a == "--uninstall") uninstall = true;
            else if (a == "--quiet") quiet = true;
        }
        try
        {
            if (uninstall) return Uninstall(quiet);
            if (install) { Install(); return 0; }
            if (dryRunOut == null && !IsInstalledCopy()) OfferInstall();
            WritePage();
            if (dryRunOut != null) { File.WriteAllText(dryRunOut, PageFile); return 0; }
            Open(PageFile);
            return 0;
        }
        catch (Exception e)
        {
            if (dryRunOut != null) { File.WriteAllText(dryRunOut, "ERROR " + e.Message); return 1; }
            MessageBox.Show("Something went wrong.\n\n" + e.Message, AppName, MessageBoxButtons.OK, MessageBoxIcon.Error);
            return 1;
        }
    }

    static void WritePage()
    {
        string html;
        using (Stream s = Assembly.GetExecutingAssembly().GetManifestResourceStream("Local-Notes.html"))
        {
            if (s == null) throw new InvalidDataException("The app is missing from this program. Download Local Notes again.");
            using (var r = new StreamReader(s, Encoding.UTF8)) html = r.ReadToEnd();
        }
        Directory.CreateDirectory(PageDir);
        if (!File.Exists(PageFile) || File.ReadAllText(PageFile, Encoding.UTF8) != html)   // only rewritten after an update
            File.WriteAllText(PageFile, html, new UTF8Encoding(false));
    }

    static void Open(string file)
    {
        string url = new Uri(file).AbsoluteUri, edge = FindEdge();
        if (edge != null)
            Process.Start(new ProcessStartInfo(edge, "--app=\"" + url + "\"") { UseShellExecute = false });
        else
            Process.Start(new ProcessStartInfo(file) { UseShellExecute = true });   // default browser
    }

    static string FindEdge()
    {
        foreach (RegistryKey hive in new[] { Registry.CurrentUser, Registry.LocalMachine })
        {
            using (RegistryKey k = hive.OpenSubKey(@"SOFTWARE\Microsoft\Windows\CurrentVersion\App Paths\msedge.exe"))
            {
                string p = k == null ? null : k.GetValue("") as string;
                if (!string.IsNullOrEmpty(p) && File.Exists(p)) return p;
            }
        }
        foreach (string env in new[] { "ProgramFiles(x86)", "ProgramFiles", "LOCALAPPDATA" })
        {
            string root = Environment.GetEnvironmentVariable(env);
            if (string.IsNullOrEmpty(root)) continue;
            string p = Path.Combine(root, @"Microsoft\Edge\Application\msedge.exe");
            if (File.Exists(p)) return p;
        }
        return null;
    }

    // ---------- install / uninstall (current user only, no admin rights) ----------

    static bool IsInstalledCopy()
    {
        return string.Equals(Path.GetFullPath(Application.ExecutablePath), Path.GetFullPath(InstalledExe), StringComparison.OrdinalIgnoreCase);
    }

    static void OfferInstall()
    {
        bool update = File.Exists(InstalledExe);
        string text = update
            ? "Local Notes is already installed. Replace it with this version?\n\nYour notes are not touched.\n\nYes: update it.\nNo: just open it."
            : "Install Local Notes on this computer?\n\n" +
              "It is added to the Start menu and the desktop, for your account only. " +
              "No administrator rights are needed, and you can remove it in Settings > Apps.\n\n" +
              "Yes: install it.\nNo: just open it this time.";
        DialogResult r = MessageBox.Show(text, AppName, MessageBoxButtons.YesNoCancel, MessageBoxIcon.Question);
        if (r == DialogResult.Cancel) Environment.Exit(0);
        if (r == DialogResult.Yes) Install();
    }

    static void Install()
    {
        Directory.CreateDirectory(InstallDir);
        if (!IsInstalledCopy()) File.Copy(Application.ExecutablePath, InstalledExe, true);
        string exe = InstalledExe;
        Set(@"Microsoft\Windows\CurrentVersion\Uninstall\LocalNotes",
            "DisplayName", AppName, "DisplayIcon", exe + ",0", "DisplayVersion", Version, "Publisher", "Naga15",
            "InstallLocation", InstallDir, "URLInfoAbout", RepoUrl, "NoModify", "1", "NoRepair", "1",
            "UninstallString", "\"" + exe + "\" --uninstall", "QuietUninstallString", "\"" + exe + "\" --uninstall --quiet");
        Shortcut(Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.Programs), AppName + ".lnk"), exe, "Notes and to-dos that stay on your computer");
        Shortcut(Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.DesktopDirectory), AppName + ".lnk"), exe, "Local Notes");
    }

    static int Uninstall(bool quiet)
    {
        if (!quiet && MessageBox.Show("Remove the Local Notes program from this computer?\n\n" +
                "Your notes are kept. Notes kept in a folder stay in that folder; notes kept in the browser stay there and come back if you install Local Notes again.",
                AppName, MessageBoxButtons.OKCancel, MessageBoxIcon.Question) != DialogResult.OK) return 1;
        try { Registry.CurrentUser.DeleteSubKeyTree(@"Software\Microsoft\Windows\CurrentVersion\Uninstall\LocalNotes", false); } catch { }
        foreach (Environment.SpecialFolder f in new[] { Environment.SpecialFolder.Programs, Environment.SpecialFolder.DesktopDirectory })
        {
            try { File.Delete(Path.Combine(Environment.GetFolderPath(f), AppName + ".lnk")); } catch { }
        }
        // The page file stays, so notes kept in the browser are found again after a reinstall.
        // This program cannot delete itself while it runs, so a hidden command removes the folder a moment later.
        if (Directory.Exists(InstallDir))
            Process.Start(new ProcessStartInfo("cmd.exe", "/c ping 127.0.0.1 -n 3 >nul & rmdir /s /q \"" + InstallDir + "\"")
                          { CreateNoWindow = true, UseShellExecute = false, WindowStyle = ProcessWindowStyle.Hidden });
        if (!quiet) MessageBox.Show("Local Notes was removed. Your notes were kept.", AppName, MessageBoxButtons.OK, MessageBoxIcon.Information);
        return 0;
    }

    static void Set(string path, params string[] nv)
    {
        using (RegistryKey k = Registry.CurrentUser.CreateSubKey(@"Software\" + path))
            for (int i = 0; i + 1 < nv.Length; i += 2) k.SetValue(nv[i], nv[i + 1]);
    }

    static void Shortcut(string lnk, string target, string description)
    {
        Type t = Type.GetTypeFromProgID("WScript.Shell");
        object shell = Activator.CreateInstance(t);
        object s = t.InvokeMember("CreateShortcut", BindingFlags.InvokeMethod, null, shell, new object[] { lnk });
        Type st = s.GetType();
        st.InvokeMember("TargetPath", BindingFlags.SetProperty, null, s, new object[] { target });
        st.InvokeMember("WorkingDirectory", BindingFlags.SetProperty, null, s, new object[] { Path.GetDirectoryName(target) });
        st.InvokeMember("IconLocation", BindingFlags.SetProperty, null, s, new object[] { target + ",0" });
        st.InvokeMember("Description", BindingFlags.SetProperty, null, s, new object[] { description });
        st.InvokeMember("Save", BindingFlags.InvokeMethod, null, s, null);
        Marshal.FinalReleaseComObject(s); Marshal.FinalReleaseComObject(shell);
    }
}
