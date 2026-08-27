#!/usr/bin/env bash
set -euo pipefail

SSH_DIR="$HOME/.ssh"
KEY_NAME="${1:-id_ed25519_devops}"

mkdir -p "$SSH_DIR"
chmod 700 "$SSH_DIR"

if [[ -f "$SSH_DIR/$KEY_NAME" ]]; then
  echo "Key already exists: $SSH_DIR/$KEY_NAME"
else
  ssh-keygen -t ed25519 -f "$SSH_DIR/$KEY_NAME" -N "" -C "devops-lab-$(hostname)"
  echo "Key pair created:"
  echo "  Private: $SSH_DIR/$KEY_NAME"
  echo "  Public:  $SSH_DIR/$KEY_NAME.pub"
fi

chmod 600 "$SSH_DIR/$KEY_NAME"
chmod 644 "$SSH_DIR/$KEY_NAME.pub"

if [[ ! -f "$SSH_DIR/config" ]]; then
  cat > "$SSH_DIR/config" << EOF
Host *
    IdentityFile ~/.ssh/$KEY_NAME
    IdentitiesOnly yes
    ServerAliveInterval 60
    ServerAliveCountMax 3
EOF
  chmod 600 "$SSH_DIR/config"
  echo "SSH config created"
fi

echo ""
echo "Public key (add this to remote authorized_keys):"
echo "----------------------------------------------"
cat "$SSH_DIR/$KEY_NAME.pub"
echo "----------------------------------------------"
