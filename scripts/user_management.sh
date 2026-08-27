#!/usr/bin/env bash
set -euo pipefail

usage() {
  echo "Usage: $0 {create|delete|list|info} [username]"
  exit 1
}

if [[ $# -lt 1 ]]; then
  usage
fi

ACTION="$1"
USERNAME="${2:-}"

case "$ACTION" in
  create)
    if [[ -z "$USERNAME" ]]; then
      echo "Username required"
      exit 1
    fi
    if id "$USERNAME" &>/dev/null; then
      echo "User $USERNAME already exists"
      exit 1
    fi
    sudo useradd -m -s /bin/bash "$USERNAME"
    echo "User $USERNAME created"
    sudo passwd "$USERNAME"
    ;;
  delete)
    if [[ -z "$USERNAME" ]]; then
      echo "Username required"
      exit 1
    fi
    if ! id "$USERNAME" &>/dev/null; then
      echo "User $USERNAME does not exist"
      exit 1
    fi
    sudo userdel -r "$USERNAME"
    echo "User $USERNAME deleted"
    ;;
  list)
    echo "Users with UID >= 1000:"
    awk -F: '$3 >= 1000 && $3 < 65534 {print $1, $3, $6}' /etc/passwd
    ;;
  info)
    if [[ -z "$USERNAME" ]]; then
      echo "Username required"
      exit 1
    fi
    if ! id "$USERNAME" &>/dev/null; then
      echo "User $USERNAME does not exist"
      exit 1
    fi
    id "$USERNAME"
    echo "Home: $(getent passwd "$USERNAME" | cut -d: -f6)"
    echo "Shell: $(getent passwd "$USERNAME" | cut -d: -f7)"
    groups "$USERNAME"
    ;;
  *)
    usage
    ;;
esac
