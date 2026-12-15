#!/bin/bash
cd /home/container

# Print Java version for diagnostics
java -version

# Get internal IP for server binding
export INTERNAL_IP=$(ip route get 1 | awk '{print $7; exit}')

# Parse Pelican/Pterodactyl startup variables ({{VAR}} -> $VAR)
PARSED_STARTUP=$(eval echo \"$(echo "$STARTUP" | sed -e 's/{{/${/g' -e 's/}}/}/g')\")

echo ":/home/container$ ${PARSED_STARTUP}"

# Run the server command
eval "${PARSED_STARTUP}"
