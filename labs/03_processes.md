# Lab 03 — Processes

## Objective

Monitor and manage processes.

## Commands to practice

```bash
ps aux
ps -ef
top
htop
kill PID
kill -9 PID
pkill process_name
pgrep -a python
nice
renice
jobs
fg
bg
nohup command &
```

## Exercises

1. List all processes and find the ones using most CPU/memory.
2. Start a long-running process in background and bring it to foreground.
3. Kill a process by name and by PID.
4. Check for zombie processes.
5. Run a command with lower priority using `nice`.

## Using the helper script

```bash
chmod +x scripts/process_monitor.sh
./scripts/process_monitor.sh
```
