function fzf_fd_file
    if not __fzf_require fzf_fd_file fd fzf grealpath
        return 1
    end

    # 隠しファイル・ignore 対象を含めるかを選ぶ（file / dir の別なく両方検索する）
    set -l respect_ignore_label 'respect ignore'
    set -l include_all_label 'include hidden/ignored'
    set -l mode (printf '%s\n' \
        "$respect_ignore_label" \
        "$include_all_label" |
        fzf --prompt="(fzf fd) mode > ")

    if test -z "$mode"
        commandline --function repaint
        return
    end

    set -l fd_flags
    if test "$mode" = "$include_all_label"
        set fd_flags --no-ignore --hidden
    end

    # 入力途中のパスがあれば、そのディレクトリを検索の起点にする
    set -l context (__fzf_path_context)
    set -l path_like $context[1]
    set -l prefix (string unescape -- $context[2])
    set -l base_dir (string unescape -- $context[3])

    # カレントディレクトリ配下なら相対パス、そうでなければ絶対パスで表示する
    set -l search_path $base_dir
    if test "$base_dir" = "$PWD"
        set search_path "."
    else
        set -l pwd_prefix (string replace -r '/$' '' -- "$PWD")/
        set -l prefix_len (string length -- $pwd_prefix)
        if test (string sub -l $prefix_len -- "$base_dir") = "$pwd_prefix"
            set search_path (string sub -s (math $prefix_len + 1) -- "$base_dir")
        end
    end

    set -l selected (fd $fd_flags . "$search_path" |
        fzf --prompt="Select > " --preview '__fzf_preview_path {}')

    if test -z "$selected"
        commandline --function repaint
        return
    end

    # ディレクトリを選んだ場合は末尾に / を付ける
    set -l trailing_slash 0
    if test -d "$selected"
        set trailing_slash 1
    end

    set -l target_path (path resolve -- "$selected")
    __fzf_insert_path "$prefix" "$base_dir" $path_like "$target_path" $trailing_slash
    commandline --function repaint
end
