#!/usr/bin/env -S fish
set dir (dirname (status -f))
set tools "$dir/tools"
if not test -d "$tools"
echo "Could not find tools directory"
exit
end

cd "$tools"

set toollist (find . -maxdepth 1 -name '*.fish')

while true
clear
echo "TOOLKIT"
echo "---"
echo "Available tools:"
for tool in $toollist
    set toolname (basename $tool .fish)
    echo "  $toolname"
end
echo ""
echo "-----"
echo ""
read -P "Enter tool name to run: (Or 'exit' to quit) " tooll
if test -z "$tooll"
clear
    echo "No tool name provided"
    sleep 3
    continue
end
if test "$tooll" = "exit"
set w (which which)
set c ($w clear)
$c
exit
end

if not test -f "$tooll.fish"
clear
echo "Tool '$tooll' not found"
sleep 3
continue
end

clear
if not test -x "$tooll.fish"
chmod +x "$tooll.fish"
end
clear
echo "Running tool '$tooll'..."
fish "$tooll.fish"
read -P "Press enter to return to the toolkit menu..."
end