#!/bin/bash


#df -h

#free -h

#systemctl status jenkins 

#---
#
#
#
#this will produce the result in the terminal ,
#
#
# but if you want the out put of a command to be passed as variable then, we can use $(....) in each instrution
#
#
disk=$(df -h)
memory=$(free -h)
#
#
echo "$disk"
echo "$memory"
