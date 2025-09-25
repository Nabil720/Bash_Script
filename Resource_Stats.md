# Docker Resource Stats to JSON

This Bash script gathers CPU and memory usage stats for all Docker containers and converts the output into a clean JSON array using `jq`.

---

## Script

```bash
#!/bin/bash

docker stats --all --no-stream --format "{{.Container}},{{.Name}},{{.CPUPerc}},{{.MemUsage}}" | 
  awk -F, '{print "{\"Container\":\"" $1 "\",\"Name\":\"" $2 "\",\"CPUPerc\":\"" $3 "\",\"MemUsage\":\"" $4 "\"}"}' | 
  jq -s .

```




# Server Resource Collection Script


```bash
#!/bin/bash

REMOTE_HOSTS=("192.168.121.40" "192.168.121.3" "192.168.121.61")
REMOTE_USER="vagrant"
SSH_KEY="$HOME/.ssh/id_ed25519"
REPORT_DIR="$HOME/reports"
REPORT_FILE="$REPORT_DIR/report_sorted.json"
mkdir -p "$REPORT_DIR"

TMP_FILE=$(mktemp)

echo "===== Raw collected data ====="

for HOST in "${REMOTE_HOSTS[@]}"; do
  echo "Collecting data from $HOST..."

  ssh -i "$SSH_KEY" -o BatchMode=yes -o StrictHostKeyChecking=accept-new "$REMOTE_USER@$HOST" bash -s <<'EOF' | sed "s/\"host\": \"\"/\"host\": \"$HOST\"/" >> "$TMP_FILE"
cpu_idle=$(top -bn1 | grep "Cpu(s)" | awk -F'id,' -v prefix="$prefix" '{ split($1, vs, ","); print vs[length(vs)] }' | awk '{print $NF}')
cpu_usage=$(awk "BEGIN {print 100 - $cpu_idle}")

read used total <<< $(free | awk '/Mem:/ {print $3, $2}')
ram_percent=$(awk "BEGIN {printf \"%.2f\", ($used / $total) * 100}")

read d_used d_total d_percent_raw <<< $(df --total -B1 | awk '/^total/ {print $3, $2, $5}')
d_percent=${d_percent_raw%\%}

cat <<JSON
{
  "host": "",
  "cpu": { "usage_percent": $cpu_usage, "idle_percent": $cpu_idle },
  "ram": { "used": $used, "total": $total, "usage_percent": $ram_percent },
  "disk": { "used": $d_used, "total": $d_total, "usage_percent": $d_percent }
}
JSON
EOF

done

cat "$TMP_FILE"
echo "=============================="

# Sort by disk, then CPU, then RAM (descending)
jq -s 'sort_by([
  (.disk.usage_percent | tonumber),
  (.cpu.usage_percent | tonumber),
  (.ram.usage_percent | tonumber)
]) | reverse' "$TMP_FILE" > "$REPORT_FILE"

echo "Report saved to $REPORT_FILE"
rm "$TMP_FILE"
```