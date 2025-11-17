#! /bin/sh

monitor=$1

if [ -z "$monitor" ]; then
	monitor="eDP-1"
fi


xsetroot -cursor_name left_ptr &

echo "starting ibus"
ibus-daemon &

echo "starting touchpad script"
~/dotfiles/bspwm/scripts/touchpad.sh &

echo "starting picom script"
~/dotfiles/picom/launch.sh &

echo "starting sxhkd script"
~/dotfiles/sxhkd/launch.sh &

# echo "starting keepalive script"
# ~/keepalive.sh &

echo "starting polybar script"
~/dotfiles/polybar/launch.sh $monitor &

echo "restoring background"
nitrogen --restore &

echo "setting up bspwm"
bspc monitor "$monitor" -d 1 2 3 4 5 6 7 8 9 10
bspc config border_width         0
bspc config window_gap           4

bspc config top_padding 0
bspc config bottom_padding 0

bspc config split_ratio          0.52
bspc config borderless_monocle   true
bspc config gapless_monocle      false

## Focus on hover
bspc config focus_follows_pointer false

########## floating windows

bspc rule -a GlobalProtect state=floating sticky 
bspc rule -a PanGPUI state=floating sticky 
bspc rule -a "Microsoft Teams - Preview" state=floating sticky 

## sound control
bspc rule -a Pavucontrol state=floating sticky rectangle=1280x720+250+250 focus=on
bspc rule -a Lxappearance state=floating sticky 

## file manager
bspc rule -a Thunar state=floating rectangle=1280x720+250+250 focus=on ## disk analyzr
bspc rule -a Org.gnome.Nautilus state=floating sticky 

## disk analyzer
bspc rule -a Baobab state=floating sticky


# bspc rule -a Gimp desktop='^8' state=tiled follow=on
# bspc rule -a Brave-browser desktop='^2' state=tiled follow=on
# bspc rule -a Chromium desktop='2'
