function fzf_menu
    if not __fzf_require fzf_menu fzf
        return 1
    end

    # 各候補は「ラベル<TAB>関数名」の形式で持ち、存在する関数だけを表示する
    set -l tab (printf '\t')
    set -l entries \
        "select file (browse directories)$tab"fzf_select_file \
        "fd (fuzzy search files/dirs)$tab"fzf_fd_file \
        "git diff (select commits)$tab"fzf_git_diff \
        "change env (FZF_DEFAULT_*)$tab"fzf_change_env

    set -l labels
    set -l funcs
    for entry in $entries
        set -l parts (string split -m 1 -- $tab $entry)
        if functions -q "$parts[2]"
            set -a labels $parts[1]
            set -a funcs $parts[2]
        end
    end

    if test (count $labels) -eq 0
        echo "fzf_menu: no fzf tools available" >&2
        commandline --function repaint
        return 1
    end

    set -l tool (printf '%s\n' $labels | fzf --prompt="(fzf) tool > ")

    if test -z "$tool"
        commandline --function repaint
        return
    end

    set -l index (contains -i -- "$tool" $labels)
    if test -z "$index"
        commandline --function repaint
        return
    end

    if not functions -q "$funcs[$index]"
        commandline --function repaint
        return
    end

    $funcs[$index]
end
