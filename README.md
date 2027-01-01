# toolkit
A toolkit fish script.

You need fish to run this script:

Debian:
```bash
sudo apt install fish
```

Fedora:
```bash
sudo dnf install fish
```

Arch:
```bash
sudo pacman -S fish
```

## Usage:

Make it executable:
```bash
chmod +x toolkit.fish
```

Execute:
```bash
fish toolkit.fish
```

This script launches several fish scripts from the tools folder, which is located next to the toolkit.fish file.

First, it lists the available tools. Simply type the name of the tool you want to use. (If you enter 'exit', the program will quit)

# Tools:

## BINARYC

Binary <---> Decimal
and
Binary <---> Hexadecimal
converter

First, select what do you want to convert. Options: (bd/db/bh/hb)

Then enter the number to convert in the correct format.

Then it will display the converted number.

## cconv

Currency converter:

First, enter an amount. Then, it will ask which currency you want to convert from. Next, you need to specify the currency you want to convert to. It will then perform the conversion using the Frankfurter API.

## passwdg

Password generator:

First, you need to specify the password length. Then, it will ask what characters should be included. After that, it generates the string using urandom. If a clipboard manager is installed, it copies the result to the clipboard. Otherwise, it simply displays it.

## tux

Just an image of Tux in the terminal...

## hashtool

You need to install coreutils:

Debian:
```bash
sudo apt install coreutils
```

Fedora:
```bash
sudo dnf install coreutils
```

Arch:
```bash
sudo pacman -S coreutils
```

First, a menu will appear. You will need to choose one option. (If you type "q" it will exit)

Options:

*SHA256:*

Here you need to provide a file path, and the script will output its SHA256 hash.

*SHA256 compare:*

Here you need to provide a file path, and a SHA256 hash to compare. The script will output is the two hashes are the same or not.

*SHA1:*

Here you need to provide a file path, and the script will output its SHA1 hash.

*SHA1 compare:*

Here you need to provide a file path, and a SHA1 hash to compare. The script will output is the two hashes are the same or not.

*SHA512:*

Here you need to provide a file path, and the script will output its SHA512 hash.

*SHA512 compare:*

Here you need to provide a file path, and a SHA512 hash to compare. The script will output is the two hashes are the same or not.

*Compare 2 files by hash:*

You will need to provide two files, and the script will check (with SHA256 hash) is the two files are the same.

## Timetool

With this tool you can perform time-related calculations, such as time conversions, or addition/subtraction of time.

*Time unit converter:*

First, you will need to enter a time value (you can use d, h, m, s, ms) (e.g., 2h, 2000ms, 5d, 20m)

After that you will need to enter a unit to convert (e.g., d, h, m, s, ms)

The script will output the conversion

*Time calculator:*

(e.g., 2h 30m 50s + 1h 58m 0s)

First, you must enter the first time expression (e.g., 2h 30m 50s). (Important: you must provide all three values. For example, if you only want to enter 20 minutes, you must format it as follows: 0h 20m 0s.)

After that you will need to enter the operator (+, -): " op

After that you will need another time expression.

After this, the script outputs the result.

## qrcode

You need to install qrencode to use this tool:

Debian:
```bash
sudo apt update && sudo apt install qrencode
```

Fedora:
```bash
sudo dnf install qrencode
```

Arch linux:
```bash
sudo pacman -S qrencode
```

*Text*

Generates a QR code from the entered text

*URL*

Generates a QR code from the entered URL

*Contact*

Gerenates a QR code from the entered contact informations (name, phone number, email)

*Phone*

Generates a QR code from the entered phone number.

*Email*

Generates a QR code from the entered email.

## porttool

You need to install lsof to use this tool:

Debian:
```bash
sudo apt update && sudo apt install lsof
```

Fedora:
```bash
sudo dnf install lsof
```

Arch linux:
```bash
sudo pacman -S lsof
```

There are 3 options:

1. See which program is using a specific port

You will need to enter a port number, and the script will shows which program uses it

2. See all programs using ports

The script will shows which ports are used by which programes

3. Free up a port by killing the program using it

You will need to enter a port number, the program will show which program are using it, and if you want, the script will kill the program to free up the port.

## ping

You need to enter one or more URLs or IP addresses, separated by spaces.

The script will then ping all the URLs and IP addresses.

## filesend

You will need to enter a file path, and the script will start an HTTP server using Python, making the file accessible over the network. The script will display the HTTP address.

But first, if you enter home, instead of a file path, the script will serve the whole home directory.

## clip

Run the tool once, and it will be installed in the path. After installation, run it from the terminal like this: '(COMMAND) | clip'

This copies the provided command's output to the clipboard

E.g.: echo "Hello World!" | clip

If you want to delete it from the path, just run it from the toolkit and type 'del'

## extract

Start the tool and it will install all necessary packages. Then enter a compressed file, then the location where to extract it. (If you leave the latter blank, it will create a folder with the name of the file in the home directory and extract it there.)

After that, the tool checks, what is the file format, and extract it with the right command.

## wifi-info

Shows informations about the wi-fi connection.

## About
This script is written by Zoárd Gódor