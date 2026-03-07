import os

from libqtile import qtile, widget
from qtile_extras.widget.currentlayout import CurrentLayoutIcon

from .colors import GruvboxDark, load_colors
from .keys import terminal
from .path import qtile_path

IS_WAYLAND = qtile.core.name == "wayland"
IS_X11 = qtile.core.name == "x11"

colors = load_colors(GruvboxDark, alpha="ff")

widget_defaults = dict(
    # font="UbuntuMono Nerd Font Bold",
    font="JetBrainsMono Nerd Font Bold",
    fontsize=21,
    # padding = 0,
    padding=10,
    background=colors[0],
)

extension_defaults = widget_defaults.copy()


def sep(bg_color, fg_color):
    return widget.TextBox(
        text="|",
        font="JetBrainsMono Nerd Font Bold",
        background=bg_color,
        foreground=fg_color,
        padding=2,
        fontsize=14,
    )


def left_separator(fg_color, bg_color=colors[0]):
    return widget.TextBox(
        text=" ", fontsize=32, foreground=fg_color, background=bg_color, padding=0
    )


def right_separator(fg_color, bg_color=colors[0]):
    return widget.TextBox(
        text=" ", fontsize=32, foreground=fg_color, background=bg_color, padding=0
    )


def tray_widget():
    if IS_WAYLAND:
        return widget.StatusNotifier(padding=6)
    else:
        return widget.Systray(padding=6, background=colors[0])


def workspaces(visible_groups):
    return [
        widget.GroupBox(
            font="JetBrainsMono Nerd Font Bold, NotoSansJP Bold",
            fontsize=17,
            margin_y=3,
            margin_x=4,
            padding_y=5,
            padding_x=5,
            hide_unused=True,
            borderwidth=3,
            active=colors[3],
            inactive=colors[1],
            rounded=True,
            visible_groups=visible_groups,
            highlight_color=colors[6],
            highlight_method="text",
            this_current_screen_border=colors[2],
            block_highlight_text_color=colors[1],
            background=colors[6],
        ),
        right_separator(colors[6]),
        CurrentLayoutIcon(
            foreground=colors[1],
            background=colors[0],
            scale=0.65,
            custom_icon_paths=[os.path.join(qtile_path, "icons")],
        ),
        sep(colors[2], colors[9]),
        widget.WindowName(
            foreground=colors[1], background=colors[0], max_chars=50, padding=10
        ),
    ]


def init_widgets(groups, include_tray=True):
    widgets = [
        *workspaces(groups),
        # --- Hardware Module (Updates, CPU, Memory) ---
        left_separator(colors[2]),  # Dark Background
        # Updates
        widget.CheckUpdates(
            colour_have_updates=colors[3],
            colour_no_updates=colors[4],
            no_update_string="",
            display_format="󰚰 {updates}",
            update_interval=1800,
            background=colors[2],
            custom_command="{ timeout 20 checkupdates 2>/dev/null || true; }",
            mouse_callbacks={
                "Button1": lambda: qtile.cmd_spawn("kitty -e sudo pacman -Syyu")
            },
        ),
        sep(colors[2], colors[9]),
        # CPU
        widget.CPU(
            foreground=colors[7],
            background=colors[2],
            format="󰍹  {load_percent}%",
            update_interval=3.0,
            mouse_callbacks={"Button1": lambda: qtile.cmd_spawn(terminal + " -e htop")},
        ),
        sep(colors[2], colors[9]),
        # Memory
        widget.Memory(
            foreground=colors[4],
            background=colors[2],
            format="  {MemUsed:.0f}{mm}",
            measure_mem="G",
            update_interval=3.0,
            mouse_callbacks={"Button1": lambda: qtile.cmd_spawn(terminal + " -e htop")},
        ),
        right_separator(colors[2], colors[8]),
        # Forecast
        widget.GenPollCommand(
            foreground=colors[2],
            background=colors[8],
            cmd=os.path.join(os.path.expanduser("~"), ".local/bin", "forecast.sh"),
            update_interval=300,
            fmt="{}",
        ),
        # sep(colors[8], colors[2]),
        # Battery
        # widget.GenPollCommand(
        #     foreground=colors[2],
        #     background=colors[8],
        #     cmd="/home/rafa/.config/dwm/scripts/dwmbattery",
        #     update_interval=60,
        # ),
        right_separator(colors[8], colors[3]),
        # --- Clock Module ---
        widget.Clock(
            foreground=colors[6],
            background=colors[3],
            format="󰥔 %H:%M",
            mouse_callbacks={"Button1": lambda: qtile.cmd_spawn("notify-date")},
        ),
        sep(colors[3], colors[6]),
        widget.Clock(
            foreground=colors[6],
            background=colors[3],
            format="󰃭 %d/%m/%y",
            mouse_callbacks={"Button1": lambda: qtile.cmd_spawn("notify-date")},
        ),
        right_separator(colors[3]),
    ]

    if include_tray:
        # Add a pill for the tray if needed
        widgets.extend(
            [
                # left_separator(colors[0], "#00000000"),
                tray_widget(),
                widget.Spacer(length=10, background=colors[0]),
                # right_separator(colors[0], "#00000000"),
            ]
        )

    return widgets


def init_secondary_widgets(groups):
    widgets = [
        *workspaces(groups),
        right_separator(colors[2], colors[3]),
        # --- Clock Module ---
        widget.Clock(
            foreground=colors[6],
            background=colors[3],
            format="󰥔 %H:%M",
            mouse_callbacks={"Button1": lambda: qtile.cmd_spawn("notify-date")},
        ),
    ]

    return widgets
