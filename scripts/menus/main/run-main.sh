choice=$(cut -d':' -f1 ~/.config/wofi/scripts/menus/main/actions-main |
  wofi --dmenu --prompt "Aktion wählen:" --lines 11 --width 240 --insensitive)

[ -z "$choice" ] && exit

cmd=$(grep "^$choice:" ~/.config/wofi/scripts/menus/main/actions-main | cut -d':' -f2- | xargs)

eval "$cmd"
