# fzf のプレビュー用に、ディレクトリなら一覧、ファイルなら内容を表示する
function __fzf_preview_path --argument-names path
    if test -d "$path"
        if type -q gls
            gls --color=always -AlhFX -- "$path"
        else
            command ls -AlhF -- "$path"
        end
    else if test -f "$path"
        if type -q bat
            bat --style=numbers --color=always --line-range :50 -- "$path"
        else
            command cat -- "$path"
        end
    end
end
