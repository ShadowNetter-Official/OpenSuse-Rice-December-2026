#!/bin/bash

theme_changer_path="$HOME/.config/theme_changer"
theme=$(printf "catppuccin-macchiato\nrosepine\n" | dmenu_custom dmenu-wl -i -p "Select theme:")


if [ -z "$theme" ]; then
  echo "aborted"
  exit 0
else
  cp "$theme_changer_path"/themes/"$theme"/kitty.conf $HOME/.config/kitty/colors.conf
  cp "$theme_changer_path"/themes/"$theme"/waybar.css $HOME/.config/waybar/colors.css
  cp "$theme_changer_path"/themes/"$theme"/waybar.jsonc $HOME/.config/waybar/config.jsonc
  pkill waybar
  nohup waybar > /dev/null 2>&1 & 
  cp "$theme_changer_path"/themes/"$theme"/dmenu.sh "$theme_changer_path"/dmenu/dmenu.sh
  cp "$theme_changer_path"/themes/"$theme"/niri.kdl $HOME/.config/niri/colors.kdl
  cp "$theme_changer_path"/themes/"$theme"/dunstrc $HOME/.config/dunst/dunstrc
  pkill dunst
  nohup dunst > /dev/null 2>&1 &
fi

echo "$theme" > "$theme_changer_path"/current_theme

echo "done"
