function fish_prompt
    if test -n "$SSH_CONNECTION"
        printf '%s ' $hostname
    end

    set_color red
    printf "⊨"
    set_color normal
    printf " "
end
