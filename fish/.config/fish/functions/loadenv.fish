function loadenv --description 'Load KEY=value pairs from a .env file'
    set -l file .env
    set -q argv[1]; and set file $argv[1]

    if not test -f $file
        echo "loadenv: file not found: $file" >&2
        return 1
    end

    export (grep -vE '^\s*(#|$)' $file)
end
