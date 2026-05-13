#!/bin/bash

LOGFILE="/home/poly/system_report.log"
echo "--- REPORT FROM $(date) ---" >> $LOGFILE

DISK=$(df -h | awk 'NR==2 {print $4}')
echo "Free disk space: $DISK" >> $LOGFILE

MEM=$(free -h | awk 'NR==2 {print $4}')
echo "Free memory: $MEM" >> $LOGFILE 

echo "-----------------------------" >> $LOGFILE
echo "Report updated!"
