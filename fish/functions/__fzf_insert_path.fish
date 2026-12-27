# 選択したパスを絶対パスとして置換/挿入モードに従ってコマンドラインへ反映する
function __fzf_insert_path --argument-names path_like target_path trailing_slash
    # ディレクトリ選択時は末尾に / を残す（エスケープ前の生パスに付ける）
    if set -q trailing_slash
        and test "$trailing_slash" = 1
        and not string match -q -- '*/' "$target_path"
        set target_path "$target_path/"
    end

    set -l escaped_path (string escape -- "$target_path")

    if test "$path_like" = 1
        # トークン全体を置換（カーソル以降は破棄）
        commandline -t -- "$escaped_path"
    else
        commandline -i -- "$escaped_path"
    end
end
