#!/system/bin/sh

TMPDIR="/data/local/tmp"

while true; do
    cat /proc/stat > ${TMPDIR}/stat
    read -t 1 < /dev/null
done
