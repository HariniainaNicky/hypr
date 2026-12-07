# Hyprland config

Configuration personnelle de Hyprland, organisée en modules Lua.

## Structure

- `hyprland.lua` charge les modules de configuration.
- `input.lua`, `keybinds.lua`, `general.lua`, `decoration.lua`, `animation.lua`, `other.lua` et `window-rule.lua` règlent Hyprland.
- `exec.lua` lance les applications de session.
- `scripts/` contient les scripts de capture et de sélection de fond d’écran.
- `wallust/` contient les couleurs générées pour Hyprland.

## À adapter avant réutilisation

- `input.lua` contient un agencement clavier personnalisé.
- `general.lua` configure la sortie `HDMI-A-2` en miroir de `eDP-1`.
- `exec.lua`, `keybinds.lua` et `scripts/WallpaperSelect.sh` appellent Noctalia.
- Les raccourcis lancent aussi Kitty, Rofi, `rmpc`, `wlogout`, `wpctl`, `brightnessctl`, `playerctl`, `grim` et `slurp`.
- Cette configuration utilise l’API Lua `hl` disponible dans l’environnement Hyprland de cette machine ; ce n’est pas un fichier `hyprland.conf` standard.

Garder une copie de la configuration actuelle avant de remplacer `~/.config/hypr`, puis adapter les sorties, le clavier et les commandes aux applications installées.
