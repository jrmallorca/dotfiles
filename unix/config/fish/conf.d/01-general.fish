# Set vi key bindings
fish_vi_key_bindings

# Removes fish greeting
set fish_greeting

# Replace cd with z
if [ "$OSTYPE" = MacOS ]
    /opt/homebrew/bin/zoxide init fish | source
else
    /usr/bin/zoxide init fish | source
end

# Activate mise
if status is-interactive
    mise activate fish | source
else
    mise activate fish --shims | source
end

# Fuzzy search: Ctrl+R history, Ctrl+T files, Alt+C folders
if status is-interactive; and type -q fzf
    fzf --fish | source
end

# Zellij keeps running after a logout, so its new panes inherit the old Hyprland
# session and hyprctl/hyprpm can't connect. Switch to the one that's running now.
if status is-interactive; and set -q HYPRLAND_INSTANCE_SIGNATURE; and type -q hyprctl
    set -l instances (hyprctl instances 2>/dev/null | string replace -rf '^instance (.+):$' '$1')
    if set -q instances[1]; and not contains -- $HYPRLAND_INSTANCE_SIGNATURE $instances
        set -gx HYPRLAND_INSTANCE_SIGNATURE $instances[-1]
    end
end
