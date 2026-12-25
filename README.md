# PROJECT 365 — Windows Desktop

Version: **2.4.0**

This repository packages the offline-first bodyweight training tracker for Windows.

## What's changed in this customization

- The Windows launcher opens the tracker in a normal, maximized Microsoft Edge window, not a kiosk, fullscreen, or app-mode window. This keeps the browser title bar, window controls, and Windows taskbar accessible.
- The interface uses neutral product language rather than describing the program as one person's personal plan.

## Build

Open the **Actions** tab and select **Build Project 365 Windows Desktop**. A successful run publishes the downloadable artifact:

`PROJECT-365-v2.4.0-Windows`

Download the artifact ZIP from the run's **Artifacts** section and extract it on Windows. Run `Start-Project-365.bat`.

> This is a lightweight offline desktop-style application delivered through the system browser; it is not a compiled native EXE installer.
