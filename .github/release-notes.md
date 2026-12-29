Free notes and to-dos that stay on your own computer. Nothing is uploaded: the app blocks every internet connection.

**New in 1.1**

- **Locked notes**: **⋯ → Lock with a password** encrypts a note (AES-256-GCM, PBKDF2-SHA-256 with 600,000 rounds). The title stays visible; the rest needs the password, in the app, in folder files and in backups. Notes lock again after 5 minutes without use.
- **Reminders**: to-dos can have a time (`due:2027-01-31 14:30`, or "tomorrow at 2:30pm" in quick add). While Local Notes is open, they pop up when due, optionally as system notifications (Settings → Reminders). To-dos due today are listed once a day.

**New in 1.0.2**: Settings shows the version and a **Check for updates** link that opens this page. Local Notes still never connects to anything by itself.

**Mac without the warning**: paste `curl -fsSL https://naga15.github.io/local-apps/install-mac.sh | bash` into Terminal to install all seven Local Apps, checked against their SHA-256 checksums. Or use the app in your browser at https://naga15.github.io/local-apps/notes/.

**New in 1.0.1**: the save status now reads "Saved automatically", matching AutoSave in Local Docs, Sheets and Slides. Notes have always saved themselves as you type.

- **Notes** in plain Markdown, with headings, lists, tables, pictures, tags (`#ideas`) and links between notes (`[[Trip plan]]`).
- **To-dos** inside any note (`- [ ] Call the bank`), all gathered on one page, with due dates and repeats. Quick add reads dates from the words: "Pay rent tomorrow every month".
- **Search** across every note, as you type.
- **Your notes, your files.** In Chrome or Edge, notes can be kept as .md files in a folder you choose, so you can back them up, sync them with your own drive, or open them in any editor.
- **Import** from Evernote (.enex), Notion or Obsidian exports, and .md or .txt files. **Backup** to one .zip file.

| System | File |
|---|---|
| Windows 10 / 11 | **Local-Notes.exe**: run it and choose Yes to install (no admin rights needed), or No to just use it once |
| Mac | **Local-Notes-mac.zip**: unzip and drag Local Notes into Applications |
| Ubuntu, Debian, Mint | **Local-Notes-linux.deb**: `sudo apt install ./Local-Notes-linux.deb` |
| Other Linux | **Local-Notes-linux.tar.gz**: unpack, then `bash linux/install-linux.sh` |
| Any computer | **Local-Notes.html**: double-click to open it in your browser, nothing to install |

The downloads are not code-signed. On Windows, if you see "Windows protected your PC", click **More info** > **Run anyway**. On a Mac, if it says it cannot check the app, open **System Settings > Privacy & Security** and click **Open Anyway**.

Every file was built by GitHub Actions from this release's source code. Check a file against `SHA256SUMS.txt`.
