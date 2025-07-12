# Antonio Sarosi
# https://youtube.com/c/antoniosarosi
# https://github.com/antoniosarosi/dotfiles

# Qtile keybindings

from libqtile.config import Key
from libqtile.command import lazy

mod = "mod4"
terminal = "alacritty"
browser = "librewolf"
file_manager = "pcmanfm"

keys = [Key(key[0], key[1], *key[2:]) for key in [
    # ------------ Window Configs ------------

    # Switch between windows in current stack pane
    ([mod], "j", lazy.layout.down()),
    ([mod], "k", lazy.layout.up()),
    ([mod], "h", lazy.layout.left()),
    ([mod], "l", lazy.layout.right()),

    # Change window sizes (MonadTall)
    ([mod, "shift"], "l", lazy.layout.grow()),
    ([mod, "shift"], "h", lazy.layout.shrink()),

    # Toogle full screen 
    ([mod], "f", lazy.window.toggle_fullscreen()),

    # Toggle floating
    ([mod, "shift"], "f", lazy.window.toggle_floating()),

    # Move windows up or down in current stack
    ([mod, "shift"], "j", lazy.layout.shuffle_down()),
    ([mod, "shift"], "k", lazy.layout.shuffle_up()),

    # Toggle between different layouts 
    ([mod], "Tab", lazy.next_layout()),
    ([mod, "shift"], "Tab", lazy.prev_layout()),

    # Kill window
    ([mod], "w", lazy.window.kill()),

    # Switch focus of monitors
    ([mod], "period", lazy.next_screen()),
    ([mod], "comma", lazy.prev_screen()),

    # Restart Qtile
    ([mod, "control"], "r", lazy.restart()),

    ([mod, "control"], "q", lazy.shutdown()),
    # ([mod], "r", lazy.spawncmd()),

    # ------------ App Configs ------------
 
    # Menu
    ([mod], "m", lazy.spawn("rofi -show drun")),

    # Path menu
    ([mod, "shift"], "m", lazy.spawn("rofi -show run")),

    # Browser
    ([mod], "b", lazy.spawn(browser)),

    # File Explorer
    ([mod], "e", lazy.spawn(file_manager)),

    # Terminal
    ([mod], "Return", lazy.spawn(terminal)),

    # Calculator
    ([mod], "c", lazy.spawn("qalculate-gtk")),

    # Rofi calculator
    ([mod, "shift"], "c", lazy.spawn("rofi -show calc -modi calc -no-show-match -no-sort")),

    # Useful commands 
    ([mod, "control"], "u", lazy.spawn("alacritty -e nvim Documents/useful-commands.md")),

    # Screenshot
    ([mod], "s", lazy.spawn("scrot")),
    ([mod, "shift"], "s", lazy.spawn("scrot -s")),

    # Powermenu
    ([mod], "p", lazy.spawn("powermenu")),

]]
