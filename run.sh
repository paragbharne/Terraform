# while true; do
#     # Inner variables reset each turn
#     m=() max=0 imax=10
#     # Loop reads exactly 8 mountain heights
#     for (( i=0; i<8; i++ )); do
#         read mountainH  # Reads one integer per line from stdin
#         if (( $mountainH > $max )); then
#             max=$mountainH    # Update tallest height
#             imax=$i           # Track its index (0-7)
#         fi
#     done
#     echo $imax  # Output index of tallest mountain
# done


#!/bin/bash

# Check if height argument is provided
if [ $# -eq 0 ]; then
    echo "Usage: $0 <number_of_mountains>"
    echo "Example: $0 8"
    exit 1
fi

n=$1  # Number of mountains from command line argument

while true; do
    # Inner variables reset each turn
    m=() max=0 imax=0  # ✅ Fixed: imax=0 (not 10)
    
    # Loop reads exactly N mountain heights (where N=$n)
    for (( i=0; i<$n; i++ )); do
        read mountainH  # Reads one integer per line from stdin
        if (( mountainH > max )); then
            max=$mountainH    # Update tallest height
            imax=$i           # Track its index (0 to N-1)
        fi
    done
    
    echo $imax  # ✅ Output index of tallest mountain (0 to N-1)
done

