echo "Time Tool"
echo "----"
echo "1. Time unit converter (e.g., sec -> min, h -> ms)"
echo "2. Time calculator (e.g., 2h 30m 50s + 1h 58m 20s)"
echo "q. Exit"
echo ""
read -P "Choose an option (1-2 or q): " option
if test -z "$option"
    echo "No option provided"
    sleep 3
    exit
end
if test "$option" = "q"
exit
end

switch $option
    case 1
        read -P "Enter time value (e.g., 2h) (you can use d, h, m, s, ms) " time
        if test -z "$time"
            echo "No time value provided"
            sleep 3
            exit
        end
        if not string match -rq '^[0-9]+(d|h|m|s|ms)$' -- "$time"
            echo "Invalid input format."
            sleep 3
            exit
        end
        read -P "Enter a unit to convert (e.g., d, h, m, s, ms) " unit
        if test -z "$unit"
            echo "No unit provided"
            sleep 3
            exit
        end
        if not string match -rq '^(d|h|m|s|ms)$' -- "$unit"
        echo "Invalid input"
        sleep 3
        exit
        end
        if test "$unit" = "d"
            if string match -rq '^[0-9]+d$' -- "$time"
                echo "$time is already in days"
                sleep 3
                exit
            end
            if string match -rq '^[0-9]+h$' -- "$time"
                set time2 (string replace -r 'h$' '' "$time")
                set result (math "$time2 / 24")
                echo "$time is equal to $result days"
                exit
            end
            if string match -rq '^[0-9]+m$' -- "$time"
                set time2 (string replace -r 'm$' '' "$time")
                set result (math "$time2 / 1440")
                echo "$time is equal to $result days"
                exit
            end
            if string match -rq '^[0-9]+s$' -- "$time"
                set time2 (string replace -r 's$' '' "$time")
                set result (math "$time2 / 86400")
                echo "$time is equal to $result days"
                exit
            end
            if string match -rq '^[0-9]+ms$' -- "$time"
                set time2 (string replace -r 'ms$' '' "$time")
                set result (math "$time2 / 86400000")
                echo "$time is equal to $result days"
                exit
            end
        end
        switch $unit
            case h
                if string match -rq '^[0-9]+h$' -- "$time"
                echo "$time is already in hours"
                    sleep 3
                    exit
                end
                if string match -rq '^[0-9]+d$' -- "$time"
                    set time22 (string replace -r 'd$' '' "$time")
                    set result (math "$time22 * 24")
                    echo "$time is equal to $result hours"
                    exit
                end
                if string match -rq '^[0-9]+m$' -- "$time"
                    set time2 (string replace -r 'm$' '' "$time")
                    set result (math "$time2 / 60")
                    echo "$time is equal to $result hours"
                    exit
                end
                if string match -rq '^[0-9]+s$' -- "$time"
                    set time2 (string replace -r 's$' '' "$time")
                    set results (math "$time2 / 3600")
                    echo "$time is equal to $results hours"
                    exit
                    end
                if string match -rq '^[0-9]+ms$' -- "$time"
                    set time2 (string replace -r 'ms$' '' "$time")
                    set result (math "$time2 / 3600000")
                    echo "$time is equal to $result hours"
                    exit
                end
            case m
                if string match -rq '^[0-9]+m$' -- "$time"
                    echo "$time is already in minutes"
                    sleep 3
                    exit
                end
                if string match -rq '^[0-9]+d$' -- "$time"
                    set time2 (string replace -r 'd$' '' "$time")
                    set result (math "$time2 * 1440")
                    echo "$time is equal to $result minutes"
                    exit
                    end
                if string match -rq '^[0-9]+h$' -- "$time"
                    set timee (string replace -r 'h$' '' "$time")
                    set result (math "$timee * 60")
                    echo "$time is equal to $result minutes"
                    exit
                end
                if string match -rq '^[0-9]+s$' -- "$time"
                    set time2 (string replace -r 's$' '' "$time")
                    set result (math "$time2 / 60")
                    echo "$time is equal to $result minutes"
                    exit
                end
                if string match -rq '^[0-9]+ms$' -- "$time"
                    set time2 (string replace -r 'ms$' '' "$time")
                    set result (math "$time2 / 60000")
                    echo "$time is equal to $result minutes"
                    exit
                end
            case s
                if string match -rq '^[0-9]+s$' -- "$time"
                    echo "$time is already in seconds"
                    sleep 3
                    exit
                end
                if string match -rq '^[0-9]+d$' -- "$time"
                    set time2 (string replace -r 'd$' '' "$time")
                    set result (math "$time2 * 86400")
                    echo "$time is equal to $result seconds"
                    sleep 3
                    exit
                end
                if string match -rq '^[0-9]+h$' -- "$time"
                    set time2 (string replace -r 'h$' '' "$time")
                    set result (math "$time2 * 3600")
                    echo "$time is equal to $result seconds"
                    exit
                end
                if string match -rq '^[0-9]+m$' -- "$time"
                    set time2 (string replace -r 'm$' '' "$time")
                    set result (math "$time2 * 60")
                    echo "$time is equal to $result seconds"
                    exit
                end
                if string match -rq '^[0-9]+ms$' -- "$time"
                    set time2 (string replace -r 'ms$' '' "$time")
                    set result (math "$time2 / 1000")
                    echo "$time is equal to $result seconds"
                    exit
                end
            case ms
                if string match -rq '^[0-9]+ms$' -- "$time"
                    echo "$time is already in milliseconds"
                    sleep 3
                    exit
                end
                if string match -rq '^[0-9]+d$' -- "$time"
                    set time2 (string replace -r 'd$' '' "$time")
                    set result (math "$time2 * 86400000")
                    echo "$time is equal to $result milliseconds"
                    exit
                end
                if string match -rq '^[0-9]+h$' -- "$time"
                    set time2 (string replace -r 'h$' '' "$time")
                    set result (math "$time2 * 3600000")
                    echo "$time is equal to $result milliseconds"
                    exit
                end
                if string match -rq '^[0-9]+m$' -- "$time"
                    set time2 (string replace -r 'm$' '' "$time")
                    set result (math "$time2 * 60000")
                    echo "$time is equal to $result milliseconds"
                    exit
                end
                if string match -rq '^[0-9]+s$' -- "$time"
                    set time2 (string replace -r 's$' '' "$time")
                    set r (math "$time2 * 1000")
                    echo "$time is equal to $r milliseconds"
                    exit
                end
        end
    case 2
        read -P "Enter time expression (e.g., 2h 30m 50s): " e1
        read -P "Enter operator (+, -): " op
        read -P "Enter another time expression (e.g., 1h 0m 0s): " e2
        if test -z "$e1"
            echo "Invalid input"
            exit
        end
        if test -z "$op"
            echo "Invalid operator"
            exit
        end
        if test -z "$e2"
            echo "Invalid input"
            exit
        end
        if test "$op" != "+" -a "$op" != "-"
            echo "Invalid operator"
            exit
        end
        if not string match -rq -- '^[0-9]+h [0-9]+m [0-9]+s$' -- "$e1"
            echo "Invalid input"
            exit
        end
        if not string match -rq -- '^[0-9]+h [0-9]+m [0-9]+s$' -- "$e2"
            echo "Invalid input"
            exit
        end

        set p1 (string split ' ' "$e1")
        set p2 (string split ' ' "$e2")

        set h1 (string replace 'h' '' "$p1[1]")
        set m1 (string replace 'm' '' "$p1[2]")
        set s1 (string replace 's' '' "$p1[3]")
        set h2 (string replace 'h' '' "$p2[1]")
        set m2 (string replace 'm' '' "$p2[2]")
        set s2 (string replace 's' '' "$p2[3]")

        set total11 (math "$h1 * 3600 + $m1 * 60 + $s1")
        set total1 (math "$h2 * 3600 + $m2 * 60 + $s2")
        if test "$op" = "+"
            set total (math "$total11 + $total1")
        else
            set total (math "$total11 - $total1")
        end

        set sign ""
        if test "$total" -lt 0
            set sign "-"
            set total (math "-$total")
        end

        set h (math -s0 "$total / 3600")
        set r (math "$total % 3600")
        set m (math -s0 "$r / 60")
        set s (math "$r % 60")

        echo "Result: $sign$h"h "$m"m "$s"s

end