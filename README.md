# Gruvbox Terminal

[![Release](https://img.shields.io/github/v/release/ooodnakov/aurora-gruvbox-theme?style=flat-square)](https://github.com/ooodnakov/aurora-gruvbox-theme/releases/latest)
[![License: MIT](https://img.shields.io/badge/license-MIT-83A598?style=flat-square)](LICENSE)

An [Aurora](https://github.com/mollie2999/Aurora) theme on [morhetz's Gruvbox](https://github.com/morhetz/gruvbox) **Dark Hard** palette, set in **MesloLGSDZ Nerd Font Mono**, with a slim 44 px title bar and a 28 px terminal-style status strip.

- **Hard canvas** `#1D2021`; surfaces step through Gruvbox's own ladder `bg0` → `bg0_s` → `bg1` — no foreign grays.
- **MesloLGSDZ Nerd Font Mono** is bundled and used for the whole UI (regular, bold, and mono families). Font scale is preset to `0.96` because Meslo is wider than Inter.
- **Slim shell**: logo, back/forward, centered navigation, avatar, notifications, chats, downloads, menu, and a close button in one row. Shell labels are in Russian; the status strip shows `Библиотека: N · Онлайн: N`, a 300 px downloads bar, and `Друзья`.
- **Quiet effects** (`theme.rhai`): a faint accent wash at the top of the canvas, a 1 px top highlight on the chrome bars, and a thin accent ring on hovered cards. No animation.
- **Custom logo**: an orange `>_` prompt mark (`assets/logo.png`).
- Aurora's default library shelves are untouched — the theme has no `[[library]]` overrides.

## Palette

| Role | Gruvbox name | Hex |
| --- | --- | --- |
| Canvas / chrome | `bg0_h` | `#1D2021` |
| Card surface | `bg0` | `#282828` |
| Raised / input | `bg0_s` | `#32302F` |
| Hover / border | `bg1` | `#3C3836` |
| Text | `fg1` | `#EBDBB2` |
| Dim text | `fg4` | `#A89984` |
| Faint text | `gray` | `#928374` |
| Accent | bright orange | `#FE8019` |
| Play | green | `#98971A` |
| Online | bright blue | `#83A598` |
| In game | bright green | `#B8BB26` |
| Away | bright yellow | `#FABD2F` |
| Danger | bright red | `#FB4934` |
| Discount | dark green | `#79740E` |

## Options

- **Accent Color** — Orange (default), Yellow, Green, Aqua, Blue, Purple, Red.
- **Background** — Dark Hard (`#1D2021`, default), Dark Medium (`#282828`), Dark Soft (`#32302F`), and Light Soft (`#FBF1C7`). The light variant switches `dark = false` and swaps text/status colors for contrast.
- **Corner Radius** — 0–12 px, default `6`.
- **Text Size** — 85–115%, default `96%`.

## Install

1. Download `gruvbox-theme.zip` from [Releases](https://github.com/ooodnakov/aurora-gruvbox-theme/releases/latest).
2. In Aurora open **Settings → Appearance → Install Theme…** and pick the ZIP.
3. Activate **Gruvbox Dark (Hard)** and restart Aurora if the theme was installed while it was already running with Hot-Reload off.

For development, unpack the repository into `%APPDATA%\SteamInRust\SteamInRust\config\themes\gruvbox` (Windows) or `~/.config/steaminrust/themes/gruvbox` (Linux) and enable **Hot-Reload**.

## Release

CI validates `theme.toml`/`layout.toml`, bundles the flat install ZIP, and attaches it to a GitHub Release on every `v*` tag:

```sh
git tag v2.0.0
git push origin v2.0.0
```

## License

Theme source, layout, script, and logo: MIT — see [LICENSE](LICENSE).

Bundled Meslo LG S DZ Nerd Font Mono is a patched build of André Berg's Meslo LG (Apache License 2.0), distributed by [Nerd Fonts](https://github.com/ryanoasis/nerd-fonts); its license ships at `assets/fonts/LICENSE.txt`.
