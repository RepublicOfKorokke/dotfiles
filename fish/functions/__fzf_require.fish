# 呼び出し元が必要とするコマンドの存在を確認する
function __fzf_require --argument-names caller
    for cmd in $argv[2..-1]
        if not type -q $cmd
            echo "$caller: $cmd not found" >&2
            commandline --function repaint
            return 1
        end
    end
end
