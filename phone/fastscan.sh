#!/data/data/com.termux/files/usr/bin/sh
# Suretli skan: verilen prefiksde (mes. 10.93) son oktetleri yoxlayir.
# Istifade: sh fastscan.sh 10.93 [son_oktet]
PREF=${1:-10.93}
LAST=${2:-30}
JOBS=48
OUT=$HOME/.scan_hit
rm -f "$OUT"

one() {
  timeout 0.6 bash -c "echo > /dev/tcp/$1/$2" 2>/dev/null && echo "$1" >> "$OUT"
}
export -f one 2>/dev/null || true

for i in $(seq 2 254); do
  one "$PREF.$i.$LAST" 5555 &
  [ $(( (i - 1) % JOBS )) -eq 0 ] && wait
done
wait

if [ -f "$OUT" ]; then head -1 "$OUT"; exit 0; fi
exit 1
