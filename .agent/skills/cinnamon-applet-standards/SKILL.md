---
name: cinnamon-applet-standards
description: Padrões oficiais do Cinnamon Spices, sintaxe CJS/GJS (var exports), settings-schema.json, traduções gettext e pegadinhas técnicas do Cinnamon 6.x.
---

# Padrões de Desenvolvimento de Applets Cinnamon (Spices)

Use esta skill sempre que criar ou editar arquivos em `files/daynight-theme-sync@phenrique-coder/`.

## Estrutura Oficial Cinnamon Spices

```
info.json
files/daynight-theme-sync@phenrique-coder/
├── metadata.json
├── settings-schema.json
├── applet.js
├── stylesheet.css
├── icon.svg / icon.png
├── icons/
├── lib/
└── po/
```

## Sistema de Módulos (CJS / GJS)

- **Não use `require()` / `module.exports`** (gera aviso de depreciação no Looking Glass) nem ESM (`import`/`export`).
- Em `lib/*.js`, exporte usando `var`:
  ```js
  var MeuModulo = class MeuModulo { ... };
  ```
- Em `applet.js`, importe via `AppletManager`:
  ```js
  const LocalLib = imports.ui.appletManager.applets[UUID].lib;
  const { MeuModulo } = LocalLib.meuModulo;
  ```

## Regras de `settings-schema.json`

- Em `combobox`, o objeto `options` segue o formato `{ "Texto exibido": "valor-salvo" }`.
- Para dropdowns dinâmicos populados em runtime, inicialize com pelo menos uma opção no JSON e use `this.settings.setOptions(key, optionsMap)` em `applet.js`.
- Para esconder/mostrar seções dinamicamente em runtime, use chaves `"type": "generic"` booleanas como `dependency` na `section`.
- Em widgets `timechooser`, inclua **sempre** `"h"`, `"m"` e `"s"` no `default` (ex.: `{"h": 7, "m": 0, "s": 0}`), caso contrário `xlet-settings.py` falha com `KeyError: 's'`.

## Pegadinhas do Cinnamon 6.x

- **Callbacks de `settings.bind()`:** `Lang.bind(bindObject, callback, user_data)` passa `undefined` como 1º argumento quando `user_data` é omitido. Leia sempre a propriedade em `this` (ex.: `this.gtkThemeLight`), nunca o parâmetro do callback.
- **Alteração de `gtk-theme`:** Dispare `gsettings set org.cinnamon.desktop.interface gtk-theme <tema>` via `Gio.Subprocess` em vez de `Gio.Settings.set_string()` direto no processo `cinnamon`, evitando a condição de corrida síncrona no Muffin que deixa o botão fechar (`X`) com a cor anterior.
- **Ícones customizados:** Use `this.set_applet_icon_path(path)` para SVGs coloridos e `this.set_applet_icon_symbolic_path(path)` para SVGs `-symbolic.svg`.

## Traduções (`gettext`)

- Envolva toda string de UI em `applet.js` com `_("...")`.
- Atualize `po/daynight-theme-sync@phenrique-coder.pot` e `po/pt_BR.po` (com cabeçalhos completos `PO-Revision-Date`, `Last-Translator`, `Language-Team`).
- Valide com `msgfmt --check -o /dev/null files/daynight-theme-sync@phenrique-coder/po/pt_BR.po` (deve retornar 0 sem avisos).
