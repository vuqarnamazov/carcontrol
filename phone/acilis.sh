#!/data/data/com.termux/files/usr/bin/sh
# Termux acilan kimi masina emr verir: adb qosulur, icazələri verir, proqrami acir.
# ~/.bashrc-den arxa planda cagirilir. Jurnal: ~/acilis.log

H=$HOME
LOG=$H/acilis.log
LOCK=$H/.acilis_lock

# 60 saniye icinde UĞURLA isleyibse, tekrar islemir (cox shell acilanda lazim deyil).
# Vaxt yalniz masina qosulandan sonra yazilir: masin yuxudadirsa novbeti cehd
# derhal edilir, 60 saniye bosuna gozlenilmir.
NOW=$(date +%s)
LAST=$(cat "$H/.acilis_time" 2>/dev/null || echo 0)
[ $((NOW - LAST)) -lt 60 ] && exit 0

# iki nusre birden islemesin
if [ -f "$LOCK" ] && kill -0 "$(cat "$LOCK")" 2>/dev/null; then exit 0; fi
echo $$ > "$LOCK"

echo "=== $(date) ===" >> "$LOG"

# Masini tap: evvelce son isleyen IP, sonra axtaris
IP=$(cat "$H/car_ip" 2>/dev/null)
CONNECTED=""
if [ -n "$IP" ]; then
  timeout 6 adb connect "$IP:5555" >/dev/null 2>&1
  timeout 5 adb -s "$IP:5555" shell true >/dev/null 2>&1 && CONNECTED=1
fi
if [ -z "$CONNECTED" ]; then
  IP=$(timeout 25 sh "$H/find_car.sh" 2>/dev/null | tail -1)
  if [ -n "$IP" ]; then
    timeout 6 adb connect "$IP:5555" >/dev/null 2>&1
    timeout 5 adb -s "$IP:5555" shell true >/dev/null 2>&1 && CONNECTED=1
  fi
fi

if [ -z "$CONNECTED" ]; then
  echo "masin tapilmadi" >> "$LOG"
  rm -f "$LOCK"
  exit 0
fi
echo "masin: $IP" >> "$LOG"
date +%s > "$H/.acilis_time"

sh "$H/icaze.sh" "$IP" >> "$LOG" 2>&1
sh "$H/cc.sh" "$IP" >> "$LOG" 2>&1

rm -f "$LOCK"
