#!/system/bin/sh

TMPDIR="/data/local/tmp"
TERMUX_DIR="/sdcard/Android/data/com.termux"

if [ ! -f ${TMPDIR}/statd ]; then
  if [ ! -f $TERMUX_DIR/statd ]; then
    echo "No cpu stat daemon found, falling back to shell"
    USE_SHELL=1
  else
    rm ${TMPDIR}/statd
    cp ${TERMUX_DIR}/statd ${TMPDIR}/statd
    chmod +x ${TMPDIR}/statd
  fi
fi

if [ "${USE_SHELL}" = "1" ]; then
  while true; do
    cat /proc/stat > ${TMPDIR}/stat
    sleep 1
  done &
  DAEMON_PID=$!
  echo "shell fallback started"
  trap "kill ${DAEMON_PID}; echo 'exited'; exit" INT
else
  ${TMPDIR}/statd &
  echo "stat daemon started"
  trap 'pkill statd; echo "exited"; exit' INT
fi

wait
