#!/usr/bin/env bash
#
# This is less of a "build" than a "pull" script. The official Vault image is better optimized for size than whatever I
# have time to do, so let's just use that.
_build_here="$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")"
source "${_build_here}"/vars.sh

podman pull "${IMAGE_NAME}"
unset _build_here
