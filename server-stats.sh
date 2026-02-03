#!/bin/bash

# Script to display server statistics

echo "================================================================================"
echo "Server Statistics"
echo "================================================================================"
echo

# OS Version
if [ -f /etc/os-release ]; then
echo "OS Version: $(cat /etc/os-release | grep PRETTY_NAME | cut -d'=' -f2)"
else
echo "OS Version: $(uname -a)"
fi
echo

## Uptime
echo "Uptime: $(uptime -p)"
echo

## Load Average
echo "Load Average: $(uptime | awk '{print $10}')"
echo

## CPU Usage
CPU_IDLE=$(top -bn1 | grep "Cpu(s)" | awk '{print $8}' | cut -d. -f1)
CPU_USED=$((100 - CPU_IDLE))
echo "CPU Usage: $CPU_USED%"
echo "CPU Idle: $CPU_IDLE%"
echo

## Memory Usage
MEM_INFO=$(free -m | awk 'NR==2{printf "Used: %sMB | Free: %sMB | %.2f%% used\n", $3, $4, $3*100/$2 }')
echo "Memory Usage: $MEM_INFO"
echo

## Disk Usage
DISK_INFO=$(df -h --total | awk 'END{
    printf "Used: %s | Free: %s | %.2f%% used\n", $3, $4, $5
}')
echo "Disk Usage: $DISK_INFO"
echo

## TOP 5 CPU PROCESSES
echo "Top 5 Processes by CPU:"
ps -eo pid,comm,%cpu --sort=-%cpu | head -n 6
echo

## TOP 5 MEMORY PROCESSES
echo "Top 5 Processes by Memory:"
ps -eo pid,comm,%mem --sort=-%mem | head -n 6
echo

## LOGGED IN USERS
echo "Logged-in Users:"
who | wc -l
echo

echo "=============================="
echo "        END OF REPORT"
echo "=============================="

