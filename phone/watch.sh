#!/data/data/com.termux/files/usr/bin/sh
# Gozcu: masini yoxlayir (masin isleyende 30 san, yatanda 10 san-da bir).
# MASIN AKTIV OLAN KIMI (yuxudan/sonuk veziyyetden cavab vermeye kecende)
# derhal cc.sh -> icaze.sh hamisi isleyir: CarControl + ZeroTier + paylasim.
#  - CarControl force-stop / port 7000 bagli  -> cc.sh
#  - ekran paylasimi yoxdur                   -> icaze.sh paylasim (2 deqiqede 1)
#  - ZeroTier qosulu deyil                    -> icaze.sh zt       (3 deqiqede 1)

PKG=az.namazov.carcontrol
ADB=adb

timeout 5 $ADB start-server >/dev/null 2>&1

# eyni berpani tez-tez tekrarlama (pencere yanib-sonmesin)
due() {  # due <ad> <saniye>
  F=$HOME/.last_$1; NOW=$(date +%s); L=$(cat "$F" 2>/dev/null || echo 0)
  [ $((NOW - L)) -ge "$2" ] && echo "$NOW" > "$F" && return 0
  return 1
}

AWAKE=0   # evvelki yoxlamada masin cavab verirdimi

while true; do
  IP=$(timeout 20 sh "$HOME/find_car.sh" 2>/dev/null | tail -1)
  if [ -n "$IP" ]; then
    CAR=$IP:5555
    timeout 8 $ADB connect "$CAR" >/dev/null 2>&1
    Q() { timeout 8 $ADB -s "$CAR" shell "$1" 2>/dev/null | tr -d '\r'; }
    ST=$(Q "dumpsys package $PKG | grep -o 'stopped=[a-z]*'")
    P=$(Q "cat /proc/net/tcp /proc/net/tcp6 | grep -c 1B58")
    if [ -z "$ST" ]; then
      [ "$AWAKE" = "1" ] && echo "$(date) $IP yuxuya getdi"
      AWAKE=0
    elif [ "$AWAKE" = "0" ]; then
      AWAKE=1
      echo "$(date) MASIN AKTIV OLDU ($IP) -> cc.sh + icaze.sh hamisi"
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
  else
    [ "$AWAKE" = "1" ] && echo "$(date) masin tapilmadi (sonub)"
    AWAKE=0
  fi
  [ "$AWAKE" = "1" ] && sleep 30 || sleep 10
done
