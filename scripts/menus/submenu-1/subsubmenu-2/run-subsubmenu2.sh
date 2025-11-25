choice=$(cut -d':' -f1 .config/wofi/scripts/menus/submenu-1/subsubmenu-2/actions-subsubmenu2 |
  wofi --dmenu --prompt "Search:" --lines 11 --width 240 --insensitive --fuzzy=false)

exit_code=$?

if [ $exit_code -ne 0 ]; then
  exit
fi

[ -z "$choice" ] && ~/.config/wofi/scripts/menus/main/run-main.sh

cmd=$(grep "^$choice:" .config/wofi/scripts/menus/submenu-1/subsubmenu-2/actions-subsubmenu2 | cut -d':' -f2- | xargs)

eval "$cmd"
