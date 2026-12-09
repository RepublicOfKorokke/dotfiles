# fish のコマンドライン上のクォート・バックスラッシュエスケープを解いた文字列を返す
# 入力途中の 'hoge/ "my dir/ my\ dir/ のようなトークンを生のパスに変換する
function __unquote_token --argument-names text
    if string match -q -- "'*" "$text"
        # 閉じクォートがあれば対ごと剥がす（'...' 以降の文字はそのまま残す）
        # ※ string の -- は1回しかオプション終端として扱われないため、-- は1つにする
        if string match -q -- "'*'*" "$text"
            string replace -r -- "^'([^']*)'" '$1' "$text"
        else
            # 開いたままなら先頭のクォートだけ剥がす
            string replace -r -- "^'" '' "$text"
        end
    else if string match -q -- '"*' "$text"
        # 閉じクォートがあれば対ごと剥がす（"..." 以降の文字はそのまま残す）
        if string match -q -- '"*"*' "$text"
            string replace -r -- '^"([^"]*)"' '$1' "$text"
        else
            # 開いたままなら先頭のクォートだけ剥がす
            string replace -r -- '^"' '' "$text"
        end
    else
        # バックスラッシュエスケープを解く（my\ dir/ など）
        string unescape -- "$text"
    end
end
