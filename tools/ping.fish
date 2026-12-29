if not type -q ping
    read -P "ping command not found. Do you want to install it? (y/n) " iping
    if test -z "$iping"
        echo "No option entered."
        exit
    end
    if test "$iping" = "y"
        if type -q apt
            sudo apt update && sudo apt install iputils-ping -y
        else if type -q dnf
            sudo dnf install iputils -y
        else if type -q pacman
            sudo pacman -S iputils -y
        else
            echo "Failed to install ping. Please install it manually. Install iputils package"
            exit
        end
    else
        echo "Please install ping manually. Install iputils package"
        exit
    end
end
read -P "Enter the website URL or IP address (if you want to test multiple, separate them with spaces): " url
if test -z "$url"
    echo "No URL or IP address entered."
    exit
end

while true
    for a in (string split ' ' -- $url)
        echo "Testing latency for $a..."
        ping -c 4 $a
        echo ""
    end
    read -P "Do you want to test again? (y/n) " again
    if test -z "$again"
        echo "No option entered."
        exit
    end
    if test "$again" != "y"
        exit
    end
end