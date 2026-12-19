#!/bin/bash

DOCKER_HOSTNAME=dockerhost
DOCKER_HOSTIP=$(ip route | sed -n 's/.*default via \([^ ]*\).*/\1/p' | head -n 1)

# Add entry for docker host to the /etc/hosts file
if [ -n "$DOCKER_HOSTIP" ]; then
    echo "Using docker host IP address ${DOCKER_HOSTIP}"
    if ! grep -qw "$DOCKER_HOSTNAME" /etc/hosts 2>/dev/null; then
        if ! printf '\n%s %s\n' "${DOCKER_HOSTIP}" "${DOCKER_HOSTNAME}" >> /etc/hosts; then
            echo "Failed to add docker host entry to /etc/hosts file" >&2
        fi
    fi
else
    echo "Unable to determine docker host IP address" >&2
fi

# Run cloud commander (exec so signals are delivered directly to the process)
exec cloudcmd
