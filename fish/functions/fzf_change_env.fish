function fzf_change_env
    if not __fzf_require fzf_change_env fzf fzf-tmux
        return 1
    end

    set -l target_command FZF_DEFAULT_COMMAND
    set -l target_opts FZF_DEFAULT_OPTS
    set -l targets $target_command $target_opts

    set -l selected_target (printf '%s\n' $targets |
        fzf-tmux -p -w 100% -h 80% \
            --ansi \
            --prompt="Select target > " \
            --preview="set -S {}")

    if test -z "$selected_target"
        commandline --function repaint
        return
    end

    set -l selected_command
    switch "$selected_target"
        case "$target_command"
            set -l command_list \
                '\'rg --files --glob "!.git"\'' \
                '\'rg -uu --files --glob "!.git"\''
            set selected_command (printf '%s\n' $command_list |
                fzf-tmux -p -w 100% -h 80% \
                    --ansi \
                    --prompt="Select value > ")
        case "$target_opts"
            set -l opts_list \
                '"--bind 'backward-eof:abort,ctrl-a:select-all,ctrl-d:deselect-all,ctrl-t:toggle-all' --reverse --height=75%"'
            set selected_command (printf '%s\n' $opts_list |
                fzf-tmux -p -w 100% -h 80% \
                    --ansi \
                    --prompt="Select value > ")
        case '*'
            commandline --function repaint
            return
    end

    if test -z "$selected_command"
        commandline --function repaint
        return
    end

    set -l result " set -Ux $selected_target $selected_command"
    commandline -i -- "$result"
    commandline --function repaint
end
