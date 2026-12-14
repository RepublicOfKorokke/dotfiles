function video2mp3 --description 'Convert video files to mp3 using ffmpeg'
    if test (count $argv) -eq 0
        echo "Usage: mp42mp3 <file.mp4> ..." >&2
        return 1
    end

    for file in $argv
        if not test -f"$file"
            echo "File not found: $file" >&2
            continue
        end

        set -l out (path change-extension mp3 -- "$file")
        if test "$file" = "$out"
            echo "Skipped (already mp3): $file" >&2
            continue
        end

        ffmpeg -i "$file" -vn -c:a libmp3lame -q:a 2 "$out"
    end
end
