# herdr-themes

Extra colour themes for [herdr](https://herdr.dev) desktop.

| Theme | Appearance |
|---|---|
| `gruvbox-dark` | dark |
| `gruvbox-light` | light |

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
herdr plugin action invoke herdr-themes.uninstall
```

This deletes the themes and uninstalls the plugin. Use it instead of
`herdr plugin uninstall`, which can't remove the theme files. A layout showing
one of these themes falls back to herdr's default.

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
