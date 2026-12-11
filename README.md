# Aurora

A macOS-inspired desktop experience for Windows 11: a single-file browser shell demo plus a safe, fully reversible Windows customization layer.

Aurora does not replace Windows. It layers an Apple-like look and feel on top of it with open-source tools, so everything can be undone.

> Not affiliated with Apple or Microsoft. Apple, macOS, Windows and related marks belong to their respective owners.

---

## What is Aurora?

Aurora comes in two parts:

1. **The browser shell** (`apple-shell/index.html`) - a self-contained macOS-style desktop that runs in any modern browser. No build step, no dependencies, no install.
2. **The real Windows layer** - a curated set of open-source apps and helper scripts that bring the same feel to the actual Windows 11 desktop: top menu bar, magnifying dock, Spotlight-style launcher, Control Center, macOS cursors, time-aware wallpapers and a Finder-like file manager.

---

## Features

### Browser shell

- **Menu bar** with app menus, clock, battery, Wi-Fi and Control Center icons.
- **Dock** with hover magnification, running-app dots and tooltips.
- **Spotlight search** (`Ctrl+K`) with keyboard navigation (arrow keys, `Enter`, `Escape`).
- **Launchpad** - full-screen app grid, opened from the Apple menu or the desktop context menu.
- **Control Center** - Wi-Fi and Bluetooth switches, brightness and volume sliders, dark-mode and focus toggles.
- **Window management** - open, close, minimize and maximize windows; drag by the title bar; traffic-light buttons (red / yellow / green); focus raises the window.
- **Desktop apps** - Finder-style file browser, Notes, Calculator (fully working), Safari-style browser preview.
- **Context menus** - right-click the desktop for wallpaper, appearance and system settings.
- **Boot animation**, toast notifications and four switchable gradient wallpapers.
- **Responsive layout** from small screens up to 1440px+.

### Real Windows layer

- **PearUI** - macOS-style top menu bar, magnifying dock, Spotlight launcher, Control Center, Mission Control and hot corners.
- **WinDynamicDesktop** - macOS wallpapers that follow the time of day.
- **macOS cursor set** - white Apple-style pointer set, installable and reversible.
- **Files** - a modern Finder-like file manager for Windows.
- **WinXCorners** (optional) - configurable hot corners if you do not use PearUI's built-in ones.

---

## What you can do with it

- Try the whole macOS-style desktop in a browser without touching Windows.
- Make Windows 11 look and feel closer to macOS, one layer at a time.
- Apply only the safe layer (cursors, wallpaper, hot corners) and keep the rest untouched.
- Preview every change before applying it, then roll everything back with one script.
- Generate your own macOS-style gradient wallpapers locally.
- Use the scripts as a starting point for your own desktop customization.

---

## Repository structure

| Path | What it is |
|---|---|
| `apple-shell/index.html` | Single-file browser shell (HTML + CSS + JS, no dependencies) |
| `apple-shell/DESIGN.md` | Design contract and scope decisions |
| `apple-shell/INSTALL.md` | Real Windows 11 installation and rollback guide |
| `Kur-GuvenliKatman.ps1` | Safe-layer script: preview by default, apply with `-Mod Uygula` |
| `Geri-Al-GuvenliKatman.ps1` | Rollback: cursors, WinXCorners and wallpaper |
| `Generate-DuvarKagidi.ps1` | Generates macOS-style gradient wallpapers locally |
| `Test-Plani.md` | Test plan, findings and package notes |

---

## Quick start

### 1. Browser shell

Open `apple-shell/index.html` in any modern browser (Chrome, Edge, Firefox, Safari).

| Shortcut | Action |
|---|---|
| `Ctrl+K` | Open Spotlight search |
| `↑` / `↓` | Move through results |
| `Enter` | Launch the selected app |
| `Escape` | Close search or popups |
| Right-click desktop | Context menu |

### 2. Safe Windows layer (preview first)

```powershell
# Preview - changes nothing
powershell -ExecutionPolicy Bypass -File .\Kur-GuvenliKatman.ps1

# Apply
powershell -ExecutionPolicy Bypass -File .\Kur-GuvenliKatman.ps1 -Mod Uygula
```

### 3. Roll back

```powershell
powershell -ExecutionPolicy Bypass -File .\Geri-Al-GuvenliKatman.ps1
```

### 4. Generate wallpapers

```powershell
powershell -ExecutionPolicy Bypass -File .\Generate-DuvarKagidi.ps1
```

---

## Requirements

- **Browser shell:** any modern browser. Nothing else.
- **Windows layer:** Windows 11, PowerShell 5.1 or newer, administrator rights for install steps, and a system restore point before applying changes.
- **Third-party packages** (PearUI, WinDynamicDesktop, Files, cursor set, WinXCorners) are downloaded from their own sources; see `apple-shell/INSTALL.md`.

---

## Safety and reversibility

- The scripts **preview by default**; nothing changes until you pass `-Mod Uygula`.
- The cursor registry is backed up before any cursor change.
- The previous wallpaper path is saved and restored by the rollback script.
- Create a Windows restore point before applying the full layer.
- Everything is reversible: uninstall the apps, run the rollback script, or restore the system point.

---

## Known conflicts

Do not combine several shell replacements at once. In particular:

- Muelle, MyDockFinder, Liquinix and vitrine-shell alongside PearUI.
- TranslucentTB together with PearUI.
- RoundedTB or ExplorerPatcher on Windows build 26300 - unverified and risky.

---

## FAQ

**Does Aurora modify Windows system files?**
No. It installs regular applications and changes user-level settings such as cursors and wallpaper, all reversible.

**Can I use only the browser demo?**
Yes. `apple-shell/index.html` works on its own with no install.

**Will it slow down my PC?**
The shell tools are lightweight compared with the rest of the desktop; PearUI itself uses well under 100 MB of RAM.

**Is this a macOS copy?**
No. It borrows Apple's visual language and layout ideas without using Apple's assets.

---

## Status

Experimental desktop customization project. Tested on Windows 11 Pro build 26300. Use the preview mode first and keep a restore point.

---

## Credits

Built on open-source work, including PearUI, WinDynamicDesktop, Files, WinXCorners and the macOS cursor set. Each component keeps its own license; see the corresponding project for details.
