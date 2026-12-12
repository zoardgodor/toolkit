# hash tool

if not type -q sha256sum
    echo "sha256sum not found. Please install coreutils."
    exit
end

if not type -q sha1sum
    echo "sha1sum not found. Please install coreutils."
    exit
end
if not type -q sha512sum
    echo "sha512sum not found. Please install coreutils."
    exit
end

echo "Hash Tool"
echo "----"
echo "1. SHA256"
echo "2. SHA256 compare"
echo "3. SHA1"
echo "4. SHA1 compare"
echo "5. SHA512"
echo "6. SHA512 compare"
echo "7. Compare 2 files by hash"
echo ""
read -P "Choose an option (1-7): " option
if test -z "$option"
    echo "No option provided"
    sleep 3
    exit
end
switch $option
    case 1
        read -P "Enter file path: " file
        if test -z "$file"
        echo "No file path provided"
        sleep 3
        exit
        end
        if not test -f "$file"
        echo "File '$file' not found"
        end
        echo "Hashing file..."
        sha256sum "$file"
    case 7
            read -P "Enter the path to the first file: " file1
            read -P "Enter the path to the second file: " file2
            if test -z "$file1"
            echo "No file path provided"
            sleep 3
            exit
            end
            if test -z "$file2"
            echo "No file path provided"
            sleep 3
            exit
            end
            if not test -f "$file1"
            echo "File '$file1' not found"
            sleep 3
            exit
            end
            if not test -f "$file2"
                echo "File '$file2' not found"
                sleep 3
                exit
            end
            echo "Hashing the first file..."
            set h1 (sha256sum "$file1")
            echo "First hash: $h1"
            echo ""
            echo "Hashing the second file..."
            set h2 (sha256sum "$file2")
            echo "Second hash: $h2"
            if test "$h1" = "$h2"
                echo "The files are identical"
                read -P "Press enter to exit..."
                exit
            else
                echo "The files are different"
                read -P "Press enter to exit..."
                exit
            end
        # else if test "$comp" = "2"
        case 2
            read -P "Enter the path to the file: " file
            if test -z "$file"
            echo "No file path entered"
            sleep 3
            exit
            end
            if not test -f "$file"
                echo "File '$file' not found"
                sleep 3
                exit
            end
            read -P "Enter the hash to compare: " hash
            if test -z "$hash"
                echo "No hash entered"
                sleep 3
                exit
            end
            echo "Hashing the file..."
            set hash123 (sha256sum "$file")
            echo "Hash: '$hash123'"
            if test "$hash" = "$hash123"
                echo "The 2 hashes are the same"
                echo ""
                read -P "Press enter to exit..."
                exit
            else
                echo "The 2 hashes are different"
                echo ""
                read -P "Press enter to exit..."
                exit
            end
        case 3
            
end