# Diretrizes e Regras de Desenvolvimento (Cinnamon Applet & Spices)

Este repositório contém o applet **DayNight Theme Sync** (`daynight-theme-sync@phenrique-coder`) para **Linux Mint / Cinnamon 6.x**, estruturado no padrão oficial do **Cinnamon Spices** (`files/daynight-theme-sync@phenrique-coder/`).

## 1. Arquitetura CJS / GJS do Cinnamon (Sem `require()` nem ESM)
* **NUNCA** use `require()` / `module.exports` (emite aviso de depreciação no Looking Glass do Cinnamon 6.x) nem sintaxe ESM (`export`/`import`) que não é suportada por applets do Cinnamon 6.x.
* Exporte classes/símbolos em `lib/*.js` usando `var NomeDaClasse = class NomeDaClasse { ... };`.
* Importe módulos locais em `applet.js` via `const LocalLib = imports.ui.appletManager.applets[UUID].lib;`.

## 2. Pegadinhas Obrigatórias do Cinnamon 6.x
* **Callbacks de `Settings.AppletSettings.bind()`:** O `settings.js` do Cinnamon usa `Lang.bind(bindObject, callback, user_data)`, então o primeiro argumento passado ao callback é `user_data` (`undefined` quando omitido). Leia sempre a propriedade diretamente em `this` (ex.: `this.gtkThemeLight`, `this.brightnessLight`) em vez de depender de parâmetros do callback.
* **Widget `timechooser` no `settings-schema.json`:** Todo valor `default` de `timechooser` **DEVE** incluir `"h"`, `"m"` e `"s"` (ex.: `{"h": 7, "m": 0, "s": 0}`). Omitir `"s"` causa `KeyError: 's'` no `xlet-settings.py`.
* **Alteração de `gtk-theme` no Muffin:** Alterar `org.cinnamon.desktop.interface gtk-theme` diretamente de dentro do processo `cinnamon` dispara `changed::gtk-theme` sincronamente no Muffin antes do `csd-xsettings` atualizar `Net/ThemeName`, deixando o botão fechar (`X`) da janela com a cor anterior. Aplique `gtk-theme` via processo externo (`Gio.Subprocess` executando `gsettings set org.cinnamon.desktop.interface gtk-theme <tema>`).
* **Wallpaper no Cinnamon 6.8+:** Suporte sempre `picture-uri-list` (`aa{sv}` em `org.cinnamon.desktop.background`) quando a chave existir, com fallback para `picture-uri` + `org.cinnamon.desktop.background.slideshow` (`slideshow-enabled`, `image-source`) para Cinnamon 6.0–6.6.

## 3. Ciclo de Vida e Gerenciamento de Memória
* Toda desconexão de sinais (`GSettings`, `DBusProxy`, `St.ThemeContext`), remoção de timers (`GLib.source_remove`), destruição de overlays Clutter, remoção de hotkeys (`Main.keybindingManager.removeHotKey`) e `this.settings.finalize()` **DEVE** ocorrer incondicionalmente em `on_applet_removed_from_panel()` e nos métodos `destroy()` de cada módulo em `lib/`.
* **NUNCA** use `return` antecipado em rotinas `destroy()` ou `on_applet_removed_from_panel()`.
* Sempre limpe um timeout anterior antes de agendar um novo.

## 4. Edição Segura de Configurações de Apps Terceiros
* Arquivos `settings.json` de editores (VS Code, Antigravity IDE, Zed) podem conter comentários e *trailing commas* (JSONC).
* **NUNCA** sobrescreva um arquivo de configuração se o parse JSON falhar. Prefira edição *in-place* preservando formatação e comentários.

## 5. Código Limpo e Traduções
* Não adicione comentários de rastreamento de issues (`// Fix #12`) nem listas numeradas artificiais em comentários.
* Toda string visível ao usuário em `applet.js` (via `_("...")`) e em `settings-schema.json` deve ser adicionada em `po/daynight-theme-sync@phenrique-coder.pot` e traduzida em `po/pt_BR.po` (validado com `msgfmt --check` sem avisos).

## 6. Versionamento, Changelogs e Fluxo de Branch `main` Protegida
* A branch `main` é protegida: **nunca** faça commit ou push direto na `main`. Trabalhe em branches de feature/fix e abra Pull Request.
* A cada mudança relevante:
  1. Atualize `version` (SemVer) em `files/daynight-theme-sync@phenrique-coder/metadata.json`.
  2. Atualize `CHANGELOG.md` e `CHANGELOG_pt.md`.
  3. Valide com `./package.sh` (JSONs + `cjs` + `.zip`) e `msgfmt --check`.
