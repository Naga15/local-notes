# Local Notes

Free notes and to-dos that stay on your own computer.

**Try it in your browser, nothing to install:** [Local Notes](https://naga15.github.io/local-apps/notes/). It loads once and then works offline; files still stay on your computer.  
It is also part of **[Local Apps](https://naga15.github.io/local-apps/)**, seven free offline apps in one download.

![Local Notes with a note shown side by side as Markdown and as the finished page](screenshots/notes.png)

- **Free to use**, with no account, no subscription and no ads.
- **Your notes never leave your computer.** There is no server. The app blocks every internet connection, so it cannot send anything anywhere, even by mistake.
- **Your notes are plain files**, if you want them to be. Keep them as Markdown (.md) files in a folder you choose, and open them in any text editor, Obsidian included.

## Download

Get the file for your computer from the [Releases page](../../releases/latest):

| System | File |
|---|---|
| Windows 10 / 11 | **Local-Notes.exe**: run it and choose Yes to install (no admin rights needed) |
| Mac | **Local-Notes-mac.zip**: unzip and drag Local Notes into Applications |
| Ubuntu, Debian, Mint | **Local-Notes-linux.deb**: `sudo apt install ./Local-Notes-linux.deb` |
| Other Linux | **Local-Notes-linux.tar.gz**: unpack, then `bash linux/install-linux.sh` |
| Any computer | **Local-Notes.html**: double-click to open it in your browser |

The app runs inside your browser, in its own window. Google Chrome, Microsoft Edge, Brave or Chromium work best, because they can keep your notes in a folder. Firefox and Safari work too, but there notes are kept in the browser.

The downloads are not code-signed. On Windows, if you see "Windows protected your PC", click **More info** > **Run anyway**. On a Mac, open **System Settings > Privacy & Security** and click **Open Anyway**.

## What it does

- **Notes.** The first line is the title. Notes save themselves as you type. Write in plain Markdown, or use the buttons for **bold**, *italic*, headings, lists, quotes, code, links, tables and pictures. Switch between **Write**, **Both** (side by side) and **Read** with Ctrl+E.
- **To-dos.** Any line like `- [ ] Call the bank`, in any note, is a to-do. The **To-dos** page collects them from every note, grouped into Late, Today, Next 7 days, Later and No date. Tick them there or in the note.
  - Due date: add `due:2027-01-31`, or with a time, `due:2027-01-31 14:30`.
  - **Reminders:** while Local Notes is open, a to-do with a time pops up when it is due, and to-dos due today are listed once a day. **Settings → Reminders** can also show them as system notifications.
  - Repeat: add `every:day`, `every:weekday`, `every:week`, `every:month` or `every:year`. Ticking a repeating to-do moves it to its next date.
  - Quick add understands plain words: "Pay rent tomorrow every month", "Dentist on friday", "Call mom in 3 days at 6pm", "Taxes apr 15". It shows what it understood before you add it, and **Not a date** keeps your words exactly as typed.
- **Locked notes.** **⋯ → Lock with a password** encrypts a note (AES-256-GCM, with the key made from your password by PBKDF2-SHA-256, 600,000 rounds). Its title stays visible; everything else needs the password, in the app, in the folder's `.md` file and in backups. Unlocked notes lock again after 5 minutes without use and when Local Notes closes. A forgotten password cannot be recovered.
- **Tags and links.** Write `#ideas` anywhere to tag a note, and find it under Tags. Write `[[Trip plan]]` to link to another note; in Read view the link opens it, or starts it if it does not exist yet.
- **Search** every note as you type (Ctrl+K). Use `#tag` to filter by tag and "quotes" for an exact phrase.
- **Today's note** opens (or starts) a note for today's date, for a daily journal or log.
- **Pictures and files.** Paste or drop them into a note.
- **Pin** notes to the top. Deleted notes stay in the **Trash** for 30 days.
- **Print or save as PDF**, download a note as .md, or make a copy.
- **Light and dark mode**, and four text sizes.

## Where your notes are kept

Open **Settings** (the gear at the bottom left).

- **In a folder (recommended, Chrome and Edge).** Every note is a `.md` file, named after its title. Pictures go in an `attachments` folder, and deleted notes go in `.trash`. Put the folder somewhere your normal backups reach, or in your own sync folder (OneDrive, Dropbox, Syncthing and so on) to have the same notes on more than one computer. Changes made to the files outside the app show up within a few seconds. The browser asks for your OK to open the folder each time the app starts.
- **In the browser (the starting point, and the only choice in Firefox and Safari).** Notes are kept in the browser's own storage on this computer. **Clearing the browser's site data deletes them**, so download a backup now and then.

**Backup** (in Settings) downloads one .zip file with every note and picture. **Import** takes that .zip back, plus `.md` and `.txt` files, a Notion or Obsidian export (.zip), or an Evernote export (.enex). You can also drop files onto the window.

## Good to know

- **Only locked notes are encrypted.** Other notes are kept as plain text on your computer, so anyone who can use your computer account can read them. Lock the private ones, and use your computer's disk encryption (BitLocker, FileVault, LUKS) if that matters to you. The title of a locked note is not encrypted, so it can be found and listed.
- **Reminders work while Local Notes is open.** There is no background service, so a reminder whose time comes while the app is closed shows the next time you open it (within 12 hours). Due to-dos also show on the To-dos page and as a red count in the sidebar.
- **No built-in sync.** For more than one computer, keep the notes folder in a sync folder you already use. If the same note is changed on two computers at once, the last save wins.
- **Notes made in other apps** (files in your notes folder without a Local Notes header) keep their file name, and are not given a header unless you pin them.
- **Uninstalling keeps your notes.** Notes in a folder stay in that folder. Notes in the browser stay there, and come back if you install again.

## Keyboard shortcuts

| Keys | Does |
|---|---|
| Ctrl+K or / | Search |
| Alt+N | New note |
| Alt+T | To-dos page |
| Ctrl+E | Write / Both / Read |
| Ctrl+B, Ctrl+I | Bold, italic |
| Ctrl+Enter | Add or tick a to-do box on the current line |
| Enter in a list | Continues the list (Enter on an empty item ends it) |
| Tab, Shift+Tab | Indent or outdent list lines |
| Ctrl+P | Print or save the note as PDF |

On a Mac, use Cmd instead of Ctrl, and Option instead of Alt.

## Privacy

The app is one web page with all its code inside; it loads nothing from anywhere. Its Content Security Policy (`default-src 'none'; connect-src 'none'`) tells the browser to block every connection the page might try to make. Links you click in your notes open in your normal browser. You can read every line of the code in [index.html](index.html).

## Building it yourself

- `python build.py` writes `dist/Local-Notes.html`.
- Windows: `powershell -ExecutionPolicy Bypass -File windows\build-exe.ps1` builds `dist\Local-Notes.exe` with the C# compiler built into Windows. `windows\install.ps1` builds and installs it.
- Mac: `python3 build.py && bash mac/install-mac.sh`.
- Linux: `python3 build.py && bash linux/build-deb.sh`.
- Self-test: open `index.html?selftest=1` in a browser. It checks the Markdown, to-dos, storage, import and backup, and shows the results at the top of the page.

Pushing a version tag (`v1.0.1`) builds every download on GitHub Actions and publishes a release with SHA-256 checksums.

## Licence

MIT, see [LICENSE](LICENSE). All the code is original and has no outside dependencies. The MD5 function (used to match pictures in Evernote exports) follows RFC 1321.
