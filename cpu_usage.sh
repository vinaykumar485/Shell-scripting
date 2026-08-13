#!/bin/bash

cpu="$(top -bn1 | grep "Cpu(s)" | awk '{print $8}')"

cpu=${cpu%.*}

echo "CPU Usage: $cpu%"

if [ "$cpu" -ge 80 ]
then
    echo "CPU usage is high"
else
	echo "CPU is OK"
fi
