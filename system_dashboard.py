        #!/bin/bash
       2 + 
       3 + # Updated systemsetup.sh to send data to the Python Backend
       4 + SERVER_URL="http://localhost:5000/update"
       5 + 
       6 + echo "Starting System Monitor & Data Transmitter..."
       7 + echo "Sending data to $SERVER_URL"
       8 + 
       9 + while true; do
      10 +     # 1. Gather Data (Compatible with Linux/WSL/GitBash)
      11 +     CPU=$(top -bn1 | grep "Cpu(s)" | awk '{print $2 + $4 "%"}')
      12 +     RAM=$(free -m | awk 'NR==2{printf "%sMB / %sMB (%.2f%%)", $3, $2, $3*100/$2 }')
      13 +     DISK=$(df -h / | awk 'NR==2{printf "%s / %s (%s)", $3, $2, $5}')
      14 +     PROCESSES=$(ps -eo pid,user,%cpu,comm --sort=-%cpu | head -n 6)
      15 + 
      16 +     # 2. Format as JSON (Safely handle multiline processes)
      17 +     # We use a temp file to build JSON to avoid shell escaping issues
      18 +     cat <<EOF > .stats.json
      19 + {
      20 +   "cpu": "$CPU",
      21 +   "ram": "$RAM",
      22 +   "disk": "$DISK",
      23 +   "processes": $(echo "$PROCESSES" | python3 -c "import json,sys; print(json.dumps(sys.stdin.read()))")
      24 + }
      25 + EOF
      26 + 
      27 +     # 3. Send to Backend
      28 +     curl -s -X POST -H "Content-Type: application/json" -d @.stats.json $SERVER_URL > /dev/null
      29 + 
      30 +     echo "[$(date +%H:%M:%S)] Data sent to dashboard."
      31 +     
      32 +     sleep 5
      33 + done