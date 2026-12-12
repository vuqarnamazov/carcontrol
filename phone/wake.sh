#!/data/data/com.termux/files/usr/bin/sh
# TETIK: masin acilan kimi ise dusur. 90 saniye boyunca masini axtarir,
# adb cavab verende CarControl-u acir.
# Istifade:  sh ~/wake.sh [saniye]
# Termux scenarinde:  bash ~/wake.sh &

SEC=${1:-90}
LOG=$HOME/wake.log
PKG=az.namazov.carcontrol

echo "$(date) --- tetik basladi (${SEC}s)" >> "$LOG"

i=0
while [ "$i" -lt "$SEC" ]; do
  IP=$(sh "$HOME/find_car.sh" 2>/dev/null | tail -1)
  if [ -n "$IP" ]; then
    CAR=$IP:5555
    timeout 5 adb connect "$CAR" >/dev/null 2>&1
    if timeout 6 adb -s "$CAR" shell true >/dev/null 2>&1; then
      echo "$(date) masin hazir: $IP" >> "$LOG"
      sh "$HOME/cc.sh" "$IP" >> "$LOG" 2>&1
      echo "$(date) cc.sh bitdi ($IP)" >> "$LOG"
      exit 0
    fi
    echo "$(date) 5555 aciq, amma adb cavab vermir ($IP)" >> "$LOG"
  fi
  i=$((i + 2))
  sleep 2
done

echo "$(date) masin tapilmadi (${SEC}s)" >> "$LOG"
exit 1
