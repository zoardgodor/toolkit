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

## About
This script is written by Zoárd Gódor

If you have your own ideas for tools, feel free to submit a pull request. And your name can be added down here, if you’d like: