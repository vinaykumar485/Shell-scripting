#!/bin/bash

check_file()
{
    if [ -f "$1" ]; then
        echo "File exists: $1"
    else
        echo "File not found: $1"
        return 1
    fi
}

count_logs()
{
    info_count=$(grep -c "INFO" "$1")
    warn_count=$(grep -c "WARN" "$1")
    error_count=$(grep -c "ERROR" "$1")

    echo ""
    echo "INFO  : $info_count"
    echo "WARN  : $warn_count"
    echo "ERROR : $error_count"
}

error_messages()
{
    echo ""
    echo "ERROR MESSAGES:"
    grep "ERROR" "$1"
}

top_errors()
{
    echo ""
    echo "TOP 3 FREQUENT ERROR MESSAGES:"

    grep "ERROR" "$1" | \
    sort | \
    uniq -c | \
    sort -nr | \
    head -3
}


# Main

check_file "$1"

if [ $? -ne 0 ]; then
    exit 1
fi

count_logs "$1"

error_messages "$1"

top_errors "$1"
