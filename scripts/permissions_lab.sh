#!/usr/bin/env bash
set -euo pipefail

LAB_DIR="${1:-./lab_permissions}"

echo "Creating permissions lab in: $LAB_DIR"
mkdir -p "$LAB_DIR"
cd "$LAB_DIR"

echo "Hello World" > file1.txt
echo "Secret data" > file2.txt
echo "Script content" > script.sh
chmod +x script.sh

mkdir -p dir_public dir_private
echo "Public" > dir_public/readme.txt
echo "Private" > dir_private/secret.txt

chmod 644 file1.txt
chmod 600 file2.txt
chmod 755 script.sh
chmod 755 dir_public
chmod 700 dir_private

echo ""
echo "Lab created. Current permissions:"
echo ""
ls -la
echo ""
echo "Directory permissions:"
ls -ld dir_public dir_private

echo ""
echo "Exercises:"
echo "1. Who can read file1.txt? Who can write?"
echo "2. Who can read file2.txt?"
echo "3. Can others execute script.sh?"
echo "4. Can others enter dir_private?"
echo "5. Change file2.txt so the group can also read it (chmod g+r file2.txt)"
echo "6. Make dir_public accessible only by owner (chmod 700 dir_public)"
