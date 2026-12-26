# Secure Shell

# "ssh" is the client, "sshd" is the server.
# "ssh_config" is the client configuration file.
# "sshd_config" The server daemon configuration file.
# "ssh-agent" An authentication agent that can store private keys.

ssh-keygen -t ed25519 -C "you@example.com" # Create an Ed25519 key pair; the comment labels the key.
eval "$(ssh-agent -s)" # Start ssh-agent in the current shell.
ssh-add ~/.ssh/id_ed25519 # Add the private key to the agent.
cat ~/.ssh/id_ed25519.pub # Display the public key to install on a server; never share the private key.
ssh username@host.example # Connect to a host; replace the example user and host.
scp ./file.txt username@host.example:/remote/path/file.txt # Copy a local file to a remote host over SSH.


# ssh for desktop

sudo apt install openssh-server # Install the OpenSSH server on Debian or Ubuntu.
ssh -X username@host.example # Forward X11 for an application on a remote host.
