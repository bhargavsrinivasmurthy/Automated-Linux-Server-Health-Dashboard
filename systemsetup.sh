        #!/bin/bash
       2 + 
       3 + # systemsetup.sh - Continuous System Resource Monitor
       4 + 
       5 + # Function to display system stats
       6 + monitor_system() {
       7 +     while true; do
       8 +         clear
       9 +         echo "=========================================================="
      10 +         echo " SYSTEM RESOURCE setup - $(date)"
      11 +         echo "=========================================================="
      12 +         
      13 +         # CPU Usage (Calculated from /proc/stat or top)
      14 +         echo -e "\n[CPU USAGE]"
      15 +         # A portable way to get CPU usage percentage
      16 +         CPU_USAGE=$(top -bn1 | grep "Cpu(s)" | awk '{print $2 + $4}')
      17 +         echo "Usage: ${CPU_USAGE}%"
      18 + 
      19 +         # RAM Usage
      20 +         echo -e "\n[RAM USAGE]"
      21 +         free -h | awk 'NR==2{printf "Used: %s / Total: %s (%s)\n", $3, $2, $3/$2*100}' 2>/dev/null || \
      22 +         free -m | awk 'NR==2{printf "Used: %dMB / Total: %dMB (%.2f%%)\n", $3, $2, $3*100/$2}'
      23 + 
      24 +         # Disk Space
      25 +         echo -e "\n[DISK SPACE]"
      26 +         df -h / | awk 'NR==2{printf "Used: %s / Total: %s (Capacity: %s)\n", $3, $2, $5}'
      27 + 
      28 +         # Top 5 Active Processes by CPU
      29 +         echo -e "\n[TOP 5 PROCESSES BY CPU]"
      30 +         ps -eo pid,ppid,cmd,%cpu --sort=-%cpu | head -n 6
      31 + 
      32 +         echo "=========================================================="
      33 +         echo "Press [CTRL+C] to exit. Refreshing every 5 seconds..."
      34 +         sleep 5
      35 +     done
      36 + }
      37 + 
      38 + # Run the monitor
      39 + monitor_system