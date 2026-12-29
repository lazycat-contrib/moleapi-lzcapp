#!/bin/bash
set -eu
export MOLEAPI_LICENSE_DIR=/tmp/test-licenses
export MOLEAPI_SETUP_TOKEN=$(cat /proc/sys/kernel/random/uuid)
check_start() {
    MOLEAPI_ALLOW_PRIVATE_NETWORK="$1" MOLEAPI_ALLOW_REGISTRATION="$2" /usr/local/bin/start-moleapi &
    pid=$!
    trap 'kill "$pid" 2>/dev/null || true' EXIT
    for i in {1..50}; do
        kill -0 "$pid"
        if (exec 3<>/dev/tcp/127.0.0.1/8787 || exit 1
            printf 'GET /api/auth/status HTTP/1.0\r\nHost: localhost\r\n\r\n' >&3
            grep -q "\"registration_enabled\":$3" <&3) 2>/dev/null; then
            grep -zqx "MOLEAPI_ALLOW_PRIVATE_NETWORK=$4" "/proc/$pid/environ"
            kill "$pid"
            wait "$pid"
            trap - EXIT
            return 0
        fi
        sleep 0.2
    done
    return 1
}
check_start '<no value>' '<no value>' false false
check_start '' '' false false
check_start false true true false
check_start true false false true
