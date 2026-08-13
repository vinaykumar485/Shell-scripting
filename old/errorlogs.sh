


#task 1: this wil check the file exist ro not
#task 2: this will count the info-logs, eror-log,warn-logs
#task 3: print the error logs


#!/bin/bash


check_file()
{
    if [ -f "$1" ]; then
        echo "File exists"
    else
        echo "File not found"
    fi
}

count()
{
    info_count=$(grep -c "INFO" "$1")
    warn_count=$(grep -c "WARN" "$1")
    error_count=$(grep -c "ERROR" "$1")

    echo "INFO  : $info_count"
    echo "WARN  : $warn_count"
    echo "ERROR : $error_count"

    echo ""
    echo "ERROR MESSAGES:"
    grep "ERROR" "$1"
}

check_file "$1"
count "$1"





