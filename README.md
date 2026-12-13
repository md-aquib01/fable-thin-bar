<p align="center">
  <img src="assets/icon.png" width="128" alt="Fable Thin Bar icon">
</p>

<h1 align="center">Fable Thin Bar</h1>

<p align="center">A thin, minimal taskbar for Windows 11 and 10, in a single PowerShell script.<br>
No installer and no third-party software: it builds a small app with the C# compiler that already ships with Windows.</p>

---

![Fable Thin Bar on the desktop](assets/screenshots/desktop.png)

## Features

- **Thin 28 px bar** that replaces the built-in taskbar (the real one is hidden, not removed).
- **Floating bar** (right-click the bar): a rounded bar that floats just above the bottom edge with a soft border, and springs up the moment you touch the edge.
- **Auto-hide** (right-click the bar): the bar slides away and gives the space back to your windows; touch the bottom edge and it's back in about a tenth of a second.
- **Solid, translucent (frosted glass with a soft blur) or transparent** look, with a thin 10% white line on the top edge: right-click an empty part of the bar to switch.
- **Sticky-note widget**: cream paper notes with a paperclip, on the desktop, with tasks and plain text, word wrap, colours, keep-on-top, minimise and delete.
- **Clipboard** button that opens Windows clipboard history (Win+V).
- **CPU and RAM usage** right on the bar; click it to open **Task Manager**.
- **On/off options**: turn the CPU and RAM readout on or off, and exit the bar from its right-click menu.
- **Very low memory use**: no background services, a lightweight CPU reading instead of performance counters, cached icons, and unused memory is handed back to Windows.
- **Pinned apps and open windows** with live hover previews, drag to reorder, and pinning from the Start menu.
- **Drag and drop** files onto apps to open them, or onto the **recycle bin** icon to delete them.
- **Quick search (Win+Space)**: a search box in the middle of the screen for installed apps and Settings pages, with auto-fill as you type.
- **Web search and pins in search**: every search ends with "Search the web" (or "Open site" for an address), which opens in your default browser. Right-click a result (or press Ctrl+P) to pin it: pinned items appear as soon as the box opens and rank first; apps can also be pinned to the taskbar from there.
- **Your own search items**: anything you put in `Documents\Thinbar Search` (files, folders, shortcuts, websites) shows up in search, listed first.
- **Tray**: hidden-icons popup, Wi-Fi, volume, battery, clock, Settings and a power menu (Lock, Restart, Shut down).

## Screenshots

**Solid**
![Solid bar](assets/screenshots/bar-solid.png)


**Transparent**
![Transparent bar](assets/screenshots/bar-transparent.png)

**Win+Space search**
![Search box with apps, settings and web search](assets/screenshots/search.png)

<p>
  <img src="assets/screenshots/sticky-note.png" width="300" alt="Sticky-note widget">
</p>

## Install

1. **[Download Fable Thin Bar (ZIP)](https://github.com/md-aquib01/fable-thin-bar/archive/refs/heads/main.zip)** and extract it.
2. Double-click **`Install Fable Thin Bar.bat`**.

That's it. The screen flickers once while Explorer restarts, then the bar appears. It starts automatically every time you sign in.

If Windows shows "Windows protected your PC", click **More info → Run anyway**. That appears for any small app that isn't code-signed.

## Remove

Double-click **`Uninstall Fable Thin Bar.bat`**. It stops the bar, removes auto-start and the app folder (including your pins and sticky notes), and brings the normal taskbar back. To just close the bar until the next sign-in, right-click it and choose **Exit Fable Thin Bar**.

<details>
<summary>Prefer the command line?</summary>

```powershell
powershell -ExecutionPolicy Bypass -File .\FableThinBar.ps1              # install / update
powershell -ExecutionPolicy Bypass -File .\FableThinBar.ps1 -Uninstall   # remove
```
</details>

## Good to know

- **Where things live:** the app, your pins, notes and settings are in `%LOCALAPPDATA%\FableThinBar`. If something goes wrong, `error.log` in that folder says what happened.
- **Unsigned code:** the script compiles the app on your PC, so it is not code-signed. Windows SmartScreen or antivirus may ask about it. Read the script first if you want to see exactly what it does.
- **Undocumented Windows features:** the translucent/transparent modes and the hidden-icons popup rely on behaviour Windows doesn't officially document, so a Windows update can break them. Switch back to **Solid** if the bar looks wrong.
- **Store apps** (Calculator, Settings, the new Notepad) can't be pinned.
- **One monitor:** the bar shows on the primary screen only.

## Requirements

Windows 10 or 11 (64-bit) with .NET Framework 4.x, which every current Windows install already has.

## Licence

[MIT](LICENSE). Not affiliated with Microsoft.
