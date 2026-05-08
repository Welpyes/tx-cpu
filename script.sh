#!/system/bin/sh

TMPDIR="/data/local/tmp"

while true; do
  cat /proc/stat > /data/local/tmp/stat
  read -t 1
done
