#!/data/data/com.termux/files/usr/bin/sh
# Masinin hotspot-daki IP-sini tapir.
# Sira: ipucu -> kes -> ARP -> yerli /24 (paralel) -> yadda saxlanilan /24 -> bigscan
# Istifade: sh find_car.sh [ipucu]
# Netice: IP-ni ekrana yazir, ~/car_ip faylina saxlayir. Tapilmasa exit 1.

CACHE=$HOME/car_ip
SUBNETS=$HOME/subnets
STAMP=$HOME/.last_bigscan
HIT=$HOME/.scan_hit24
HINT="$1"

mkdir -p "$HOME"
[ -f "$SUBNETS" ] || : > "$SUBNETS"

# 5555 portu cavab verirmi? (0.4 saniye gozleme)
try() {
  [ -z "$1" ] && return 1
  timeout 0.4 bash -c "echo > /dev/tcp/$1/5555" 2>/dev/null
}

remember() {
  SUB=$(echo "$1" | cut -d. -f1-3)
  grep -qx "$SUB" "$SUBNETS" 2>/dev/null || echo "$SUB" >> "$SUBNETS"
}

save() {
  remember "$1"
  echo "$1" > "$CACHE"
  echo "$1"
  exit 0
}

# Bir /24 sebekenin butun unvanlarini paralel yoxlayir (50-lik bloklar, ~3 saniye)
scan24() {
  P=$1
  i=2
  while [ "$i" -le 254 ]; do
    for j in $(seq "$i" $((i + 49))); do
      [ "$j" -le 254 ] && ( timeout 0.5 bash -c "echo > /dev/tcp/$P.$j/5555" 2>/dev/null \
        && echo "$P.$j" >> "$HIT" ) &
    done
    wait
    i=$((i + 50))
  done
}

# 0) Ipucu
if [ -n "$HINT" ]; then
  try "$HINT" && save "$HINT"
  remember "$HINT"
fi

# 1) Kecen defe isleyen IP (en suretli yol)
if [ -f "$CACHE" ]; then
  OLD=$(cat "$CACHE")
  try "$OLD" && save "$OLD"
fi

# 2) ARP cedveli: hotspot-a qosulmus cihazlar (skan lazim deyil)
if command -v ip >/dev/null 2>&1; then
  for AIP in $(ip neigh 2>/dev/null | awk '$1 ~ /^[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+$/ {print $1}'); do
    try "$AIP" && save "$AIP"
  done
fi
if [ -r /proc/net/arp ]; then
  for AIP in $(awk 'NR > 1 {print $1}' /proc/net/arp 2>/dev/null); do
    try "$AIP" && save "$AIP"
  done
fi

# 3a) Telefonun oz yerli sebekeleri (hotspot /24) — paralel skan
rm -f "$HIT"
if command -v ip >/dev/null 2>&1; then
  for LIP in $(ip -4 addr show 2>/dev/null | awk '/inet / {print $2}' | cut -d/ -f1); do
    case "$LIP" in
      10.*|172.*|192.168.*) scan24 "$(echo "$LIP" | cut -d. -f1-3)" ;;
    esac
  done
fi
[ -s "$HIT" ] && save "$(head -1 "$HIT")"

# 3b) Yadda saxlanilan /24-ler
for SUB in $(cat "$SUBNETS"); do
  scan24 "$SUB"
done
[ -s "$HIT" ] && save "$(head -1 "$HIT")"

# 4) Son care: butun 10/8 uzre bigscan. En coxu 5 deqiqede bir.
NOW=$(date +%s)
LAST=$(cat "$STAMP" 2>/dev/null || echo 0)
if [ $((NOW - LAST)) -gt 300 ] && command -v nmap >/dev/null 2>&1; then
  echo "$NOW" > "$STAMP"
  IP=$(bash "$HOME/bigscan.sh" "30 31" 2>/dev/null | tail -1)
  [ -n "$IP" ] && save "$IP"
fi

exit 1
