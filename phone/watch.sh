#!/data/data/com.termux/files/usr/bin/sh
# Gozcu - MASIN SEANSI rejimi (batareyaya qenaet).
# Bashlayir: masin Bluetooth-u S20+-a qosulanda Samsung "Rejimy i procedury"
#            Termux-u acir -> ~/.bashrc bu skripti isledir.
# Isleyir:  masin cavab veren kimi cc.sh + icaze.sh hamisi; sonra 30 san-da bir yoxlama.
# Bitir:    masin 3 deqiqe cavab vermese (sonub) ve ya 5 deqiqede hec tapilmasa ->
#           wake-lock buraxilir, exit 0 -> Termux sessiyasi baglanir, telefon yatir.

PKG=az.namazov.carcontrol
ADB=adb
LOST_MAX=180     # masin bu qeder saniye cavab vermese -> bitir
FIND_MAX=300     # basdan bu qeder saniye tapilmasa -> bitir

termux-wake-lock 2>/dev/null
trap 'termux-wake-unlock 2>/dev/null' EXIT
timeout 5 $ADB start-server >/dev/null 2>&1

due() {  # due <ad> <saniye>
  F=$HOME/.last_$1; NOW=$(date +%s); L=$(cat "$F" 2>/dev/null || echo 0)
  [ $((NOW - L)) -ge "$2" ] && echo "$NOW" > "$F" && return 0
  return 1
}

START=$(date +%s)
LAST_OK=0
AWAKE=0
echo "$(date) gozcu basladi (masin gozlenilir)"

while true; do
  NOW=$(date +%s)
  IP=$(timeout 20 sh "$HOME/find_car.sh" 2>/dev/null | tail -1)
  ST=""
  if [ -n "$IP" ]; then
    CAR=$IP:5555
    timeout 8 $ADB connect "$CAR" >/dev/null 2>&1
    Q() { timeout 8 $ADB -s "$CAR" shell "$1" 2>/dev/null | tr -d '\r'; }
    ST=$(Q "dumpsys package $PKG | grep -o 'stopped=[a-z]*'")
  fi

  if [ -n "$ST" ]; then
    LAST_OK=$NOW
    P=$(Q "cat /proc/net/tcp /proc/net/tcp6 | grep -c 1B58")
    if [ "$AWAKE" = "0" ]; then
      AWAKE=1
      echo "$(date) MASIN AKTIV ($IP) -> cc.sh + icaze.sh hamisi"
      sh "$HOME/cc.sh" "$IP"
      date +%s > "$HOME/.last_paylasim"; date +%s > "$HOME/.last_zt"
    elif [ "$ST" = "stopped=true" ] || [ "$P" = "0" ]; then
      echo "$(date) berpa edilir ($IP $ST port=$P)"
      sh "$HOME/cc.sh" "$IP"
    else
      M=$(Q "dumpsys media_projection | grep -c $PKG")
      Z=$(Q "pm list packages | grep -c zerotier")
      T=$(Q "ip -4 addr show tun0 2>/dev/null | grep -c inet")
      if [ "$M" = "0" ] && due paylasim 120; then
        echo "$(date) paylasim yoxdur -> icaze.sh paylasim"
        sh "$HOME/icaze.sh" paylasim "$IP"
      fi
      if [ "$Z" != "0" ] && [ "$T" = "0" ] && due zt 180; then
        echo "$(date) ZeroTier qosulu deyil -> icaze.sh zt"
        sh "$HOME/icaze.sh" zt "$IP"
      fi
    fi
    sleep 30
  else
    if [ "$AWAKE" = "1" ] && [ $((NOW - LAST_OK)) -ge $LOST_MAX ]; then
      echo "$(date) masin sondu -> gozcu baglanir"; exit 0
    fi
    if [ "$AWAKE" = "0" ] && [ $((NOW - START)) -ge $FIND_MAX ]; then
      echo "$(date) masin 5 deqiqede tapilmadi -> gozcu baglanir"; exit 0
    fi
    sleep 10
  fi
done
