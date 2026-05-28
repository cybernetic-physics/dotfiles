#!/bin/bash
DT=$(date '+%H:%M %Y-%m-%d')
BR=$(git -C "$PWD" rev-parse --abbrev-ref HEAD 2>/dev/null || echo '-')

LOAD=$(awk '{printf "%.2f", $1}' /proc/loadavg)
CPU_FREQ=$(awk '{printf "%.1fGHz", $1/1000000}' /sys/devices/system/cpu/cpu0/cpufreq/scaling_cur_freq)
CPU_TEMP=$(cat /sys/class/thermal/thermal_zone*/temp 2>/dev/null | sort -nr | head -1 | awk '{printf "%.0f°C", $1/1000}')

MEM=$(awk '/^MemAvailable:/ {printf "%.0fG", $2/1024/1024}' /proc/meminfo)

GPU=$(nvidia-smi --query-gpu=utilization.gpu,power.draw,temperature.gpu,clocks.gr --format=csv,noheader,nounits 2>/dev/null | head -1 | awk -F', *' '{printf "%s%% %.1fW %s°C @%sMHz", $1, $2, $3, $4}')

echo "$DT | $BR | load $LOAD | cpu $CPU_FREQ $CPU_TEMP | mem $MEM | gpu $GPU"
