[README.md](https://github.com/user-attachments/files/36249714/README.md)
# DroidDesk v1.1 — Wireless-first Android desktop workspace

DroidDesk is a lightweight Windows PowerShell WinForms interface for ADB and scrcpy.
It supports USB debugging and Android Wireless Debugging pairing/connection.

## What changed in v1.1
- Preserves the existing app library, favorites, recent apps, taskbar and control center.
- Adds an explicit **screen-off while controlling** option using scrcpy's `--turn-screen-off`.
- Adds two app display modes:
  - **Independent app windows (virtual display):** keeps the selected app separate from the app currently visible on the phone. Some Android apps may reject virtual displays.
  - **Compatibility mode (phone display):** launches the app on the phone's main display; use this when an app does not behave correctly in virtual display mode.
- Uses `--stay-awake` only for USB sessions. Android does not apply this option to TCP/IP-only wireless sessions.
- Checks the selected ADB device before launching scrcpy.

## Setup
1. Extract the complete official scrcpy release ZIP to a folder.
2. Run `DroidDesk.bat`.
3. In DroidDesk, select `scrcpy.exe` from that extracted folder. `adb.exe` must be beside it.
4. Connect by USB, or use **Wi-Fi Connect** and follow the phone's Wireless debugging pairing prompts.
5. Select the app display mode and optionally enable **Turn phone screen off while controlling from PC**.
6. Open an app from the library or pinned shortcuts.

Official scrcpy project: https://github.com/Genymobile/scrcpy

## Important behavior notes
- Screen-off control is provided by scrcpy. It keeps the scrcpy session active while the phone's physical display is turned off; it does not make Android apps immune to Android/itel background restrictions.
- `--stay-awake` only prevents sleep while the device is plugged in. It has no effect for a TCP/IP-only Wi-Fi connection. This is an Android behavior.
- Virtual-display support varies by app and device firmware. Banking, DRM, camera, and some messaging apps may behave differently or refuse to start there. Switch to Compatibility mode if needed.
- Wireless Debugging requires the PC and phone to be on the same local network. Android may change the debugging port after reconnect/reboot; pair/connect again if necessary.
- This package has not been physically tested on the user's itel S25. Test WhatsApp screen-off behavior and simultaneous foreground-app behavior before relying on it.
- The EXE is not included in this source package. Build it using the GitHub Actions workflow below, or run the `.bat` launcher.

## Build EXE with GitHub Actions
1. Push the contents of this folder to a GitHub repository.
2. Open **Actions** and run **Build DroidDesk Windows EXE**.
3. Download the `DroidDesk-Windows` artifact from the completed run.

The EXE wraps the PowerShell script; it does not bundle scrcpy/ADB. Windows SmartScreen may warn because the EXE is not code-signed.
