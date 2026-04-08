#!/bin/bash
/usr/bin/socat TCP-LISTEN:$SSH_PORT,fork TCP:$PROJECT_NAME-env:22 &
exec /usr/local/bin/containerboot "$@"

