# herdr-themes

Popular colour themes for [herdr](https://herdr.dev) desktop: 13 themes from
8 families, each taken from the theme's official palette. Needs herdr 0.9.0 or
later on macOS or Linux.

| Theme | Appearance |
|---|---|
| `gruvbox-dark` | dark |
| `gruvbox-light` | light |
| `vscode-dark` | dark |
| `vscode-light` | light |
| `monokai` | dark |
| `catppuccin-mocha` | dark |
| `catppuccin-latte` | light |
| `tokyo-night` | dark |
| `tokyo-night-day` | light |
| `dracula` | dark |
| `nord` | dark |
| `solarized-dark` | dark |
| `solarized-light` | light |

## Install

```sh
herdr plugin install MattJColes/herdr-themes
```

Then pick a theme in herdr desktop's Settings. No restart needed.

## Update

```sh
herdr plugin update herdr-themes
```

## Uninstall

```sh
herdr plugin uninstall herdr-themes && (cd ~/.config/herdr-app/themes && xargs rm -f < .herdr-themes && rm .herdr-themes)
```

This uninstalls the plugin and deletes only the themes it added. A layout
showing one of them falls back to herdr's default.

## Troubleshooting

If herdr desktop says a theme "is not one of graphite, ink, moss, paper" after
you reinstall, the layout is holding on to the moment the file was missing.
Press `ctrl-shift-l` to cycle through the layouts until you're back on yours,
and the theme loads again.

## Follow the system's light and dark mode

Add a pair to `~/.config/herdr-app/settings.json`:

```json
"theme": { "light": "gruvbox-light", "dark": "gruvbox-dark" }
```

A theme picked in Settings overrides this for that layout.

## Adding a theme

Add `themes/<name>.json` and a row to the table above:

```json
{
  "background": "#rrggbb", "foreground": "#rrggbb", "selection": "#rrggbb",
  "cursor": "#rrggbb",
  "ansi": ["16 colours: black, red, green, yellow, blue, magenta, cyan, white, then bright"],
  "colors": { "accent": "#rrggbb" }
}
```

herdr derives the panel colours from the terminal colours; `colors` overrides
any of them by name (`accent`, `surface`, `border`, ...). CI checks every file.
The themes go into `$HERDR_APP_HOME/themes`, else `~/.config/herdr-app/themes`.

## Credits

- Gruvbox palette by Pavel Pertsev ([morhetz/gruvbox](https://github.com/morhetz/gruvbox)), MIT.
- VS Code colours from Visual Studio Code's Dark Modern and Light Modern themes and default terminal palette ([microsoft/vscode](https://github.com/microsoft/vscode)), MIT.
- Monokai palette by Wimer Hazenberg ([monokai.nl](https://monokai.nl)).
- Catppuccin palette ([catppuccin/kitty](https://github.com/catppuccin/kitty)), MIT.
- Tokyo Night palette by Folke Lemaitre ([folke/tokyonight.nvim](https://github.com/folke/tokyonight.nvim)), Apache-2.0.
- Dracula palette ([dracula/kitty](https://github.com/dracula/kitty)), MIT.
- Nord palette by Arctic Ice Studio ([nordtheme/alacritty](https://github.com/nordtheme/alacritty)), MIT.
- Solarized palette by Ethan Schoonover ([altercation/solarized](https://github.com/altercation/solarized)), MIT.
