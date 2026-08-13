#!/bin/bash

service="jenkins"

status=$(systemctl is-active "$service")

if [ "$status" = "active" ]
then
    echo "$service service is running"
else
    echo "$service service is not running"
fi
