#!/bin/bash

memory="$(free | awk 'NR==2 {printf "%.0f", $3/$2 * 100}')"

echo "Memory Usage: $memory%"

if [ "$memory" -ge 80 ]
then
    echo "Memory usage is high"
else
	echo "Memory is OK"
fi
