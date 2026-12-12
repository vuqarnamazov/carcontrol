#!/data/data/com.termux/files/usr/bin/sh
# Termux acilan kimi masina emr verir: adb qosulur, icazələri verir, proqrami acir.
# ~/.bashrc-den arxa planda cagirilir. Jurnal: ~/acilis.log

H=$HOME
LOG=$H/acilis.log
LOCK=$H/.acilis_lock

# 60 saniye icinde isleyibse, tekrar islemir (cox shell acilanda lazim deyil)
NOW=$(date +%s)
LAST=$(cat "$H/.acilis_time" 2>/dev/null || echo 0)
[ $((NOW - LAST)) -lt 60 ] && exit 0
echo "$NOW" > "$H/.acilis_time"

# iki nusre birden islemesin
if [ -f "$LOCK" ] && kill -0 "$(cat "$LOCK")" 2>/dev/null; then exit 0; fi
echo $$ > "$LOCK"

echo "=== $(date) ===" >> "$LOG"

IP=$(cat "$H/car_ip" 2>/dev/null)
if [ -z "$IP" ] || ! timeout 3 sh -c "echo > /dev/tcp/$IP/5555" 2>/dev/null; then
  IP=$(timeout 25 sh "$H/find_car.sh" 2>/dev/null | tail -1)
fi

if [ -z "$IP" ]; then
  echo "masin tapilmadi" >> "$LOG"
  rm -f "$LOCK"
  exit 0
fi
echo "masin: $IP" >> "$LOG"

sh "$H/icaze.sh" "$IP" >> "$LOG" 2>&1
sh "$H/cc.sh" "$IP" >> "$LOG" 2>&1

rm -f "$LOCK"
