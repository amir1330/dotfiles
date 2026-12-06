# overwrite greeting
# potentially disabling fastfetch
function fish_greeting
    #date
    fastfetch
end

if test -f ~/.cache/dms/starship.toml
    set -gx STARSHIP_CONFIG ~/.cache/dms/starship.toml
else if test -f ~/.local/state/gruvbox/current/starship.toml
    set -gx STARSHIP_CONFIG ~/.local/state/gruvbox/current/starship.toml
end
starship init fish | source

alias ff fastfetch
alias nv nvim

abbr mkdir "mkdir -p"

set -Ua fish_user_paths ~/.yarn/bin
fish_add_path ~/.scripts
# Force browsers to use the portal file picker (Gruvbox-themed, square)
set -gx GTK_USE_PORTAL 1
set -gx GPG_TTY (tty)
set -gx PATH $HOME/fvm/default/bin $HOME/.pub-cache/bin $PATH
# Android Environment & Paths
set -gx ANDROID_HOME $HOME/Android/Sdk
fish_add_path $ANDROID_HOME/cmdline-tools/latest/bin
fish_add_path $ANDROID_HOME/platform-tools
fish_add_path $ANDROID_HOME/emulator
set -gx CHROME_EXECUTABLE /usr/bin/chromium
