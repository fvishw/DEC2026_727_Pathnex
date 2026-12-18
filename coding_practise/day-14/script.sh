#!/bin/bash


echo "load avg: $(awk '{print $1,$2,$3}' '/proc/loadavg')"

echo "free memory $(free -h | awk 'NR ==2 { print $4 }')"

echo "free disk $(df -h / | awk 'NR==2 {print $1}')"