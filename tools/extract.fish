#!/usr/bin/env fish

# extraxt any file to a directory

# if type -q apt
#     sudo apt update && sudo apt install unzip tar xz-utils bzip2 gzip 7zip unrar zstd
# else if type -q dnf
#     sudo dnf install unzip tar xz bzip2 gzip p7zip unrar zstd
# else if type -q pacman
#     sudo pacman -S unzip tar xz bzip2 gzip p7zip unrar zstd
# else
# echo "Failed"
#     exit
# end

if not type -q unzip
    read -P "unzip is not installed. Do you want to install it? (y/n) " unzip
    if test -z "$unzip"
        echo "No choice entered."
        exit
    end
    if test "$unzip" = "y"
        if type -q apt
            sudo apt update && sudo apt install unzip
        else if type -q dnf
            sudo dnf install unzip
        else if type -q pacman
            sudo pacman -S unzip
        else
            echo "Failed to install unzip. Please install it manually."
            exit
        end
    else
        echo "Please install unzip manually"
        exit
    end
end
if not type -q tar
    read -P "tar is not installed. Do you want to install it? (y/n) " tar
    if test -z "$tar"
        echo "No choice entered."
        exit
    end
    if test "$tar" = "y"
        if type -q apt
            sudo apt update && sudo apt install tar
        else if type -q dnf
            sudo dnf install tar
        else if type -q pacman
            sudo pacman -S tar
        else
            echo "Failed to install tar. Please install it manually."
            exit
        end
    else
        echo "Please install tar manually"
        exit
    end
end

if not type -q 7z
    read -P "7z is not installed. Do you want to install it? (y/n) " 7z
    if test -z "$7z"
        echo "No choice entered."
        exit
    end
    if test "$7z" = "y"
        if type -q apt
            sudo apt update && sudo apt install 7zip
        else if type -q dnf
            sudo dnf install 7zip
        else if type -q pacman
        sudo pacman -S 7zip
        else
            echo "Failed to install 7zip. Please install it manually."
            exit
        end
    else
        echo "Please install 7zip manually"
        exit
    end
end

if not type -q unrar
    read -P "unrar is not installed. Do you want to install it? (y/n) " unrar
    if test -z "$unrar"
        echo "No choice entered."
        exit
    end
    if test "$unrar" = "y"
        if type -q apt
            sudo apt update && sudo apt install unrar
        else if type -q dnf
            sudo dnf install unrar
        else if type -q pacman
            sudo pacman -S unrar
        else
            echo "Failed to install unrar. Please install it manually."
            exit
        end
    else
        echo "Please install unrar manually"
        exit
    end
end

if not type -q xz
    read -P "xz is not installed. Do you want to install it? (y/n) " xz
    if test -z "$xz"
        echo "No choice entered."
        echo ""
        exit
    end
    if test "$xz" = "y"
        if type -q apt
            sudo apt update && sudo apt install xz-utils
        else if type -q dnf
            sudo dnf install xz
        else if type -q pacman
            sudo pacman -S xz
        else
            echo "Failed to install xz. Please install it manually."
            exit
        end
    else
        echo "Please install xz manually"
        exit
    end
end
if not type -q gunzip
    read -P "gunzip is not installed. Do you want to install it? (y/n) " gunzip
    if test -z "$gunzip"
        echo "No choice entered."
        exit
    end
    if test "$gunzip" = "y"
        if type -q apt
            sudo apt update && sudo apt install gzip
        else if type -q dnf
            sudo dnf install gzip
        else if type -q pacman
            sudo pacman -S gzip
        else
            echo "Failed to install gzip. Please install it manually."
            exit
        end
    else
        echo "Please install gzip manually"
        exit
    end
end
if not type -q bunzip2
    read -P "bunzip2 is not installed. Do you want to install it? (y/n) " bunzip2
    if test -z "$bunzip2"
        echo "No choice entered."
        exit
    end
    if test "$bunzip2" = "y"
        if type -q apt
            sudo apt update && sudo apt install bzip2
        else if type -q dnf
            sudo dnf install bzip2
        else if type -q pacman
            sudo pacman -S bzip2
        else
            echo "Failed to install bzip2. Please install it manually."
            exit
        end
    else
        echo "Please install bzip2 manually"
        exit
    end
end
if not type -q zstd
    read -P "zstd is not installed. Do you want to install it? (y/n) " zstd
    if test -z "$zstd"
        echo "No choice entered."
        exit
    end
    if test "$zstd" = "y"
        if type -q apt
            sudo apt update && sudo apt install zstd
        else if type -q dnf
            sudo dnf install zstd
        else if type -q pacman
            sudo pacman -S zstd
        else
            echo "Failed to install zstd. Please install it manually."
            exit
        end
    else
        echo "Please install zstd manually"
        exit
    end
end

read -P "Enter the path to the file you want to extract: " file
if test -z "$file"
    echo "No file path entered."
    exit
end
if not test -f "$file"
    echo "File does not exist."
    exit
end

read -P "Enter the destination directory (do not use '~' just use /home/USER/ instead) (leave empty for home directory): " dest
set dest (string replace -r '^~(?=/|$)' -- "$HOME" "$dest")
if test -z "$dest"
    set dest "$HOME/"(basename -- "$file")
    test -e "$dest"; and not test -d "$dest"; and set dest "$dest"_extracted
    mkdir -p -- "$dest"
else if not test -d "$dest"
    read -P "Destination directory does not exist. Do you want to create it? (y/n) " creat
    if test "$creat" = "y"
        mkdir -p -- "$dest"
    else
        exit
    end
end

if string match -q '*.zip' -- "$file"
    unzip "$file" -d "$dest"
else if string match -q '*.tar' -- "$file"
    tar -xf "$file" -C "$dest"
else if string match -q -r '\.(tar\.gz|tgz)$' -- "$file"
    tar -xzf "$file" -C "$dest"
else if string match -q -r '\.(tar\.bz2|tbz2|tbz)$' -- "$file"
    tar -xjf "$file" -C "$dest"
else if string match -q -r '\.(tar\.xz|txz)$' -- "$file"
    tar -xJf "$file" -C "$dest"
else if string match -q -r '\.(tar\.zst|tzst)$' -- "$file"
    tar --zstd -xf "$file" -C "$dest"
else if string match -q '*.7z' -- "$file"
    7z x "$file" -o"$dest"
else if string match -q '*.rar' -- "$file"
    unrar x "$file" "$dest/"
else if string match -q '*.gz' -- "$file"
    gunzip -c "$file" > "$dest/"(basename --suffix=.gz -- "$file")
else if string match -q '*.bz2' -- "$file"
    bunzip2 -c "$file" > "$dest/"(basename --suffix=.bz2 -- "$file")
else if string match -q '*.xz' -- "$file"
    xz -dc "$file" > "$dest/"(basename --suffix=.xz -- "$file")
else if string match -q '*.zst' -- "$file"
    zstd -d "$file" -o "$dest/"(basename --suffix=.zst -- "$file")
else
    echo "Unsupported file format."
end