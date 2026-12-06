#!/bin/bash

echo "========================================"
echo "       SYSTEM INFORMATION REPORT"
echo "========================================"

echo "Name: Tanishka Bisht"
echo "Roll Number: 2601722011"
echo "Date: $(date)"

echo ""
echo "CPU INFORMATION:"
echo "CPU Model: $(lscpu | awk -F: '/Model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')"
echo "Logical CPUs: $(nproc)"
echo "Physical Cores: $(lscpu | awk -F: '/Core(s) per socket/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')"

echo ""
echo "MEMORY INFORMATION:"
free -h

echo ""
echo "TOP 3 PROCESSES BY CPU USAGE:"
ps -eo pid,comm,%cpu --sort=-%cpu | head -n 4

echo ""
echo "Report generated successfully."
echo "========================================"
