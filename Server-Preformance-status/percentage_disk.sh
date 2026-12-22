#!/bin/bash

ft_read()
{
	save=$(df /)
	{
		read -r _
		read -r line2
	} <<< $save
	echo $line2
}
line2=$(ft_read)
KB=1048576
Disk_Total=$(awk '{print $2}' <<< $line2)
Disk_Used=$(awk '{print $3}' <<< $line2)
Disk_Free=$(awk '{print $4}' <<< $line2)
Disk_Size=$((Disk_Used + Disk_Free))
echo "Disk total: $((Disk_Total / KB)) GB"
echo "Disk Used: $((Disk_Used / KB)) GB $((Disk_Used * 100 / Disk_Size)) %"
echo "Disk Free: $((Disk_Free / KB)) GB $((Disk_Free * 100 / Disk_Size)) %"

