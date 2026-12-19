# Contributing to DayNight Theme Sync (Cinnamon Applet)

Thank you for your interest in contributing! Bug reports, feature ideas, code improvements, and translations are all welcome.

## Development Setup

1. Clone the repository and link the applet locally:
   ```bash
   git clone https://github.com/phenrique-coder/DayNight-Theme-Sync-Cinnamon.git
   cd DayNight-Theme-Sync-Cinnamon
   ./install.sh
   ```
2. Add **DayNight Theme Sync** to your panel via **System Settings → Applets**.
3. Reloading during development:
   - After editing `applet.js`: reload via D-Bus:
     ```bash
     dbus-send --session --dest=org.Cinnamon --type=method_call /org/Cinnamon org.Cinnamon.ReloadXlet string:'daynight-theme-sync@phenrique-coder' string:'APPLET'
     ```
   - After editing files inside `lib/`: press `Alt+F2`, type `r`, and press `Enter` so Cinnamon clears cached submodules.
   - Monitor logs with `tail -f ~/.xsession-errors` or Looking Glass (`Alt+F2` → `lg`).

## Validation Before Opening a PR

Run the packaging/validation script to make sure JSON schemas and JavaScript syntax are clean:

```bash
./package.sh
```

## Adding a Translation

1. Copy `files/daynight-theme-sync@phenrique-coder/po/daynight-theme-sync@phenrique-coder.pot` to `<lang>.po` (for example, `es.po` or `fr.po`).
2. Fill in the `msgstr` entries and run `./install.sh` to compile and test your translation locally.

## Pull Request Guidelines

- Keep changes focused and modular inside `files/daynight-theme-sync@phenrique-coder/lib/` where appropriate.
- Follow the Cinnamon Applet / GJS conventions (`var` exports, proper signal and timeout cleanup in `on_applet_removed_from_panel()` / `destroy()`).
- Update `CHANGELOG.md` and `CHANGELOG_pt.md` when adding user-facing changes.
