#!/bin/bash

content=$(cat /proc/uptime)
content1=$(awk '{print $1}' <<< $content)
content1=${content1%.*}
echo "---- Uptime ----"
if [[ $content1 -lt 60 ]]; then
	echo "Uptime: Less then minutes"
elif [[ $content1 -lt 3600 ]]; then
	echo "Uptime: $((content1 / 60)) minutes"
elif [[ $content1 -lt 86400 ]]; then
	echo "Uptime: $((content1 / 3600)) Houres, $(((content1 % 3600) / 60)) minutes"
elif [[ $content1 -lt 2592000 ]]; then
	echo "Uptime: $((content1 / 86400)) Days, $(((content1 % 86400) / 3600)) Hours, $(((content1 % 3600) / 60)) minutes"
else
	echo "Uptime: $((content1 / 2592000)) Months, $(((content1 % 2592000) / 86400)) Days, $((((content1 % 2592000) % 86400) / 3600)) Hours, $((((content1 % 2592000) % 86400 % 3600) / 60)) minutes"
fi
echo "=============="
