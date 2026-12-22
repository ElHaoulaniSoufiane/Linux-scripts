#!/bin/bash

## Functions
percentage(){
	echo "$((($2 * 100) / $1))"
}

ft_used(){
	echo "$(($1 - $2))"
}

ft_read_free(){
	{
		read -r _
		read -r _
		read line3
	} < /proc/meminfo
	save= awk '{print $2}' <<< $line3
	echo $save
}

## Calculte the total
read -r line < /proc/meminfo
total=$(awk '{print $2}' <<< $line)

## Calculte the free and percentage
free=$(ft_read_free)
percentage_free=$(percentage total free)

## Calculte the Used and percentage
used=$(ft_used total free)
percentage_used=$(percentage total used)

## Output
echo "Memory total: $((total / 1024)) MB"
echo "Memory Used: $((used / 1024)) MB ($percentage_used %)"
echo "Memory Free: $((free / 1024)) MB ($percentage_free %)"
