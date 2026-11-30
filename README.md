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

Installing copies the themes into herdr desktop's `themes/` folder
(`$HERDR_APP_HOME`, else `~/.config/herdr-app`). Pick one in herdr desktop's
theme picker, or follow the system appearance in `settings.json`:

```json
"theme": { "light": "gruvbox-light", "dark": "gruvbox-dark" }
```

A theme picked in the picker overrides `settings.json` for that layout.

## Uninstall

herdr plugins have no uninstall hook, so remove the theme files first:

```sh
herdr plugin action invoke --plugin herdr-themes remove
herdr plugin uninstall herdr-themes
```

## Adding a theme

Add `themes/<name>.json`:

```json
{
  "background": "#rrggbb", "foreground": "#rrggbb", "selection": "#rrggbb",
  "cursor": "#rrggbb",
  "ansi": ["16 colours: black, red, green, yellow, blue, magenta, cyan, white, then bright"],
  "colors": { "accent": "#rrggbb" }
}
```

Panel colours are derived from the terminal colours; `colors` overrides any of
them by name (`accent`, `surface`, `border`, ...). CI checks every file.

## Credits

Gruvbox palette by Pavel Pertsev ([morhetz/gruvbox](https://github.com/morhetz/gruvbox)), MIT.
