#!/bin/bash

echo "================================="
echo "       SERVER HEALTH CHECK"
echo "================================="

check_disk()
{
    echo "Checking disk"

    disk=$(df -h | awk 'NR==2 {print $5}' | tr -d '%')

    echo "Disk usage is $disk%"

    if [ "$disk" -ge 80 ]; then
        echo "Warning: Disk usage is high"
        return 1
    else
        echo "OK: Disk usage is normal"
        return 0
    fi
}

check_disk

echo "================================="
echo "       MEMORY CHECK"
echo "================================="

memory_check()
{
    echo "Checking memory"

    memory=$(free | awk 'NR==2 {printf "%.0f", $3/$2 * 100}')

    echo "Memory usage is $memory%"

    if [ "$memory" -ge 80 ]; then
        echo "Warning: Memory usage is high"
        return 1
    else
        echo "Memory is OK"
        return 0
    fi
}

memory_check

echo "================================="
echo "       CPU CHECK"
echo "================================="

check_cpu()
{
    echo "Checking CPU"

    idle=$(top -bn1 | grep "Cpu(s)" | awk -F',' '{for(i=1;i<=NF;i++) if($i ~ /id/) print $i}' | awk '{print $1}')

    cpu=$(awk "BEGIN {printf \"%.0f\", 100 - $idle}")

    echo "CPU usage is $cpu%"

    if [ "$cpu" -ge 80 ]; then
        echo "WARNING: CPU usage is high"
        return 1
    else
        echo "CPU is OK"
        return 0
    fi
}
check_cpu
