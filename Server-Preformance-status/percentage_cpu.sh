#!/bin/bash

reading(){
	read -r line < /proc/stat
	awk '{sum = 0; for (i = 2; i<=NF; i++) sum += $i; print sum}' <<< $line
}

reading_busy(){
	read -r line < /proc/stat
	awk '{print ($5 + $6)}' <<< $line
}

substract(){
	echo "$(($1 - $2))"
}

## First Read
total=$(reading)
free_total=$(reading_busy)

## 100 ticket
sleep 1

## Second Read
total1=$(reading)
free_total1=$(reading_busy)

## Formule 
total_use=$(substract total1 total)
free_use=$(substract free_total1 free_total)
busy=$(substract total_use free_use)

## Resutl
echo "CPU Usage $(((100 * busy) / total_use))%"
