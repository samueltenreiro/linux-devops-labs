# Lab 04 — SSH

## Objective

Set up SSH keys and secure remote access.

## Commands to practice

```bash
ssh-keygen -t ed25519 -C "your@email"
ssh-copy-id user@host
ssh user@host
ssh -i ~/.ssh/key user@host
scp file user@host:/path/
rsync -avz ./dir user@host:/path/
```

## Exercises

1. Generate an ed25519 key pair.
2. Copy the public key to a remote server (or another VM).
3. Connect without password.
4. Create an SSH config entry for easier access.
5. Transfer a file with `scp` and a directory with `rsync`.

## Using the helper script

```bash
chmod +x scripts/ssh_setup.sh
./scripts/ssh_setup.sh
```

Then add the public key to the remote `~/.ssh/authorized_keys`.
