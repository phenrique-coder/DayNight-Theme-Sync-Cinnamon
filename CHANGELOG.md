# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.0] - 2026-12-19

### Added
- Initial release of **DayNight Theme Sync** as a native Cinnamon panel applet (`daynight-theme-sync@phenrique-coder`).
- Custom full-color (Sun & Moon) and monochrome symbolic SVG icons with smooth rotation/scale transition animation.
- Smooth full-screen crossfade transition (`TransitionManager`) synchronized with Cinnamon `St.ThemeContext` and Electron app repaints.
- System theme switching for GTK, Cinnamon Desktop, Icons, Cursor, and `org.x.apps.portal` / `org.gnome.desktop.interface` `color-scheme`, with live preview, dynamic theme discovery, and one-click current theme capture.
- Automation modes: Manual, Cinnamon Night Light sync (`org.cinnamon.SettingsDaemon.Color`), and Fixed Schedule with temporary manual override until the next real transition.
- Day/Night wallpaper sync supporting single images and native Cinnamon slideshow folders (Cinnamon 6.0–6.8+).
- Dynamic detection and theme syncing for third-party apps: VS Code, Antigravity IDE, Zed Editor, Alacritty, Kitty, and Ghostty (with JSONC-safe in-place editing).
- Real-time screen brightness sync via `org.cinnamon.SettingsDaemon.Power.Screen` D-Bus.
- Custom shell commands on Light/Dark switch.
- Global keyboard shortcut and configurable left/middle-click panel behavior.
- Internationalization support with English and Brazilian Portuguese (`pt_BR`) translations.
