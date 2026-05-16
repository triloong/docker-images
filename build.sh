#!/bin/bash

suite=$1

if [ -z "$suite" ]; then
	suite="trixie"
fi

exec podman run --rm --cap-add=cap_sys_admin --security-opt apparmor=unconfined -it -v $(pwd):/opt/work -w /opt/work debian:trixie bash -c '
bash -e -c '"'"'
rm /etc/apt/sources.list.d/*
echo "deb [signed-by=$PWD/debian-trixie-loong64.gpg] http://loong13.debian.net/debian-loong64 trixie main" > /etc/apt/sources.list.d/1.list
apt-get update
apt-get install --no-install-recommends -y debian-ports-archive-keyring debootstrap wget ca-certificates xz-utils gnupg dirmngr gpgv jq pigz debian-loong64-non-official-archive-keyring
PATH="$PWD/debuerreotype/scripts:$PATH" ./debuerreotype/examples/debian.sh image "$1" "$(date --iso-8901=seconds)"
'"'"' -- "$@"
exec bash
' -- "$suite"
