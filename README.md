# PROJECT 365 — Windows Desktop

Version: **2.4.0**

Project 365 is an offline-first 2027 bodyweight training tracker.

## Windows installer

The GitHub Actions workflow builds a real Windows installer named:

`PROJECT-365-v2.4.0-Setup.exe`

Open the repository's **Actions** tab, open the latest successful **Build Project 365 Windows Desktop** run, and download the **PROJECT-365-v2.4.0-Setup** artifact. Extract the downloaded artifact ZIP and run the EXE inside it.

The installer copies the application into the current Windows user's Programs folder, creates a Start Menu shortcut, optionally creates a desktop shortcut, and registers an uninstaller in Windows Settings.

## Taskbar behavior

The installed app opens in a normal, maximized Microsoft Edge window—not kiosk mode, fullscreen mode, or an Edge app window. The Windows taskbar and standard window controls therefore remain available.

## Important technical note

The installer does not bundle a second browser engine. It uses Microsoft Edge when installed, or the system's default browser as a fallback. This keeps installation small and avoids adding a large runtime to a lightweight offline HTML application. It is an installer for the desktop-style app, not a standalone native rendering engine.

## Local data

Workout records are stored in the browser profile on the PC. Use **Settings → Export full backup** regularly. Clearing browser data can remove local progress.


## Launcher correction in the latest build

The launcher selects the Microsoft Edge executable as a scalar path and does not index it as an array. This prevents PowerShell from accidentally passing only the first character of the path to Edge. If Edge is unavailable at the standard locations, the launcher opens the HTML app through the Windows default browser.
