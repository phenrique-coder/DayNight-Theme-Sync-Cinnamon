---
name: memory-and-lifecycle
description: Diretrizes de ciclo de vida, desconexão de sinais, remoção de timers GLib, limpeza de overlays Clutter e prevenção de vazamentos de memória em applets Cinnamon.
---

# Gerenciamento de Memória e Ciclo de Vida (Cinnamon Applet)

Use esta skill ao trabalhar com sinais, timers, proxies D-Bus, atalhos globais ou animações Clutter.

## Regras Obrigatórias

1. **Sem `return` antecipado em limpeza:** Nunca use `if (!this._foo) return;` dentro de `on_applet_removed_from_panel()` ou `destroy()`. Proteja cada recurso individualmente com `if (this._foo) { ... }`.
2. **Timers GLib (`GLib.timeout_add` / `GLib.timeout_add_seconds`):**
   - Armazene cada ID em uma propriedade direta de instância (ex.: `this._scheduleTimeoutId = null;`).
   - Sempre remova o timer anterior antes de criar um novo:
     ```js
     if (this._fooTimeoutId) {
         GLib.source_remove(this._fooTimeoutId);
         this._fooTimeoutId = null;
     }
     ```
   - Zere o ID imediatamente no início do callback de timers *one-shot* (`GLib.SOURCE_REMOVE`).
3. **Sinais (`GSettings`, `DBusProxy`, `St.ThemeContext`):**
   - Guarde o ID retornado por `.connect(...)` e desconecte em `destroy()` antes de zerar a referência do objeto.
4. **Atores e Animações Clutter:**
   - Antes de iniciar uma nova animação, chame `actor.remove_all_transitions()`.
   - Para overlays temporários adicionados em `Main.uiGroup`, remova do pai (`parent.remove_child(actor)`), chame `actor.destroy()` e zere a referência em `destroy()`.
5. **Atalhos Globais e Settings do Applet:**
   - Em `on_applet_removed_from_panel()`, sempre remova o atalho com `Main.keybindingManager.removeHotKey(this._hotkeyId)` e finalize as configurações com `this.settings.finalize()`.
