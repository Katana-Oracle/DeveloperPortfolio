#!/usr/bin/env bash
# Author: Krishnendu Manna
# Purpose: Display a system information report.

set -euo pipefail

STUDENT_NAME="Krishnendu Manna"
ROLL_NUMBER="2601660001"

cpu_model=$(lscpu | awk -F: '/Model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')
cpu_cores=$(nproc)
memory=$(free -h | awk 'NR == 2 {print "Total: " $2 ", Used: " $3}')
report_date=$(date)

echo "======================================"
echo "System Information Report"
echo "Name: $STUDENT_NAME"
echo "Roll Number: $ROLL_NUMBER"
echo "Date: $report_date"
echo "CPU Model: $cpu_model"
echo "CPU cores available to VM: $cpu_cores"
echo "Memory: $memory"
echo
echo "Top 5 processes by CPU usage:"
ps -eo pid,comm,%cpu --sort=-%cpu | head -n 6
echo
echo "Report generated successfully."
echo "======================================"
