#!/bin/sh
set -eu
# Some LazyCat installations pass an empty value or the literal <no value>.
# Do not unset the private-network flag: upstream defaults to enabled.
normalize() {
    case "$1" in
        true) echo true ;;
        *) echo false ;;
    esac
}
MOLEAPI_ALLOW_PRIVATE_NETWORK=$(normalize "${MOLEAPI_ALLOW_PRIVATE_NETWORK-}")
MOLEAPI_ALLOW_REGISTRATION=$(normalize "${MOLEAPI_ALLOW_REGISTRATION-}")
export MOLEAPI_ALLOW_PRIVATE_NETWORK MOLEAPI_ALLOW_REGISTRATION
exec /opt/moleapi/moleapi-server --database /data/moleapi.db "$@"
