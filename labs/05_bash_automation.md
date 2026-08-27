# Lab 05 — Bash Automation

## Objective

Write and schedule simple Bash automation scripts.

## Topics covered

- Variables and arguments
- Conditionals and loops
- Redirection and pipes
- Exit codes
- Cron jobs

## Exercises

1. Write a script that accepts a directory and lists all `.log` files older than 7 days.
2. Write a script that checks disk usage and prints a warning if > 80%.
3. Schedule a script with cron to run every day at 02:00.

## Example cron entry

```bash
crontab -e
```

Add:

```
0 2 * * * /home/user/linux-devops-labs/scripts/automation_cron_example.sh
```

## Useful patterns

```bash
#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 1 ]]; then
  echo "Usage: $0 <arg>"
  exit 1
fi

for f in /var/log/*.log; do
  echo "Processing $f"
done

df -h / | awk 'NR==2 {if ($5+0 > 80) print "WARNING"}'
```
