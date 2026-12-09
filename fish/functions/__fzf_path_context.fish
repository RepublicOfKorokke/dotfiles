# 入力途中のトークンから探索開始位置と挿入方法を求める
# 出力（1行ずつ、string escape 済み）: path_like, prefix, base_dir
#
# path_like が 1 のときは、選択結果でトークン全体を置換する
# （カーソル以降の文字列は破棄される）
#
# 判定と解決はクォート・エスケープを解いた文字列で行う
# （'hoge/ "my dir/ my\ dir/ でもパスとして認識する）
# prefix は挿入に使うため生のまま出力する
function __fzf_path_context
    set -l current_token (commandline -t)
    set -l path_like 0
    set -l prefix ""
    set -l base_dir $PWD

    set -l inner (__unquote_token "$current_token")
    # クォート始まりか（クォート内では fish は ~ を展開しない）
    set -l quoted 0
    if string match -q -- "'*" "$current_token"
        or string match -q -- '"*' "$current_token"
        set quoted 1
    end

    if string match -q -- '*/*' "$inner"
        or string match -q -- '~*' "$inner"
        or string match -q -- '.*' "$inner"
        set path_like 1
    end

    if test $path_like = 1
        if test "$inner" = "~"; and test $quoted = 0
            # 単独の ~ はホームディレクトリとして扱う
            set prefix "~/"
            set base_dir $HOME
        else
            if string match -q -- '*/' "$inner"
                # ディレクトリまで入力済みなら、そのディレクトリから開始する
                set prefix "$current_token"
            else
                # ファイル名の入力途中なら、その親ディレクトリから開始する
                set prefix (string replace -r '[^/]*$' '' -- "$current_token")
            end

            # 解決用にクォート・エスケープを解き、クォート外なら ~ を展開する
            set -l expanded (__unquote_token "$prefix")
            if test $quoted = 0
                set expanded (string replace -r '^~(?=/|$)' $HOME -- "$expanded")
            end

            if test -n "$expanded"
                set base_dir (path resolve -- "$expanded")
            end
        end

        # 入力途中のディレクトリが存在しない場合は通常の探索に戻す
        if not test -d "$base_dir"
            set path_like 0
            set prefix ""
            set base_dir $PWD
        end
    end

    printf '%s\n' $path_like
    string escape -- "$prefix"
    string escape -- "$base_dir"
end
