---
name: app-theme-sync
description: Guia para adicionar ou manter sincronização de temas para aplicativos terceiros (editores e terminais) com detecção dinâmica e edição segura de arquivos de configuração.
---

# Sincronização de Temas para Apps Terceiros (`lib/appSync.js`)

Use esta skill sempre que adicionar um novo editor/IDE ou terminal compatível ao applet.

## Checklist para Adicionar um Novo App

1. **Detecção em `lib/appSync.js` (`detectAppsAndThemes()`):**
   - Verifique caminhos de configuração/extensões (`this._anyPathExists([...])`) e/ou binário no `PATH` (`GLib.find_program_in_path("...")`).
   - Adicione a flag em `detected.<app>` e, se o app possuir lista escaneável de temas, adicione a lista ordenada em `themes.<app>`.
2. **Aplicação do Tema em `lib/appSync.js` (`syncThemes()`):**
   - Para arquivos **JSONC** (VS Code, Antigravity IDE, forks Electron): use `this._updateJsonStringKey(filePath, "workbench.colorTheme", themeName)` para edição *in-place* preservando comentários e *trailing commas*.
   - Para arquivos **JSON estruturados** (Zed): use `this._updateJsonFile(filePath, fn)` que remove comentários/trailing commas antes do `JSON.parse` e **aborta sem sobrescrever** se o parse falhar.
   - Para arquivos **TOML / Config plano** (Alacritty, Ghostty): faça leitura e escrita assíncronas via `Gio.File.load_contents_async` / `replace_contents_async`.
3. **Configurações em `settings-schema.json`:**
   - Crie uma seção própria `<app>_section` em `apps_page` com `"dependency": "app-detected-<app>"`.
   - Adicione a chave oculta `"app-detected-<app>": { "type": "generic", "default": false }`.
   - Adicione `<app>-sync-enabled` (`switch`) e `<app>-theme-light` / `<app>-theme-dark` (`combobox` se tiver scanner de temas, ou `entry` se for caminho de arquivo livre).
4. **Ligação em `applet.js`:**
   - Faça `this.settings.bind(...)` das novas chaves em `_initSettings()`.
   - Atualize `app-detected-<app>` e `setOptions(...)` em `_populateAppOptions()`.
   - Passe as opções para `this._appSync.syncThemes(...)` em `_applyMode()`.
   - Se o app for Electron/lento para repintar, inclua-o em `hasSlowApps` para o crossfade aguardar o tempo adequado.
5. **Traduções e Documentação:**
   - Adicione todas as novas strings em `po/daynight-theme-sync@phenrique-coder.pot` e `po/pt_BR.po`, execute `./install.sh` e atualize `README.md` / `README_pt.md`.
