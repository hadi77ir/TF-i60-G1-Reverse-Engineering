#!/bin/bash

if [ -z "$IP" ]; then
	echo "Error: IP is unset or empty" >&2
	exit 1
fi

mkdir -p dumps
for i in $(seq 0 14) ; do echo ''
	echo "[*] Downloading mtd$i..." >&2
	curl --output ./dumps/mtd$i http://$IP:8080/dump.cgi?mtd$i
done
