# DayNight Theme Sync (Applet para Cinnamon)

[![Licença: GPL v3](https://img.shields.io/badge/License-GPLv3-blue.svg)](LICENSE)
[![Cinnamon](https://img.shields.io/badge/Cinnamon-6.0%20--%206.8-87cf3e.svg)](https://github.com/linuxmint/cinnamon)

> **[Read in English](README.md)**

Um **applet nativo para o painel do Cinnamon** (Linux Mint) que alterna todo o seu desktop entre os modos **Claro** e **Escuro** com um clique, atalho de teclado global, sincronização com a Luz Noturna do Cinnamon ou horário fixo — com transição suave (*crossfade*) em tela cheia.

## Capturas de Tela

![DayNight Theme Sync — Modos Claro e Escuro](screenshot.png)

| Modo Claro | Modo Escuro |
| :---: | :---: |
| ![Modo Claro](screenshots/general-light.png) | ![Modo Escuro](screenshots/general-dark.png) |

## Recursos

- **Ícones Personalizados com Animação**: Escolha entre ícones coloridos exclusivos (Sol e Lua) ou ícones simbólicos monocromáticos, com animação suave de rotação e zoom ao alternar.
- **Transição Suave de Tela (Crossfade)**: Captura a tela antes da troca e faz um fade suave assim que o painel e as janelas terminam de repintar, evitando piscadas sequenciais.
- **Controles Flexíveis no Painel**:
  - **Clique esquerdo**: Alterna Claro/Escuro na hora (ou abre o menu rápido, configurável).
  - **Clique do meio**: Executa a ação oposta.
  - **Clique direito**: Menu de contexto padrão do Cinnamon + acesso rápido a **Configurar...**.
  - **Atalho Global**: Configurável (padrão `<Super><Alt>d`).
- **Automação Inteligente**:
  - **Apenas manual**
  - **Seguir Luz Noturna do Cinnamon** (via D-Bus nativo `org.cinnamon.SettingsDaemon.Color`)
  - **Horário fixo** (horários personalizados para Claro e Escuro)
  - Trocas manuais são respeitadas até a próxima transição real.
- **Temas do Sistema com Preview em Tempo Real**:
  - Alterna **Aplicativos (GTK)**, **Desktop (Cinnamon)**, **Ícones**, **Ponteiro (Cursor)** e `color-scheme` (`org.x.apps.portal` + `org.gnome.desktop.interface` para apps GTK4/Flatpak).
  - Dropdowns populados dinamicamente com os temas instalados, preview instantâneo e botões **Capturar temas atuais** com um clique.
- **Papel de Parede Dia/Noite**: Imagem única por modo ou pastas de slideshow nativas do Cinnamon (compatível com Cinnamon 6.0–6.8+).
- **Sincronização Dinâmica de Apps Terceiros**: Detecta automaticamente quais apps compatíveis estão instalados na sua máquina e lista os temas instalados em dropdowns:
  - **VS Code**
  - **Antigravity IDE**
  - **Zed Editor**
  - **Alacritty**, **Kitty** e **Ghostty**
- **Brilho da Tela**: Ajusta o brilho em tempo real via D-Bus nativo `org.cinnamon.SettingsDaemon.Power.Screen`.
- **Comandos Personalizados**: Execute scripts ou comandos shell próprios ao entrar no modo Claro ou Escuro.
- **Idiomas**: Inglês (padrão) e Português do Brasil (`pt_BR`).

## Requisitos

- Linux Mint / Cinnamon **6.0 – 6.8**
- `gettext` (`msgfmt`) para compilar traduções (opcional)

## Instalação

### A partir do código-fonte (Symlink local)

```bash
git clone https://github.com/phenrique-coder/DayNight-Theme-Sync-Cinnamon.git
cd DayNight-Theme-Sync-Cinnamon
chmod +x install.sh
./install.sh
```

Depois, abra **Configurações do Sistema → Applets**, pesquise por **DayNight Theme Sync** e adicione ao painel.

### Desinstalação

```bash
./install.sh --uninstall
```

### Empacotar `.zip` para release

```bash
chmod +x package.sh
./package.sh
```

O pacote validado será gerado em `dist/daynight-theme-sync@phenrique-coder-v<versão>.zip`.

## Contribuição e Segurança

- Contribuições, relatos de bugs e traduções são muito bem-vindos! Veja [CONTRIBUTING.md](CONTRIBUTING.md).
- Para reportar vulnerabilidades de segurança, veja [SECURITY.md](SECURITY.md).
- Histórico de versões em [CHANGELOG_pt.md](CHANGELOG_pt.md).

## Licença

Este projeto é distribuído sob a licença **GNU General Public License v3.0** — veja o arquivo [LICENSE](LICENSE) para mais detalhes.
