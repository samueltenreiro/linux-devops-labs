# Lab 02 — Users and Groups

## Objective

Manage users and groups on a Linux system.

## Commands to practice

```bash
sudo useradd -m -s /bin/bash username
sudo passwd username
sudo usermod -aG sudo username
sudo userdel -r username
sudo groupadd developers
sudo usermod -aG developers username
id username
groups username
getent passwd
getent group
```

## Exercises

1. Create a new user with home directory and bash shell.
2. Add the user to the `sudo` group.
3. Create a group `devops` and add the user to it.
4. List all users with UID >= 1000.
5. Delete the user and its home directory.

## Using the helper script

```bash
chmod +x scripts/user_management.sh
./scripts/user_management.sh create labuser
./scripts/user_management.sh info labuser
./scripts/user_management.sh list
./scripts/user_management.sh delete labuser
```
