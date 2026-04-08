#!/bin/bash

# Set root password from environment variable
if [ -n "$SSH_PASSWORD" ]; then
    echo "root:$SSH_PASSWORD" | chpasswd
    echo "Root password configured"
else
    echo "WARNING: SSH_PASSWORD environment variable not set"
fi

# Generate host keys if they don't exist
if [ ! -f /etc/ssh/ssh_host_rsa_key ]; then
    ssh-keygen -A
fi

# Start SSH daemon
exec "$@"
