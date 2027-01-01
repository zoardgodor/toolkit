#!/usr/bin/env fish

if not type -q nmcli
    read -P "nmcli is not installed. Do you want to install it? (y/n) " nmcli
    if test -z "$nmcli"
        echo "No option entered."
        exit
    end
    if test "$nmcli" = "y"

        if type -q apt
            sudo apt update && sudo apt install network-manager
            set nmcli2 1
        else if type -q dnf
            sudo dnf install NetworkManager
            set nmcli2 1
        else if type -q pacman
            sudo pacman -S networkmanager
            set nmcli2 1
        else
            echo "Failed to install nmcli. Please install it manually."
            exit
        end
    else
        echo "Please install nmcli manually."
        exit
    end
end

if not type -q awk
    read -P "awk is not installed. Do you want to install it? (y/n) " awk
    if test -z "$awk"
        echo "No option entered."
        exit
    end
    if test "$awk" = "y"
        if type -q apt 
            sudo apt update && sudo apt install gawk
            set awk2 1
        else if type -q dnf
            sudo dnf install gawk
            set awk2 1
        else if type -q pacman
            sudo pacman -S gawk
            set awk2 1
        else
            echo "Failed to install awk. Please install it manually."
            exit
        end
    else
        echo "Please install awk manually."
        exit
    end
end

if not type -q ip
    read -P "ip is not installed. Do you want to install it? (y/n) " ip
    if test -z "$ip"
        echo "No option entered."
        exit
    end
    if test "$ip" = "y"
        if type -q apt
            sudo apt update && sudo apt install iproute2
            set ip2 1
        else if type -q dnf
            sudo dnf install iproute
            set ip2 1
        else if type -q pacman
            sudo pacman -S iproute2
            set ip2 1
        else
            echo "Failed to install ip. Please install it manually."
            exit
        end
    else
        echo "Please install ip manually."
        exit
    end
end

if not type -q iw
    read -P "iw is not installed. Do you want to install it? (y/n) " iw
    if test -z "$iw"
        echo "No option entered."
        exit
    end
    if test "$iw" = "y"
        if type -q apt
            sudo apt update && sudo apt install iw
            set iw2 1
        else if type -q dnf
            sudo dnf install iw
            set iw2 1
        else if type -q pacman
            sudo pacman -S iw
            set iw2 1
        else
            echo "Failed to install iw. Please install it manually."
            exit
        end
    else
        echo "Please install iw manually."
        exit
    end
end


if test "$nmcli2" = "1"
if not type -q nmcli
    echo "nmcli installation failed. Please install it manually."
    exit
end
end

if test "$awk2" = "1"
    if not type -q awk
        echo "awk installation failed. Please install it manually."
        exit
    end
end

if test "$ip2" = "1"
    if not type -q ip
        echo "ip installation failed. Please install it manually."
        exit
    end
end
if test "$iw2" = "1"
    if not type -q iw
        echo "iw installation failed. Please install it manually."
        exit
    end
end

set ssid (LC_ALL=C nmcli -t -f active,ssid dev wifi | string match -r '^yes:(.*)$' | head -n 1 | string replace 'yes:' '')
set interface (nmcli -t -f device,type,state dev status | string match -r '^[^:]+:wifi:connected$' | string split ':' | head -n 1)
set conn_status (nmcli -t -f STATE general)
set ipaddr (ip -4 -o addr show dev $interface | awk '{split($4,a,"/"); print a[1]}')
set gateway (ip route | awk '/default/ {print $3; exit}')
set mac (ip link show $interface | awk '/link\/ether/ {print $2}')

echo "Wifi informations:"
printf "%-18s %s\n" "SSID:" "$ssid"
printf "%-18s %s\n" "Interface:" "$interface"
printf "%-18s %s\n" "Status:" "$conn_status"
printf "%-18s %s\n" "IP Address:" "$ipaddr"
printf "%-18s %s\n" "Gateway:" "$gateway"
printf "%-18s %s\n" "MAC Address:" "$mac"