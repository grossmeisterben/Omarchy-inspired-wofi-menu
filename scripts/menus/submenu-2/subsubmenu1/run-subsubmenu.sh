choice=$(cut -d':' -f1 .config/wofi/scripts/menus/submenu-2/subsubmenu1/actions-subsubmenu |
  wofi --dmenu --prompt "Search:" --lines 11 --width 240 --insensitive --fuzzy=false)

exit_code=$?

if [ $exit_code -ne 0 ]; then
  exit
fi

[ -z "$choice" ] && ~/.config/wofi/scripts/menus/submenu-2/run-submenu2.sh

cmd=$(grep "^$choice:" .config/wofi/scripts/menus/submenu-2/subsubmenu1/actions-subsubmenu | cut -d':' -f2- | xargs)

eval "$cmd"
