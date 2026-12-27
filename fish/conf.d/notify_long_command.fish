function notify_long_command --on-event fish_postexec
    set -l duration (test -n "$CMD_DURATION"; and echo "$CMD_DURATION"; or echo 0)
    test $duration -lt 3000; and return
    test (count $argv) -eq 0; and return

    set -l cmd_name "$argv[1]"
    test -z "$cmd_name"; and return

    set -l cmd_base (string split --no-empty " " -- "$cmd_name")[1]
    set -l exclude_list nvim vim vi man less top htop btop btm tail ssh bat lazygit pi opencode dejima leaf
    if test -n "$cmd_base"; and contains -- "$cmd_base" $exclude_list
        return
    end

    set -l finish_time (date "+%H:%M:%S")
    set -l title "$finish_time ("$duration"ms)"

    printf "\a"
    if type -q osascript
        osascript \
            -e 'on run argv' \
            -e 'display notification (item 1 of argv) with title (item 2 of argv) sound name "Glass"' \
            -e 'end run' \
            -- "$cmd_name" "$title"
    else if type -q notify-send
        notify-send -u critical -- "$title" "$cmd_name"
    end
end
