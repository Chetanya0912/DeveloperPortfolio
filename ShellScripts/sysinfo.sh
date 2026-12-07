
#!/bin/bash

# Author: Chetanya Girotra
# Roll Number: 2601010185
# Purpose: Generate a system information report

echo "=========================================="
echo "       SYSTEM INFORMATION REPORT"
echo "=========================================="

echo "Name: Chetanya Girotra"
echo "Roll Number: 2601010185"
echo "Date: $(date)"
echo ""

echo "---------- CPU INFORMATION ----------"

cpu_model=$(lscpu | grep "Model name" | head -1 | cut -d ':' -f2 | xargs)
cpu_cores=$(nproc)

echo "CPU Model: $cpu_model"
echo "Number of Cores: $cpu_cores"
echo ""

echo "---------- MEMORY INFORMATION ----------"

free -h | awk '/^Mem:/ {
    print "Total Memory: " $2
    print "Used Memory: " $3
}'

echo ""

echo "---------- TOP 3 PROCESSES ----------"

ps -eo pid,comm,%cpu --sort=-%cpu | head -4

echo ""
echo "=========================================="
echo "Report generated successfully."
echo "=========================================="
