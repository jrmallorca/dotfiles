if status is-login; and status is-interactive
    if [ -z "$DISPLAY" ] && [ (tty) = /dev/tty1 ]
        exec start-hyprland
    end
end
