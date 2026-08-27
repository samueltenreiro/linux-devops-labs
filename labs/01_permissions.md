# Lab 01 — Permissions

## Objective

Understand Linux file permissions (rwx) and ownership.

## Commands to practice

```bash
ls -l
ls -ld directory/
chmod 755 file
chmod u+x file
chmod g-w file
chmod o=r file
chown user:group file
chgrp group file
umask
```

## Exercises

1. Create a file and make it readable/writable only by you.
2. Create a directory that only you can enter.
3. Create a shared file that the group can read but not write.
4. Make a script executable.
5. Check the default umask and understand how it affects new files.

## Solution hints

```bash
touch secret.txt
chmod 600 secret.txt

mkdir private
chmod 700 private

touch shared.txt
chmod 640 shared.txt

chmod +x myscript.sh
```
