# qr code tool

if not type -q qrencode
    read -P "qrencode is not installed. Please install it to use this tool. Do you want to install it now? (y/n): " install_choice
    if test "$install_choice" = "y"
        if type -q apt
            sudo apt update && sudo apt install qrencode
        else if type -q dnf
            sudo dnf install qrencode
        else if type -q pacman
            sudo pacman -S qrencode
        else
            echo "Error during installation. Please install qrencode manually."
            exit
        end
    else
        echo "Please install qrencode manually."
        exit
    end
end

echo "Qr code generator tool"
echo ""
echo "1. Text"
echo "2. URL"
echo "3. Contact"
echo "4. Phone"
echo "5. Email"
echo "q. Exit"
echo ""
read -P "Enter an option (1-5 or q to exit): " option
if test -z "$option"
    echo "No option entered."
    exit
end

switch $option
    case "1"
        read -P "Enter the text: " text
        if test -z "$text"
            echo "No text entered."
            exit
        end
        cd $HOME
        if test -f "qr_code.png"
            read -P "qr_code.png already exists. Do you want to overwrite it? (y/n): " overwrite
            if test "$overwrite" != "y"
                echo "Exiting."
                exit
            end
        end
        qrencode -o qr_code.png "$text"
        echo "QR code generated and saved as qr_code.png to the home directory."
    case "2"
        read -P "Enter the URL: " url
        if test -z "$url"
            echo "No URL entered."
            exit
        end
        cd $HOME
        if test -f "qr_code.png"
            read -P "qr_code.png already exists. Do you want to overwrite it? (y/n): " overwrite
            if test "$overwrite" != "y"
                echo "Exiting."
                exit
            end
        end
        qrencode -o qr_code.png "$url"
        echo "QR code generated and saved as qr_code.png to the home directory."
    case "4"
        read -P "Enter the phone number: " phone
        if test -z "$phone"
            echo "No phone number entered."
            exit
        end
        cd $HOME
        if test -f "qr_code.png"
            read -P "qr_code.png already exists. Do you want to overwrite it? (y/n): " overw
            if test "$overw" != "y"
                echo "Exiting."
                exit
            end
        end
        qrencode -o qr_code.png "tel:$phone"
        echo "QR code saved as qr_code.png to the home folder."
    case "5"
        read -P "Enter the email address: " email
        if test -z "$email"
            echo "No email address entered."
            exit
        end
        cd $HOME
        if test -f "qr_code.png"
            read -P "qr_code.png already exists. Do you want to overwrite it? (y/n): " overwrite
            if test "$overwrite" != "y"
                echo "Exiting."
                exit
            end
        end
        qrencode -o qr_code.png "mailto:$email"
        echo "QR code generated and saved as qr_code.png to the home folder."
    case "3"
        read -P "Enter the contact name: " name
        if test -z "$name"
            echo "No contact name entered."
            exit
        end
        read -P "Enter the contact phone number: " phone
        read -P "Enter the contact email address: " email
        cd $HOME
        if test -f "qr_code.png"
            read -P "qr_code.png already exists. Do you want to overwrite it? (y/n): " overwrite
            if test "$overwrite" != "y"
                echo "Exiting."
                exit
            end
        end
        qrencode -o qr_code.png "MECARD:N:$name;TEL:$phone;EMAIL:$email;;"
        echo "QR code generated and saved as qr_code.png to the home folder."
    case "q"
        echo "Exiting."
        exit
    case "*"
        echo "Invalid option."
        exit
end