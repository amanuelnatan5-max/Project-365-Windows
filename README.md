# PROJECT 365 — Windows Desktop

Version: **2.4.0**

Project 365 is an offline-first bodyweight training tracker.

## Native Windows application

The current desktop release is a Windows executable with its own application window. It has a normal Windows title bar, taskbar presence, minimize/maximize/close buttons, resizing, and its own application icon. It does not open an Edge browser window or show browser tabs or an address bar.

The application embeds Microsoft's WebView2 control inside a native WinForms window. The installer checks for the Microsoft Edge WebView2 Runtime and downloads Microsoft's official Evergreen Runtime bootstrapper if it is not already installed. The desktop host is published self-contained for 64-bit Windows.

## Install or update

Open the repository's **Actions** tab, select the latest successful **Build Project 365 Windows Desktop** run, and download the artifact named:

`PROJECT-365-v2.4.0-Desktop-Setup`

Extract the downloaded artifact ZIP and run `PROJECT-365-v2.4.0-Desktop-Setup.exe`. It updates the existing installation using the same installer identity.

## Progress migration

The previous browser version stored workout history in Edge's local browser storage. The native Windows app stores its records in a persistent app profile at:

`%LOCALAPPDATA%\PROJECT 365\WebView2`

This folder is outside the installation directory and is not overwritten by application updates.

Before switching from the browser version, open its Settings tab and select **Export full backup**. Then open the native desktop app, go to **Settings → Restore backup**, and select the JSON backup. This transfers completed workouts, performance data, measurements, and preferences.

## Offline use

The workout interface and training plan are stored locally. WebView2 Runtime is required for the native application window. The installer downloads it from Microsoft only when it is missing.
