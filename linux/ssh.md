# SSH Command Reference

These are individual command examples. Replace host and user values before running them.

SSH is the client program; `sshd` is the server. `ssh_config` configures the client, `sshd_config` configures the server, and `ssh-agent` can hold private keys for use by the client.

## Create and load a key

```bash
ssh-keygen -t ed25519 -C "you@example.com"
eval "$(ssh-agent -s)"
ssh-add ~/.ssh/id_ed25519
cat ~/.ssh/id_ed25519.pub
```

Share the public key with the server. Keep the private key private.

## Connect and copy files

```bash
ssh username@host.example
scp ./file.txt username@host.example:/remote/path/file.txt
```

## X11 forwarding

On Debian or Ubuntu, install the SSH server with:

```bash
sudo apt install openssh-server
```

Forward X11 for a remote application with:

```bash
ssh -X username@host.example
```
