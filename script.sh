#!/system/bin/sh

TMPDIR="/data/local/tmp"
TERMUX_DIR="/sdcard/Android/data/com.termux"

if [ ! -f ${TMPDIR}/statd ]; then
  if [ ! -f $TERMUX_DIR/statd ]; then
    echo "No cpu stat daemon found"
    exit 1
  fi
  rm ${TMPDIR}/statd
  cp ${TERMUX_DIR}/statd ${TMPDIR}/statd
  chmod +x ${TMPDIR}/statd
fi

${TMPDIR}/statd &
echo "stat daemon started"
trap 'pkill statd; echo "exited"; exit' INT
wait
