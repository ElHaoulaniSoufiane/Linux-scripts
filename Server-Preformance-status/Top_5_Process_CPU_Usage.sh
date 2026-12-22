#!/bin/bash

save=$(ps aux --sort=-%cpu)
{
	read -r _ 
	read -r line1
	read -r line2
	read -r line3
	read -r line4
	read -r line5
} <<< $save

line1=$(awk '{print $11, "pid:" $2, "CPU%:" $3}' <<< $line1)
line2=$(awk '{print $11, "pid:" $2, "CPU%:" $3}' <<< $line2)
line3=$(awk '{print $11, "pid:" $2, "CPU%:" $3}' <<< $line3)
line4=$(awk '{print $11, "pid:" $2, "CPU%:" $3}' <<< $line4)
line5=$(awk '{print $11, "pid:" $2, "CPU%:" $3}' <<< $line5)

echo "--- Top Usage ---"
echo "1 : $line1"
echo "2 : $line2"
echo "3 : $line3"
echo "4 : $line4"
echo "5 : $line5"
