# pylint: disable=C0111
c = c  # noqa: F821 pylint: disable=E0602,C0103
config = config  # noqa: F821 pylint: disable=E0602,C0103
# pylint settings included to disable linting errors

import subprocess
def read_xresources(prefix):
    props = {}
    x = subprocess.run(['xrdb', '-query'], capture_output=True, check=True, text=True)
    lines = x.stdout.split('\n')
    for line in filter(lambda l : l.startswith(prefix), lines):
        prop, _, value = line.partition(':\t')
        props[prop] = value
    return props

xresources = read_xresources("*")

# Helper to safely get colors with a fallback
def xget(key, fallback='#000000'):
    return xresources.get(key, fallback)

# Define the Palette from Xresources
# We map typical Xresource keys (*.color0, *.background) to variable names
colors = {
    'bg':       xget('*.background', '#282828'),
    'fg':       xget('*.foreground', '#ebdbb2'),
    'black':    xget('*.color0',     '#282828'),
    'red':      xget('*.color1',     '#cc241d'),
    'green':    xget('*.color2',     '#98971a'),
    'yellow':   xget('*.color3',     '#d79921'),
    'blue':     xget('*.color4',     '#458588'),
    'magenta':  xget('*.color5',     '#b16286'),
    'cyan':     xget('*.color6',     '#689d6a'),
    'white':    xget('*.color7',     '#a89984'),
}

# Define Transparency
# Hex alpha values: 00=0%, 80=50%, AA=66%, CC=80%, FF=100%
alpha_level = "CC" 
transparent_bg = f"{colors['bg']}{alpha_level}"

# Apply Colors to Qutebrowser

# --- TABS ---
# Bar background (make this transparent to see wallpaper behind tabs if compositor allows)
c.colors.tabs.bar.bg = transparent_bg

# Inactive Tabs (Even/Odd) - Transparent
c.colors.tabs.even.bg = transparent_bg
c.colors.tabs.odd.bg = transparent_bg
c.colors.tabs.even.fg = colors['fg']
c.colors.tabs.odd.fg = colors['fg']

# Active Tab - Solid and Distinct (using Blue as accent)
c.colors.tabs.selected.even.bg = colors['blue']
c.colors.tabs.selected.odd.bg = colors['blue']
c.colors.tabs.selected.even.fg = colors['bg']
c.colors.tabs.selected.odd.fg = colors['bg']

# Tab Indicators (e.g. audio playing)
c.colors.tabs.indicator.start = colors['blue']
c.colors.tabs.indicator.stop = colors['green']
c.colors.tabs.indicator.error = colors['red']


# --- STATUS BAR ---
c.colors.statusbar.normal.bg = colors['bg']
c.colors.statusbar.normal.fg = colors['fg']

# Insert Mode (Green)
c.colors.statusbar.insert.bg = colors['green']
c.colors.statusbar.insert.fg = colors['bg']

# Command Mode (Darker/Solid)
c.colors.statusbar.command.bg = colors['black']
c.colors.statusbar.command.fg = colors['white']

# Passthrough Mode (Blue)
c.colors.statusbar.passthrough.bg = colors['blue']
c.colors.statusbar.passthrough.fg = colors['bg']


# --- HINTS ---
# The little boxes that appear when you press 'f'
c.colors.hints.bg = colors['yellow']
c.colors.hints.fg = colors['black']
c.colors.hints.match.fg = colors['red'] # The typed character color


# --- COMPLETION MENU (e.g. :open) ---
c.colors.completion.category.bg = colors['bg']
c.colors.completion.category.fg = colors['blue']
c.colors.completion.item.selected.bg = colors['blue']
c.colors.completion.item.selected.fg = colors['bg']
c.colors.completion.item.selected.border.top = colors['blue']
c.colors.completion.item.selected.border.bottom = colors['blue']

c.tabs.title.format = "{audio}{current_title}"
c.fonts.web.size.default = 20

c.url.searchengines = {
# note - if you use duckduckgo, you can make use of its built in bangs, of which there are many! https://duckduckgo.com/bangs
        'DEFAULT': 'https://duckduckgo.com/?q={}',
        '!aw': 'https://wiki.archlinux.org/?search={}',
        '!apkg': 'https://archlinux.org/packages/?sort=&q={}&maintainer=&flagged=',
        '!gh': 'https://github.com/search?o=desc&q={}&s=stars',
        '!yt': 'https://www.youtube.com/results?search_query={}',
        }

c.completion.open_categories = ['searchengines', 'quickmarks', 'bookmarks', 'history', 'filesystem']

config.load_autoconfig() # load settings done via the gui

c.auto_save.session = True # save tabs on quit/restart

c.url.start_pages = "file:///home/rafa/.config/startpage/index.html"
c.url.default_page = "file:///home/rafa/.config/startpage/index.html"
c.zoom.default = '120%'

# Aliases for commands. The keys of the given dictionary are the
# aliases, while the values are the commands they map to.
# Type: Dict
c.aliases = {'q': 'quit', 'w': 'session-save', 'wq': 'quit --save'}

