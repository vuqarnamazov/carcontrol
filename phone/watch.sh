#!/data/data/com.termux/files/usr/bin/sh
# Ehtiyat gozcu: her 30 saniyede masini yoxlayir.
# Tetik (wake.sh) ise dusmese, bu skript berpa edir.
# Masin force-stop olsa ve ya port 7000 bagli olsa, cc.sh ise dusur.

PKG=az.namazov.carcontrol
ADB=adb

timeout 5 $ADB start-server >/dev/null 2>&1

while true; do
  IP=$(timeout 20 sh "$HOME/find_car.sh" 2>/dev/null | tail -1)
  if [ -n "$IP" ]; then
    CAR=$IP:5555
    timeout 8 $ADB connect "$CAR" >/dev/null 2>&1
    ST=$(timeout 8 $ADB -s "$CAR" shell "dumpsys package $PKG | grep -o 'stopped=[a-z]*'" 2>/dev/null | tr -d '\r')
    P=$(timeout 8 $ADB -s "$CAR" shell "cat /proc/net/tcp /proc/net/tcp6 | grep -c 1B58" 2>/dev/null | tr -d '\r')
    if [ -z "$ST" ]; then
      echo "$(date) $IP cavab vermir (yuxuda)"
    elif [ "$ST" = "stopped=true" ] || [ "$P" = "0" ]; then
      echo "$(date) berpa edilir ($IP $ST port=$P)"
      sh "$HOME/cc.sh" "$IP"
    fi
  else
    echo "$(date) masin tapilmadi"
  fi
  sleep 30
done
