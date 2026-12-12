#!/data/data/com.termux/files/usr/bin/bash
# Butun 10.0.0.0/8 uzre 5555 portunu axtarir (yalniz verilen son oktetler).
# Istifade: sh bigscan.sh [son_oktetler]   (default: 30 31)
LASTS="${1:-30 31}"
LIST=$HOME/.scan_list.txt
OUT=$HOME/.scan_hit.txt
rm -f "$OUT"

for L in $LASTS; do
  for a in $(seq 0 255); do
    for b in $(seq 0 255); do
      echo "10.$a.$b.$L"
    done
  done
done > "$LIST"

nmap -p 5555 --open -Pn -n --min-rate 4000 --max-retries 0 \
     --host-timeout 2s -iL "$LIST" -oG - 2>/dev/null \
  | grep -o 'Host: [0-9.]*' | awk '{print $2}' > "$OUT"

rm -f "$LIST"

if [ -s "$OUT" ]; then
  head -1 "$OUT"
else
  exit 1
fi
