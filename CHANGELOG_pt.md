# Histórico de Alterações (Changelog)

Todas as mudanças relevantes deste projeto serão documentadas neste arquivo.

O formato é baseado em [Keep a Changelog](https://keepachangelog.com/en/1.1.0/)
e este projeto segue [Versionamento Semântico](https://semver.org/lang/pt-BR/).

## [1.0.0] - 2026-12-19

### Adicionado
- Lançamento inicial do **DayNight Theme Sync** como applet nativo para o painel do Cinnamon (`daynight-theme-sync@phenrique-coder`).
- Ícones SVG exclusivos em versão colorida (Sol e Lua) e simbólica monocromática, com animação suave de rotação e zoom.
- Transição suave em tela cheia (*crossfade*) via `TransitionManager`, sincronizada com `St.ThemeContext` do Cinnamon e repintura de apps Electron.
- Alternância de temas do sistema para GTK, Desktop Cinnamon, Ícones, Cursor e `color-scheme` (`org.x.apps.portal` + `org.gnome.desktop.interface`), com preview em tempo real, detecção dinâmica de temas instalados e captura com um clique.
- Modos de automação: Manual, Luz Noturna do Cinnamon (`org.cinnamon.SettingsDaemon.Color`) e Horário Fixo com sobrescrita manual temporária até a próxima transição real.
- Sincronização de papel de parede Dia/Noite com suporte a imagem única e pastas de slideshow nativas do Cinnamon (6.0–6.8+).
- Detecção dinâmica e sincronização de temas para apps terceiros: VS Code, Antigravity IDE, Zed Editor, Alacritty, Kitty e Ghostty (com edição in-place segura para JSONC).
- Sincronização de brilho da tela em tempo real via D-Bus `org.cinnamon.SettingsDaemon.Power.Screen`.
- Execução de comandos shell personalizados ao alternar entre Claro e Escuro.
- Atalho de teclado global e comportamento configurável para clique esquerdo e clique do meio no painel.
- Suporte a internacionalização com traduções em Inglês e Português do Brasil (`pt_BR`).
