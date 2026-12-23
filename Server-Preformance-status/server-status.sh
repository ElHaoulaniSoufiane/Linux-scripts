#!/bin/bash

# ---------- Helpers ----------
# reading, reading_busy, substract, percentage,
# ft_used, ft_read_free, ft_read

## CPU Functions:

reading(){
	read -r line < /proc/stat
	awk '{sum = 0; for (i = 2; i<=NF; i++) sum += $i; print sum}' <<< $line
}

reading_idel(){
	read -r line < /proc/stat
	awk '{print ($5 + $6)}' <<< $line
}

substract(){
	echo "$(($1 - $2))"
}
## Memory Function:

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
	awk '{print $2}' <<< $line3
}
## Disk Function
ft_read()
{
	save=$(df /)
	{
		read -r _
		read -r line2
	} <<< $save
	echo $line2
}

## Top CPU AND Memory
ft_Top(){
	save=$(ps aux --sort=-$1)
	{
		read -r _ 
		read -r line1
		read -r line2
		read -r line3
		read -r line4
		read -r line5
	} <<< $save
	echo "$line1"
	echo "$line2"
	echo "$line3"
	echo "$line4"
	echo "$line5"
}

# ---------- Sections ----------
show_cpu() {
    # First Read, sleep 1, Second Read, Formule, echo
	total=$(reading)
	free_total=$(reading_idel)

	## 100 ticket
	sleep 1

	## Second Read
	total1=$(reading)
	free_total1=$(reading_idel)

	## Formule 
	total_use=$(substract total1 total)
	free_use=$(substract free_total1 free_total)
	busy=$(substract total_use free_use)
	## output
	echo "---- CPU Usage ----"
	echo "CPU Usage $(((100 * busy) / total_use))%"
	echo "==================="
}

show_memory() {
    read -r line < /proc/meminfo
	total=$(awk '{print $2}' <<< $line)

	## Calculte the free and percentage
	free=$(ft_read_free)
	percentage_free=$(percentage total free)

	## Calculte the Used and percentage
	used=$(ft_used total free)
	percentage_used=$(percentage total used)

	## Output
	echo ""
	echo "---- Memory Info ----"
	echo "Memory total: $((total / 1024)) MB"
	echo "Memory Used: $((used / 1024)) MB ($percentage_used %)"
	echo "Memory Free: $((free / 1024)) MB ($percentage_free %)"
	echo "====================="
}

show_disk() {
    line2=$(ft_read) 

	# converte to GB
	KB=1048576
	
	#Read from df /
	Disk_Total=$(awk '{print $2}' <<< $line2)
	Disk_Used=$(awk '{print $3}' <<< $line2)
	Disk_Free=$(awk '{print $4}' <<< $line2)
	#Size wihout the part of the ext4
	Disk_Size=$((Disk_Used + Disk_Free))

	## Output
	echo ""
	echo "---- Disk Info ----"
	echo "Disk total: $((Disk_Total / KB)) GB"
	echo "Disk Used: $((Disk_Used / KB)) GB $((Disk_Used * 100 / Disk_Size)) %"
	echo "Disk Free: $((Disk_Free / KB)) GB $((Disk_Free * 100 / Disk_Size)) %"
	echo "==================="
}

show_top_cpu() {
	## Read and store on the variables
	{ read -r line1; read -r line2; read -r line3; read -r line4; read -r line5;} <<< "$(ft_Top %cpu)"

	line1=$(awk '{print $11, "pid:" $2, "CPU%:" $3}' <<< $line1)
	line2=$(awk '{print $11, "pid:" $2, "CPU%:" $3}' <<< $line2)
	line3=$(awk '{print $11, "pid:" $2, "CPU%:" $3}' <<< $line3)
	line4=$(awk '{print $11, "pid:" $2, "CPU%:" $3}' <<< $line4)
	line5=$(awk '{print $11, "pid:" $2, "CPU%:" $3}' <<< $line5)

	# Output
	echo ""
	echo "--- Top 5 CPU Usage ---"
	echo "1 : $line1"
	echo "2 : $line2"
	echo "3 : $line3"
	echo "4 : $line4"
	echo "5 : $line5"
	echo "========================"
}

show_top_memory() {
	## Read and store on the variables
	{ read -r line1; read -r line2; read -r line3; read -r line4; read -r line5;} <<< "$(ft_Top %mem)"
	line1=$(awk '{print $11, "pid:" $2, "MEM%:" $4}' <<< $line1)
	line2=$(awk '{print $11, "pid:" $2, "MEM%:" $4}' <<< $line2)
	line3=$(awk '{print $11, "pid:" $2, "MEM%:" $4}' <<< $line3)
	line4=$(awk '{print $11, "pid:" $2, "MEM%:" $4}' <<< $line4)
	line5=$(awk '{print $11, "pid:" $2, "MEM%:" $4}' <<< $line5)

	## Output
	echo ""
	echo "--- Top 5 Memory Usage ---"
	echo "1 : $line1"
	echo "2 : $line2"
	echo "3 : $line3"
	echo "4 : $line4"
	echo "5 : $line5"
	echo "=========================="
}

# ---------- Main ----------
clear
show_cpu
show_memory
show_disk
show_top_cpu
show_top_memory
