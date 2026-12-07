#!/usr/bin/env fish

function clipboard
    if type -q wl-copy
        echo $passwd | wl-copy
    else if type -q xclip
        echo $passwd | xclip -selection clipboard
    else if type -q pbcopy
        echo $passwd | pbcopy
    else if type -q clip.exe
        echo $passwd | clip.exe
    else
        read -P "Could not find a clipboard utility. Do you want to see the password and copy it manually? (y/n): " yn
        if test "$yn" = "y"
        echo "Password: $passwd"
        else
        clear
        echo "Exiting..."ű
        sleep 1
        clear
        exit
    end
end
end

echo "password generator"
read -P "Press enter to continue..."
clear
read -P "Length of password: " length
if test -z "$length"
    echo "No length entered, using default length (20)"
    set length 20
end
if test "$length" -lt 1
    echo "Length must be greater than 0"
    sleep 3
    exit
end
read -P 'Include special characters? (like !@#$%^&*()_+-=) (y/n): ' specialc
if test "$specialc" = "y"
set spec 1
end
read -P "Include numbers? (y/n): " numbers
if test "$numbers" = "y"
set num 1
end
read -P "Include letters? (y/n): " letters
if test "$letters" = "y"
    set lett 1
    read -P "Include uppercase letters? (y/n): " uppercase
    if test "$uppercase" = "y"
    set upper 1
    end
end

if test -z "$spec" -a -z "$num" -a -z "$lett"
clear
echo "???"
sleep 1
clear
echo "You need to select at least one character type"
sleep 3
clear
echo "How would you like to generate a password with no characters?"
sleep 3
clear
end

if test "$spec" = 1 -a "$num" = 1 -a "$lett" = 1 -a "$upper" = 1
    set passwd (tr -dc 'A-Za-z0-9!@#$%^&*()_+-=' < /dev/urandom | head -c $length)
    clipboard
end

if test "$spec" = 1 -a "$num" = 1 -a "$lett" = 1 -a -z "$upper"
    set passwd (tr -dc 'a-z0-9!@#$%^&*()_+-=' < /dev/urandom | head -c $length)
clipboard
end

if test "$spec" = 1 -a "$num" = 1 -a -z "$lett" -a -z "$upper"
    set passwd (tr -dc '0-9!@#$%^&*()_+-=' < /dev/urandom | head -c $length)
    clipboard
end

if test "$spec" = 1 -a -z "$num" -a "$lett" = 1 -a "$upper" = 1
    set passwd (tr -dc 'A-Za-z!@#$%^&*()_+-=' < /dev/urandom | head -c $length)
    clipboard
end

if test "$spec" = 1 -a -z "$num" -a "$lett" = 1 -a -z "$upper"
set passwd (tr -dc 'a-z!@#$%^&*()_+-=' < /dev/urandom | head -c $length)
clipboard
end

if test "$spec" = 1 -a -z "$num" -a -z "$lett" -a -z "$upper"
set passwd (tr -dc '!@#$%^&*()_+-=' < /dev/urandom | head -c $length)
clipboard
end
if test -z "$spec" -a "$num" = 1 -a "$lett" = 1 -a "$upper" = 1
set passwd (tr -dc 'A-Za-z0-9' < /dev/urandom | head -c $length)
clipboard
end

if test -z "$spec" -a "$num" = 1 -a "$lett" = 1 -a -z "$upper"
    set passwd (tr -dc 'a-z0-9' < /dev/urandom | head -c $length)
clipboard
end

if test -z "$spec" -a "$num" = 1 -a -z "$lett" -a -z "$upper"
    set passwd (tr -dc '0-9' < /dev/urandom | head -c $length)
    clipboard
end

if test -z "$spec" -a -z "$num" -a "$lett" = 1 -a "$upper" = 1
    set passwd (tr -dc 'A-Za-z' < /dev/urandom | head -c $length)
    clipboard
end

if test -z "$spec" -a -z "$num" -a "$lett" = 1 -a -z "$upper"
set passwd (tr -dc 'a-z' < /dev/urandom | head -c $length)
clipboard
end



# tr -dc 'A-Za-z0-9' < /dev/urandom | head -c $length; echo
