if not type -q python3
    read -P "Python3 is required to run this script. Do you want to install it? (y/n) " py
    if test -z "$py"
        echo "No option entered."
        exit
    end
    if test "$py" = "y"
        if type -q apt
            sudo apt update && sudo apt install python3 -y
        else if type -q dnf
            sudo dnf install python3 -y
        else if type -q pacman
            sudo pacman -S python
        else
            echo "Failed to install Python3. Please install it manually."
            exit
        end
    else
        echo "Please install Python3 manually."
        exit
    end
end

read -P "Enter the file path to send (Or enter 'home' to serve the whole home directory): " file
if test -z "$file"
    echo "No file path entered."
    exit
end

if test "$file" = "home"
    cd $HOME
    python3 -m http.server 8000 &
    set pidasd $last_pid
    set lanip (ip addr | grep 'inet ' | grep -v '127.0.0.1' | awk '{print $2}' | cut -d/ -f1 | head -n 1)
    sleep 2
    clear
    echo "File server started at http://$lanip:8000"
    sleep 2

    read -P "Press Enter to stop the server and exit..."
    kill $pidasd
    exit
end

if not test -f "$file"
    echo "File does not exist."
    exit
end

set filename (basename "$file")

mkdir -p $HOME/filedrop-333-$filename

cp "$file" $HOME/filedrop-333-$filename/

cd $HOME/filedrop-333-$filename
python3 -m http.server 8000 &

set pidasd $last_pid

set lanip (ip addr | grep 'inet ' | grep -v '127.0.0.1' | awk '{print $2}' | cut -d/ -f1 | head -n 1)

sleep 2
clear
echo "File server started at http://$lanip:8000"

sleep 3

read -P "Press Enter to stop the server and exit..."

kill $pidasd

rm -rf $HOME/filedrop-333-$filename