c.downloads.location.directory = '~/Downloads'


# keybinding changes
config.bind('=', 'cmd-set-text -s :open')
config.bind('h', 'history')
config.bind('cs', 'cmd-set-text -s :config-source')
config.bind('tH', 'config-cycle tabs.show multiple never')
config.bind('sH', 'config-cycle statusbar.show always never')
config.bind('T', 'hint links tab')
config.bind('pP', 'open -- {primary}')
config.bind('pp', 'open -- {clipboard}')
config.bind('pt', 'open -t -- {clipboard}')
config.bind('qm', 'macro-record')
config.bind('tT', 'config-cycle tabs.position top left')
config.bind('gJ', 'tab-move +')
config.bind('gK', 'tab-move -')
config.bind('gm', 'tab-move')

config.bind('M', 'hint links spawn mpv {hint-url}')
config.bind('P', 'hint links spawn mpv {hint-url} --no-video')
config.bind('F', 'hint links spawn librewolf {hint-url}')
config.bind('Z', 'hint links spawn kitty yt-dlp {hint-url} --restrict-filenames --audio-format alac')

# dark mode setup
c.colors.webpage.darkmode.enabled = True
c.colors.webpage.darkmode.algorithm = 'lightness-cielab'
c.colors.webpage.darkmode.policy.images = 'never'
config.set('colors.webpage.darkmode.enabled', False, 'file://*')

# styles, cosmetics
# c.content.user_stylesheets = ["~/.config/qutebrowser/styles/youtube-tweaks.css"]
c.tabs.padding = {'top': 5, 'bottom': 5, 'left': 9, 'right': 9}
c.tabs.indicator.width = 0 # no tab indicators
c.window.transparent = True # apparently not needed
c.tabs.width = '7%'

# fonts
c.fonts.default_family = "Libertinus Sans"
c.fonts.default_size = '13pt'
c.fonts.web.family.fixed = "Libertinus Sans"
c.fonts.web.family.sans_serif = "Libertinus Sans"
c.fonts.web.family.serif = "Libertinus Sans"
c.fonts.web.family.standard = "Libertinus Sans"

# privacy - adjust these settings based on your preference
# config.set("completion.cmd_history_max_items", 0)
# config.set("content.private_browsing", True)
config.set("content.webgl", False, "*")
config.set("content.canvas_reading", False)
config.set("content.geolocation", False)
config.set("content.webrtc_ip_handling_policy", "default-public-interface-only")
config.set("content.cookies.accept", "all")
config.set("content.cookies.store", True)
# config.set("content.javascript.enabled", False) # tsh keybind to toggle

# Adblocking info -->
# For yt ads: place the greasemonkey script yt-ads.js in your greasemonkey folder (~/.config/qutebrowser/greasemonkey).
# The script skips through the entire ad, so all you have to do is click the skip button.
# Yeah it's not ublock origin, but if you want a minimal browser, this is a solution for the tradeoff.
# You can also watch yt vids directly in mpv, see qutebrowser FAQ for how to do that.
# If you want additional blocklists, you can get the python-adblock package, or you can uncomment the ublock lists here.
c.content.blocking.enabled = True
# c.content.blocking.method = 'adblock' # uncomment this if you install python-adblock
# c.content.blocking.adblock.lists = [
#         "https://github.com/ewpratten/youtube_ad_blocklist/blob/master/blocklist.txt",
#         "https://github.com/uBlockOrigin/uAssets/raw/master/filters/legacy.txt",
#         "https://github.com/uBlockOrigin/uAssets/raw/master/filters/filters.txt",
#         "https://github.com/uBlockOrigin/uAssets/raw/master/filters/filters-2020.txt",
#         "https://github.com/uBlockOrigin/uAssets/raw/master/filters/filters-2021.txt",
#         "https://github.com/uBlockOrigin/uAssets/raw/master/filters/filters-2022.txt",
#         "https://github.com/uBlockOrigin/uAssets/raw/master/filters/filters-2023.txt",
#         "https://github.com/uBlockOrigin/uAssets/raw/master/filters/filters-2024.txt",
#         "https://github.com/uBlockOrigin/uAssets/raw/master/filters/badware.txt",
#         "https://github.com/uBlockOrigin/uAssets/raw/master/filters/privacy.txt",
#         "https://github.com/uBlockOrigin/uAssets/raw/master/filters/badlists.txt",
#         "https://github.com/uBlockOrigin/uAssets/raw/master/filters/annoyances.txt",
#         "https://github.com/uBlockOrigin/uAssets/raw/master/filters/annoyances-cookies.txt",
#         "https://github.com/uBlockOrigin/uAssets/raw/master/filters/annoyances-others.txt",
#         "https://github.com/uBlockOrigin/uAssets/raw/master/filters/badlists.txt",
#         "https://github.com/uBlockOrigin/uAssets/raw/master/filters/quick-fixes.txt",
#         "https://github.com/uBlockOrigin/uAssets/raw/master/filters/resource-abuse.txt",
#         "https://github.com/uBlockOrigin/uAssets/raw/master/filters/unbreak.txt"]
