#!/bin/sh



ls /tmp

if [ $? -eq 0 ]; then
	echo "last commad is successfull"
else
	echo "last commad is failed"
fi
