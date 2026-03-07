import os

from libqtile.config import Key
from libqtile.lazy import lazy

mod = "mod4"
terminal = "kitty"
browser = "librewolf"
file_manager = "thunar"

home = os.path.expanduser("~")
script_dir = os.path.join(home, ".local/bin")

# Define the specific scripts
vol_script = os.path.join(script_dir, "changevolume.sh")
backlight_script = os.path.join(script_dir, "backlight.sh")

keys = [
    Key(key[0], key[1], *key[2:])
    for key in [
        # ------------ Brightness and Audio ------------
        ([], "XF86AudioLowerVolume", lazy.spawn(f"{vol_script} down")),
        ([], "XF86AudioMute", lazy.spawn(f"{vol_script} mute")),
        ([], "XF86AudioRaiseVolume", lazy.spawn(f"{vol_script} up")),
        ([], "XF86MonBrightnessUp", lazy.spawn(f"{backlight_script} up")),
        ([], "XF86MonBrightnessDown", lazy.spawn(f"{backlight_script} down")),

        # ------------ Window Configs ------------
        # Toggle the bar
        ([mod, "shift"], "b", lazy.hide_show_bar()),

        # Switch between windows (focusstack)
        ([mod], "j", lazy.layout.down()),
        ([mod], "k", lazy.layout.up()),

        # Rotate windows (rotatestack)
        ([mod, "shift"], "j", lazy.layout.shuffle_down()),
        ([mod, "shift"], "k", lazy.layout.shuffle_up()),

        # Master management (incnmaster)
        ([mod], "i", lazy.layout.increase_nmaster()),
        ([mod, "shift"], "i", lazy.layout.decrease_nmaster()),

        # Change window sizes (setmfact)
        ([mod, "shift"], "h", lazy.layout.shrink_main()),
        ([mod, "shift"], "l", lazy.layout.grow_main()),

        # Kill window
        ([mod], "w", lazy.window.kill()),

        # Layouts (Simulating dwm setlayout)
        (
            [mod],
            "t",
            lazy.group.setlayout("monadtall"),
        ),  # Assuming 'tile' is in your layouts
        ([mod], "f", lazy.window.toggle_fullscreen()),
        ([mod], "m", lazy.group.setlayout("max")),
        ([mod], "space", lazy.next_layout()),

        # Toggle floating
        ([mod, "shift"], "f", lazy.window.toggle_floating()),

        # Switch focus of monitors
        ([mod], "comma", lazy.prev_screen()),
        ([mod], "period", lazy.next_screen()),

        # Send window to other monitor (tagmon)
        ([mod, "shift"], "comma", lazy.window.toscreen(0)),
        ([mod, "shift"], "period", lazy.window.toscreen(1)),

        # Gaps (Simulating setgaps)
        ([mod], "u", lazy.layout.grow_margin(5)),
        ([mod, "shift"], "u", lazy.layout.shrink_margin(5)),

        # ------------ App Configs ------------
        # Visual Toggles (via scripts)
        ([mod, "shift"], "u", lazy.spawn("toggle_blur")),
        ([mod], "l", lazy.spawn("light_mode.sh")),

        # Menus
        ([mod, "shift"], "w", lazy.spawn("wallpapermenu")),
        ([mod, "shift"], "m", lazy.spawn("rofi -show drun")),
        ([mod], "p", lazy.spawn("powermenu")),
        ([mod, "shift"], "p", lazy.spawn("rofi-projects.sh")),

        # Core Apps
        ([mod], "Return", lazy.spawn(terminal)),
        ([mod], "b", lazy.spawn(browser)),
        ([mod], "e", lazy.spawn(f"{terminal} -e lf")),
        ([mod, "shift"], "e", lazy.spawn(file_manager)),
        ([mod], "c", lazy.spawn("qalculate-gtk")),

        # Screenshots
        ([mod], "s", lazy.spawn("screenshot.sh")),
        ([mod, "shift"], "s", lazy.spawn("screenshot.sh select")),
        ([mod, "control"], "s", lazy.spawn("screenshot.sh clip")),

        # System
        ([mod, "control"], "r", lazy.restart()),
        ([mod, "control"], "q", lazy.shutdown()),
    ]
]
