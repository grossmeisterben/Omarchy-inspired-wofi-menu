choice=$(cut -d':' -f1 .config/wofi/scripts/menus/submenu-3/actions-submenu3 |
  wofi --dmenu --prompt "Search:" --lines 6 --width 240 --insensitive)

exit_code=$?

if [ $exit_code -ne 0 ]; then
  exit
fi

[ -z "$choice" ] && ~/.config/wofi/scripts/menus/main/run-main.sh

cmd=$(grep "^$choice:" .config/wofi/scripts/menus/submenu-3/actions-submenu3 | cut -d':' -f2- | xargs)

eval "$cmd"
