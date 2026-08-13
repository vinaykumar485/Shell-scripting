#!/bin/bash

disk="$(df -h | awk 'NR==2 {print $5}' | tr -d %)"

echo "Disk Usage: $disk%"

if [ "$disk" -ge 80 ]
then
    echo "Disk usage is high"
else
	echo "Disk is OK"
fi
