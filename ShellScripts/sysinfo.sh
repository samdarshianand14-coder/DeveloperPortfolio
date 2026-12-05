#!/bin/bash
# Author: Samdarshi Anand

echo "=================================================="
echo "Name: Samdarshi Anand | Roll No: 2601060008 | Date: $(date)"
echo "=================================================="
echo ""
echo "--- CPU Information ---"
echo "CPU Model : $(lscpu | awk -F: '/Model name/ {gsub(/^[ \t]+/, "", $2); print $2}')"
echo "CPU Cores : $(nproc)"
echo ""
echo "--- Memory ---"
free -h | awk '/^Mem:/ {print "Total Memory: "$2"  Used Memory: "$3}'
echo ""
echo "--- Top 3 Processes by CPU Usage ---"
ps aux | sort -nrk 3,3 | head -3
echo ""
echo "=================================================="
echo "Report generated successfully."
echo "=================================================="
