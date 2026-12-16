abbr -a b " bat"
abbr -a bn " bat --paging=never"
abbr -a bd " bd"
abbr -a btm " btm --disable_click --process_memory_as_value --enable_cache_memory "
abbr -a c " cdh"
abbr -a cd " cd"
abbr -a cdd " cd ../"
abbr -a d " dejima"
abbr -a dl " dejima --sessions ./sessions/"
abbr -a fdu " du -hs (find . -maxdepth 1 -type d | fzf)"
abbr -a fcd " fcd"
abbr -a fdiff " fzf_git_diff"
abbr -a fkill " ps aux | fzf | awk '{print \$2}' | xargs kill -9"
abbr -a gpwd " git rev-parse --show-prefix"
abbr -a l " lazygit"
abbr -a leaf " leaf"
abbr -a ll " gls --color --group-directories-first -AlhFX"
abbr -a ls " gls --color"
abbr -a mermaid 'set -l file (fd -e md | fzf) && podman run --userns keep-id --user (id -u) --rm -v (pwd):/data:z ghcr.io/mermaid-js/mermaid-cli/mermaid-cli -s 8 -i "$file" -o (path change-extension png "$file")'
abbr -a marp " fd -e md | fzf | xargs -I {}  podman run --rm --init --mount type=bind,source=(pwd),target=/home/marp/app/ docker.io/marpteam/marp-cli {} --pdf"
abbr -a n " nvim"
abbr -a nn " nvim -c ':tabnew term://fish | stopinsert | tabmove 0 | tabnext'"
abbr -a rip " rip -i --graveyard $HOME/Desktop/.trash"
abbr -a tf " tail -f"
abbr -a z " z"
abbr -a zi " zi"

function __dl_abbr
    set -l subpath (pwd | string trim -l -c / | string escape)
    echo "dejima --sessions ~/.config/dejima/sessions/locals/$subpath"
end

abbr -a dl --function __dl_abbr
