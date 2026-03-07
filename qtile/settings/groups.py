from libqtile.config import Group, Key
from libqtile.lazy import lazy

from .keys import keys, mod

group_names = ["1", "2", "3", "4", "5", "6"]

# Uncomment only one of the following lines
# group_labels = ["⬤"] * len(group_names)
group_labels = ["1", "2", "3", "4", "5", "6"]
# group_labels = ["一", "二", "三", "四", "五", "六"]
# group_labels = [" ", " ", " ",  " ", " ", " "],
# group_labels = [" 1   ", " 2   ", " 3   ",  " 4   ", " 5  ", " 6   ", " 7   ", " 8   "]
# group_labels = ["DEV", "WWW", "SYS", "DOC", "VBOX", "CHAT", "MUS", "VID", "GFX", "MISC"]

# The default layout for each of the 10 workspaces
group_layouts = ["monadtall"] * len(group_names)


def init_groups(n_monitors):
    groups = []
    current_screen_groups = []
    for i in range(len(group_names)):
        current_screen_groups.append(
            Group(
                name=group_names[i],
                layout=group_layouts[i].lower(),
                label=group_labels[i],
                screen_affinity=0,
            )
        )
    groups.append(current_screen_groups)

    for j in range(1, n_monitors):
        current_screen_groups = []
        for i in range(len(group_names)):
            current_screen_groups.append(
                Group(
                    name=f"{group_names[i]}_{j}",
                    layout=group_layouts[i].lower(),
                    label=group_labels[i],
                    screen_affinity=j,
                )
            )
        groups.append(current_screen_groups)

    return groups


def go_to_group_on_screen(group_name_base):
    def _inner(qtile):
        # Get the index of the screen we are currently looking at
        screen_index = qtile.current_screen.index

        # Determine the actual group name based on the screen
        # If screen 0, name is "1". If screen 1, name is "1_1"
        if screen_index == 0:
            target_group = group_name_base
        else:
            target_group = f"{group_name_base}_{screen_index}"

        # If the group exists, switch to it
        if target_group in qtile.groups_map:
            qtile.groups_map[target_group].toscreen()

    return _inner


def move_window_to_group_on_screen(group_name_base):
    def _inner(qtile):
        screen_index = qtile.current_screen.index

        if screen_index == 0:
            target_group = group_name_base
        else:
            target_group = f"{group_name_base}_{screen_index}"

        if target_group in qtile.groups_map and qtile.current_window:
            qtile.current_window.togroup(target_group)

    return _inner


def bind_groups(groups):
    # We iterate over the *base names* ("1", "2", "3"...)
    for g in groups[0]:
        keys.extend(
            [
                # mod + number = switch to that group on CURRENT screen
                Key(
                    [mod],
                    g.name,
                    lazy.function(go_to_group_on_screen(g.name)),
                    desc=f"Switch to group {g.name} on current monitor",
                ),
                # mod + shift + number = move window to that group on CURRENT screen
                Key(
                    [mod, "shift"],
                    g.name,
                    lazy.function(move_window_to_group_on_screen(g.name)),
                    desc=f"Move window to group {g.name} on current monitor",
                ),
            ]
        )
