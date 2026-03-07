# Original by Antonio Sarosi
# https://youtube.com/c/antoniosarosi
# https://github.com/antoniosarosi/dotfiles

# Modified by me to have dwm tags behaviour

import subprocess

from libqtile import bar
from libqtile.config import Screen
from libqtile.log_utils import logger

from .groups import bind_groups, init_groups
from .widgets import init_secondary_widgets, init_widgets


def status_bar(widgets):
    # return bar.Bar(widgets, size=30, margin=[8, 12, 0, 12], opacity=1)
    return bar.Bar(widgets, size=30, opacity=1)


def get_connected_monitors():

    xrandr = "xrandr | grep -w 'connected' | cut -d ' ' -f 2 | wc -l"

    command = subprocess.run(
        xrandr,
        shell=True,
        stdout=subprocess.PIPE,
        stderr=subprocess.PIPE,
    )

    if command.returncode != 0:
        error = command.stderr.decode("UTF-8")
        logger.error(f"Failed counting monitors using {xrandr}:\n{error}")
        connected_monitors = 1
    else:
        connected_monitors = int(command.stdout.decode("UTF-8"))

    return connected_monitors


# Generate the groups separated by screen (List of Lists)
# We use this for your internal logic (binding keys, assigning to screens)
groups_by_screen = init_groups(get_connected_monitors())

# FLATTEN the list for Qtile (CRITICAL FIX)
# Qtile looks for a variable named 'groups' that must be a flat list of Group objects.
groups = [g for screen_list in groups_by_screen for g in screen_list]

# Bind keys using the nested list (since bind_groups function expects groups[0])
bind_groups(groups_by_screen)

# Initialize Screens
# We must pass the list of NAMES (strings) to init_widgets, not the Group objects.
screen1_group_names = [g.name for g in groups_by_screen[0]]
screens = [Screen(top=status_bar(init_widgets(screen1_group_names)))]

# Handle multiple monitors
if len(groups_by_screen) > 1:
    for i in range(1, len(groups_by_screen)):
        # Extract names for the secondary screen
        secondary_group_names = [g.name for g in groups_by_screen[i]]
        screens.append(
            Screen(top=status_bar(init_secondary_widgets(secondary_group_names)))
        )
