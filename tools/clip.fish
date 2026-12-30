#!/usr/bin/env fish

set asd (echo $XDG_SESSION_TYPE)
if test "$asd" = "wayland"
    if not type -q wl-copy
        read -P "wl-clipboard is not installed. Do you want to install it? (y/n) " install
        if test "$install" = "y"
            if type -q apt
                sudo apt update && sudo apt install wl-clipboard
            else if type -q pacman
                sudo pacman -S wl-clipboard
            else if type -q dnf
                sudo dnf install wl-clipboard
            else
                echo "Failed to install wl-clipboard. Please install it manually"
                exit
            end
        else
            echo "Please install wl-clipboard manually"
            exit
        end
    end
else if test "$asd" = "x11"
    if not type -q xclip
        read -P "xclip is not installed. Do you want to install it? (y/n) " install
        if test "$install" = "y"
            if type -q apt
                sudo apt update && sudo apt install xclip
            else if type -q pacman
                sudo pacman -S xclip
            else if type -q dnf
                sudo dnf install xclip
            else
                echo "Failed to install xclip. Please install it manually"
                exit
            end
        else
            echo "Please install xclip manually"
            exit
        end
    end
else
    echo "Unsupported session type: $XDG_SESSION_TYPE"
end


if not type -q clip
    echo "Do you want to install clip to the clipboard?"
    read -P "Install? (y/n) " install
    if test -z "$install"
        echo "No choice entered"
        exit
    end
    if test "$install" = "y"
        echo "Installing clip..."
        if not test -d $HOME/.local/bin
            mkdir -p $HOME/.local/bin
        end

        if not contains $HOME/.local/bin $PATH
            fish_add_path $HOME/.local/bin $PATH
        end

        cp (status filename) $HOME/.local/bin/clip
        if test -f $HOME/.local/bin/clip
        else
            echo "Failed to install clip"
            exit
        end
        chmod +x $HOME/.local/bin/clip

        echo "clip installed succesfully"
        echo "-----------------"
        echo "Run [COMMAND] | clip to copy the command output to the clipboard."
        echo ""
        echo ""
        echo "Example: echo "Hello, World!" | clip"
        echo ""
        exit

    end
end

if isatty stdin
    echo "Run [COMMAND] | clip to use this script."
    echo ""
    read -P "Enter 'del' to delete the script from the path (or press enter to exit): " del
    if test "$del" = "del"
        rm (status filename)
        echo "Script deleted".
        exit
    end
    exit
end

if test "$asd" = "wayland"
    wl-copy
    echo "Command output is copied to the clipboard"
else if test "$asd" = "x11"
    xclip -selection clipboard
    echo "Command output is copied to the clipboard"
end