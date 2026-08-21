#!/bin/bash

echo "===== System Maintenance Started ====="
echo "Date: $(date)"

echo ""
echo "===== Disk Usage ====="
df -h

echo ""
echo "===== Memory Usage ====="
free -h

echo ""
echo "===== Cleaning old log files ====="

sudo find /var/log -type f -name "*.log" -mtime +7 -exec rm -f {} \;

echo ""
echo "===== Maintenance Completed ====="
