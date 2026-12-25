if not type -q lsof
    read -P "lsof not installed. Do you want to install it? (y/n) " lsof
    if test "$lsof" = "y"
        if type -q apt
            sudo apt update && sudo apt install lsof
        else if type -q dnf
            sudo dnf install lsof
        else if type -q pacman
            sudo pacman -S lsof
        else
            echo "Failed to install lsof. Please install lsof manually."
            exit
        end
    else
        echo "Please install lsof manually"
        exit
    end
end

echo "Port Tool"
echo ""
echo "1. See which program is using a specific port"
echo "2. See all programs using ports"
echo "3. Free up a port by killing the program using it"
echo "q. Exit"
echo ""
read -P "Choose an option (1-3 or q to exit): " option
if test -z "$option"
    echo "No option selected."
    exit
end

switch $option
    case 1
        read -P "Enter the port number: " port
        if test -z "$port"
            echo "No port number entered."
            exit
        end
        set asd (lsof -i :$port)
        if test -z "$asd"
            echo "No program is using port $port."
            exit
        end
        echo "Program(s) using port $port:"
        echo "$asd"
    case 2
        lsof -i
    case 3
        read -P "Enter the port number to free up: " port
        if test -z "$port"
            echo "No port number entered."
            exit
        end
        set pid (lsof -t -i :$port)
        if test -z "$pid"
            echo "No program is using port $port."
            exit
        end
        echo "Killing program with PID $pid using port $port."
        read -P "Press enter to continue, or type 'c' to cancel: " confirm
        if test "$confirm" != ""
            echo "Operation cancelled."
            exit
        end
        kill -9 $pid
        echo "Program with PID $pid has been killed."
    case q
        echo "Exiting."
        exit
    case '*'
        echo "Invalid option selected."
        exit
end
