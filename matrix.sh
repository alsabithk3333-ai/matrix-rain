#!/bin/bash
# Matrix letters
# Ctrl+C to stop
a="abcdefghijklmnopqrstuvwxyz0123456789"
t=8

read r c < <(stty size)

# Clear screen
clear
echo -ne "\033[?25l"

# Set drops
for ((i = 1; i <= c; i += 2)); do
    d[$i]=$((RANDOM % r * -1))
done

# stop
end() {
    echo -ne "\033[0m\033[?25h\033[2J"
    clear
    exit
}

trap end INT TERM

# Run
while true; do
    for ((i = 1; i <= c; i += 2)); do
        y=${d[$i]}
        x=${a:RANDOM%${#a}:1}

        # Head
        if ((y > 0 && y <= r)); then
            echo -ne "\033[${y};${i}H\033[1;37m$x"
        fi

        # Tail
        if ((y > 1 && y <= r)); then
            echo -ne "\033[$((y - 1));${i}H\033[0;32m$x"
        fi

        # Erase
        if ((y > t && y - t <= r)); then
            echo -ne "\033[$((y - t));${i}H "
        fi

        # Move down
        d[$i]=$((y + 1))

        # Restart
        if ((y - t > r)); then
            d[$i]=$((RANDOM % r * -1))
        fi
    done

    sleep 0.05
done
