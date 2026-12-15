# Smart Monitor Sleep

**An ultra-lightweight native Windows utility for automatic secondary-monitor sleep and wake.**

![Windows](https://img.shields.io/badge/Windows-11-blue) ![C++](https://img.shields.io/badge/C%2B%2B-17-blue) ![Version](https://img.shields.io/badge/version-2.2-informational) [![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

Keep your secondary display asleep when it is empty, and wake it when a window moves onto it. Visible application windows keep the display awake, even without mouse activity.

## Features

- Individual monitor settings and primary-display protection.
- Physical DDC/CI power control (hardware dependent) or black overlay.
- Configurable sleep timeout and cursor wake delay.
- Application exclusions, tray controls and Windows startup.
- Native Win32 interface with light, dark and system themes.
- Emergency wake shortcut: **Ctrl + Alt + F12** (also pauses automation).

## Download and trust

- [Windows x64 executable](https://github.com/Portfolio-MK05/Portfolio/releases/download/smart-monitor-sleep-latest/SmartMonitorSleep.exe)
- [SHA-256 checksum](https://github.com/Portfolio-MK05/Portfolio/releases/download/smart-monitor-sleep-latest/SmartMonitorSleep.exe.sha256)
- [Public build history](https://github.com/Portfolio-MK05/Portfolio/actions/workflows/smart-monitor-sleep.yml)

Portable application; no installer or administrator privileges required for normal operation. The executable is unsigned and Windows SmartScreen may warn about an unknown publisher. File metadata and checksums are not digital signatures. Verify the download with PowerShell: `Get-FileHash .\SmartMonitorSleep.exe -Algorithm SHA256` and compare with the published checksum. Do not ignore malware detections.

## Build and run

Install Visual Studio with Desktop development with C++ and CMake. From an x64 Developer Command Prompt, run `build.bat` in this directory. Launch the resulting `SmartMonitorSleep.exe`. The settings window opens on manual launch. Closing it leaves the utility in the notification area; choose Exit from its tray menu to stop it. Launching the EXE again opens the existing instance. Windows startup uses --background; existing users should toggle startup off and on to update the old startup entry.

## Performance

An earlier prototype was observed using approximately 1.6 MB RAM and displaying 0% CPU at idle in Windows Task Manager on the author's PC. These are informal observations, not benchmarks or guarantees for this revision.

## Hardware compatibility

DDC/CI is opt-in. Some monitors cannot be woken through DDC/CI after sleep; manual recovery may be necessary. The black overlay does not switch off LCD backlighting.

## Settings
Double-click the tray icon. Select a monitor in the dropdown (the diagram shows the physical arrangement). Apply saves settings for that display. The primary display remains protected. Sleep delay: 5–1800 seconds. Cursor wake delay: 0–10000 ms, default 500 ms; window presence wakes immediately. Cursor timing is sampled (500 ms idle scan, 100 ms while waiting), not exact. Exceptions are executable basenames separated by semicolons, e.g. discord.exe; notepad.exe. Ignored windows do not keep that monitor awake. Do not ignore a browser used for video playback. System/Light/Dark theme and startup checkbox apply immediately. Dark appearance of standard controls depends on Windows theme support. Startup uses HKCU Run and the current executable path; re-enable after moving it.

Configuration remains in %LOCALAPPDATA%\SmartMonitorSleep.ini. Display identifiers are Windows display names, which can change after reconnecting hardware. DDC/CI is off until explicitly enabled and applied. Approval is saved per monitor device interface and restored at startup or display re-enumeration. Old DISPLAY-number approvals are deliberately not migrated. A new or unidentifiable monitor requires approval; if identity is unavailable, approval lasts only until re-enumeration or exit. Unchecking DDC and applying revokes approval. The default is black overlay. Device interface identifiers can change when hardware is moved or drivers are reinstalled. Black overlay does not physically turn off LCD backlight. Ctrl+Alt+F12 wakes all and pauses automation; resume from tray. Manual sleep may wake again on activity unless automation is paused.

## Verification
This source revision was not compiled or run on Windows in the authoring environment. No performance measurements were made. Check build, both themes, startup, separate monitor settings, exceptions, cursor dwell, video playback, DDC recovery and exit on actual hardware. The existing 500 ms fallback scan remains; exception matching adds process queries only for monitors with configured exceptions. The UI is destroyed on close. No new dependencies beyond Windows system DLLs. High DPI layout and dark native controls require real Windows validation.

## Application icon
The embedded icon is in icon.ico and resources.rc. CMake compiles the resource into the EXE. The settings window and notification tray use resource 101. Rebuild with build.bat.

## License

Smart Monitor Sleep is licensed under the [MIT License](LICENSE). Copyright (c) 2026 Mikołaj Kwiatkowski. This license applies to this project, not the surrounding portfolio.
