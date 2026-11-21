# So I can use my scripts without specifying the full path
export PATH=$HOME/.local/bin:$PATH

# Default programs
export EDITOR="nvim"
export TERMINAL="kitty"
export VISUAL="nvim"
export BROWSER="librewolf"
export MANPAGER='nvim +Man!'

# XDG Paths
export XDG_CONFIG_HOME=$HOME/.config
export XDG_CACHE_HOME=$HOME/.cache
export XDG_DATA_HOME=$HOME/.local/share
export XDG_STATE_HOME="$HOME/.local/state"
export XDG_SCREENSHOTS_DIR="$HOME/Pictures/screenshots/"

# Clean-up:
#export XAUTHORITY="$XDG_RUNTIME_DIR/Xauthority" # This line will break some DMs.
export PASSWORD_STORE_DIR="$XDG_DATA_HOME/password-store"
export TMUX_TMPDIR="$XDG_RUNTIME_DIR"
export CARGO_HOME="$XDG_DATA_HOME/cargo"
export GOPATH="$XDG_DATA_HOME/go"
export CARGO_HOME="$XDG_DATA_HOME/cargo"
export RUSTUP_HOME="$XDG_DATA_HOME/rustup"
export CUDA_CACHE_PATH="$XDG_CACHE_HOME/nv"
export NPM_CONFIG_USERCONFIG="$XDG_CONFIG_HOME/npm/npmrc"
export _JAVA_OPTIONS=-Djava.util.prefs.userRoot="$XDG_CONFIG_HOME/java"
export OLLAMA_MODELS=$XDG_DATA_HOME/ollama/models
export TEXMFVAR="$XDG_CACHE_HOME/texlive/texmf-var"
export TEXMFCONFIG="$XDG_CONFIG_HOME/texlive/texmf-config"
export HISTFILE="$XDG_STATE_HOME"/bash/history
export WGETRC="$XDG_CONFIG_HOME/wgetrc"
export PYTHON_HISTORY=$XDG_STATE_HOME/python_history

# Other programs
export QT_QPA_PLATFORMTHEME="gtk2"        # Have QT use gtk2 theme.
export _JAVA_AWT_WM_NONREPARENTING=1      # Fix for Java applications in dwm
export SUDO_ASKPASS="$HOME/.local/bin/rofipass"
if [ -r "$HOME/.local/share/cargo/env" ]; then
    . "$HOME/.local/share/cargo/env"
fi

export DOTFILES_ENV_LOADED=1

export PATH=$HOME/Documents/projects/chisai-os/chisaios-toolchain/opt/cross/x86_64-elf/bin:$PATH
export PATH=$HOME/Documents/projects/chisai-os/chisaios-toolchain/opt/cross/x86_64-chisaios/bin:$PATH
