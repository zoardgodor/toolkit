echo "Currency Converter Tool"
echo "----"
read -P "Press enter to continue (or press CTRL+c to quit) " asd; or exit
# if test "$asd" = "exit"
#     exit
# end

if not type -q curl
    read -P "curl is not installed. Do you want to install it? (y/n) " curlyn
    if test "$curlyn" = "y"
        echo "Installing curl..."
        set distro (string split ' ' (cat /etc/os-release | grep '^ID=' | cut -d '=' -f 2))
        if test "$distro[1]" = "ubuntu" -o "$distro[1]" = "debian"
        sudo apt update && sudo apt install curl -y
        else if test "$distro[1]" = "fedora"
        sudo dnf install curl -y
        else if test "$distro[1]" = "arch"
        sudo pacman -S curl --noconfirm
        else
            echo "Unsupported distribution. Please install curl manually."
            sleep 4
            exit
        end
    else
        echo "Please install curl manually"
        sleep 3
        exit
    end
end
if not type -q jq
    read -P "jq is not installed. Do you want to install it? (y/n) " jqyn
    if test "$jqyn" = "y"
        echo "Installing jq..."
        set distro (string split ' ' (cat /etc/os-release | grep '^ID=' | cut -d '=' -f 2))
        if test "$distro[1]" = "ubuntu" -o "$distro[1]" = "debian"
            sudo apt update && sudo apt install jq -y
        else if test "$distro[1]" = "fedora"
            sudo dnf install jq -y
        else if test "$distro[1]" = "arch"
            sudo pacman -S jq --noconfirm
        else
            echo "Unsupported distribution. Please install jq manually."
            sleep 4
            exit
        end
    else
        echo "Please install jq manually"
        sleep 3
        exit
    end
end
echo ""
echo "---------"
read -P "Amount: " amount
if test -z "$amount"
    echo "No amount entered"
    sleep 3
    exit
end
set amount (string replace , . $amount)
if not string match -qr '^\d+(\.\d+)?$' "$amount"
    echo "Invalid amount"
    sleep 3
    exit
end
read -P "From (e.g. EUR): " from
if test -z "$from"
    echo "No currency entered"
    sleep 3
    exit
end
read -P "To (e.g. USD): " to
if test -z "$to"
    echo "No currency entered"
    sleep 3
    exit
end

set from (string upper $from)
set to (string upper $to)
set from (string escape --style=url -- $from)
set to (string escape --style=url -- $to)

set respon (curl -s https://api.frankfurter.dev/v2/rate/$from/$to)

if test -z "$respon"
    echo "No response from API (check your internet connection)"
    sleep 3
    exit
end
set err (echo $respon | jq -r '.message // empty' 2>/dev/null)
if test -n "$err"
    echo "Error: $err"
    sleep 3
    exit
end
set rate (echo $respon | jq -r .rate)
set result (math --scale=2 "$amount * $rate")
echo ""
echo "---------"
echo "$amount "(string upper $from)" = $result "(string upper $to)""
read -P "Press enter to exit"