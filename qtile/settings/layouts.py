from libqtile import layout
from libqtile.config import Match

from .widgets import colors

layout_conf = {
    "border_width": 3,
    "margin": 12,
    "border_focus": colors[8],
    "border_normal": colors[0],
}


layouts = [
    layout.MonadTall(**layout_conf),
    layout.MonadWide(**layout_conf),
    layout.Max(**layout_conf),
    # Try more layouts by unleashing below layouts.
    # layout.Columns(**layout_conf),
    # layout.Stack(num_stacks=2),
    # layout.Bsp(),
    # layout.Matrix(),
    # layout.MonadTall(),
    # layout.MonadWide(),
    # layout.RatioTile(),
    # layout.Tile(),
    # layout.TreeTab(),
    # layout.VerticalTile(),
    # layout.Zoomy(),
]

floating_layout = layout.Floating(
    float_rules=[
        *layout.Floating.default_float_rules,
        Match(wm_class="confirmreset"),
        Match(wm_class="dialog"),  # dialog boxes
        Match(wm_class="download"),  # downloads
        Match(wm_class="error"),  # error msgs
        Match(wm_class="file_progress"),  # file progress boxes
        Match(wm_class="lxappearance"),
        Match(wm_class="nitrogen"),
        Match(wm_class="makebranch"),
        Match(wm_class="maketag"),
        Match(wm_class="ssh-askpass"),
        Match(wm_class="qalculate-gtk"),
        Match(wm_class="Unity"),
        Match(wm_class="Qemu-system-x86_64"),
        Match(wm_class="Localsend"),
        Match(wm_class="mpv"),
        Match(wm_class="localsend"),
        Match(title="branchdialog"),
        Match(title="pinentry"),
    ],
    **layout_conf,
)
