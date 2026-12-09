echo "Binary Converter Tool"
echo "-----------"
echo ""
read -P "Binary --> Decimal or Decimal --> Binary? (or Binary --> Hexadecimal or Hexadecimal --> Binary) (bd/db/bh/hb): " choice
if test -z "$choice"
echo "No choice entered"
sleep 3
exit
end

if test "$choice" != "bd" -a "$choice" != "db" -a "$choice" != "bh" -a "$choice" != "hb"
echo "Invalid choice"
sleep 3
exit
end

if test "$choice" = "bd"
    read -P "Enter binary number: " binary
    if test -z "$binary"
    echo "No number entered"
    sleep 3
    exit
    end
    if not string match -r '^[01]+$' "$binary"
    echo "Invalid binary number"
    sleep 3
    exit
    end
    set decimal 0
    for a in (string split '' $binary)
    set decimal (math "$decimal * 2 + $a")
    end
    echo "Decimal: $decimal"
    exit
end
if test "$choice" = "db"
    read -P "Enter decimal number: " decimal
    if test -z "$decimal"
    echo "No number entered"
    sleep 3
    exit
    end
    if not string match -r '^[0-9]+$' "$decimal"
    echo "Invalid decimal number"
    sleep 3
    exit
    end
    set binary ''
    set a $decimal
    while test $a -gt 0
        set binary (math "$a % 2")$binary
        set a (math "floor($a / 2)")
    end
    test -z "$binary"; and set binary 0
    echo "Binary: $binary"
    exit
end
if test "$choice" = "bh"
    read -P "Enter binary number: " binary
    if test -z "$binary"
    echo "No number entered"
    sleep 3
    exit
    end
    if not string match -r '^[01]+$' "$binary"
    echo "Invalid binary number"
    sleep 3
    exit
    end
    set decimal 0
    for a in (string split '' $binary)
    set decimal (math "$decimal * 2 + $a")
    end
    set hex (printf "%X" $decimal)
    echo "Hexadecimal: $hex"
    exit
end
if test "$choice" = "hb"
    read -P "Enter hexadecimal number: " hex
    if test -z "$hex"
    echo "No number entered"
    sleep 3
    exit
    end
    if not string match -r '^[0-9A-Fa-f]+$' "$hex"
    echo "Invalid hexadecimal number"
    sleep 3
    exit
    end
    set a (printf "%d" 0x$hex)
    set binary ''
    while test $a -gt 0
        set binary (math "$a % 2")$binary
        set a (math "floor($a / 2)")
    end
    test -z "$binary"; and set binary 0
    echo "Binary: $binary"
    exit
end