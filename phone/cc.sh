#!/data/data/com.termux/files/usr/bin/sh
# CarControl-u telefondan basladir (masin force-stop olsa da).
# Istifade: sh ~/cc.sh [masinin-IP-si]

PKG=az.namazov.carcontrol
ADB=adb

echo "1) Masin axtarilir..."
IP=$(sh "$HOME/find_car.sh" "$1" | tail -1)
if [ -z "$IP" ]; then
  echo "   [XETA] Masin tapilmadi. Ipucu ile: sh ~/cc.sh <masinin-IP-si>"
  exit 1
fi
CAR=$IP:5555
echo "   [OK] Masin: $IP"

echo "2) adb qosulur..."
timeout 5 $ADB start-server >/dev/null 2>&1
timeout 8 $ADB connect "$CAR" >/dev/null 2>&1
if ! timeout 6 $ADB -s "$CAR" shell true >/dev/null 2>&1; then
  echo "   [XETA] adb qosulmadi (yuxuda ve ya icaze verilmeyib)"
  exit 1
fi
echo "   [OK] Qosuldu"

echo "3) Tetbiq acilir..."
timeout 10 $ADB -s "$CAR" shell am start -n $PKG/.CaptureActivity >/dev/null 2>&1
timeout 10 $ADB -s "$CAR" shell am start -n $PKG/.MainActivity >/dev/null 2>&1
sleep 6

echo "4) Yeniden qurma..."
timeout 8 $ADB -s "$CAR" shell am broadcast -a android.intent.action.BOOT_COMPLETED \
  -n $PKG/.BootReceiver >/dev/null 2>&1
sleep 4

echo "5) Yoxlama..."
P=$(timeout 8 $ADB -s "$CAR" shell "cat /proc/net/tcp /proc/net/tcp6 | grep -c 1B58" 2>/dev/null | tr -d '\r')
if [ "$P" = "0" ] || [ -z "$P" ]; then
  echo "   [TEKRAR] Port 7000 baglidir, ikinci cehd..."
  timeout 10 $ADB -s "$CAR" shell am start -n $PKG/.CaptureActivity >/dev/null 2>&1
  sleep 5
  P=$(timeout 8 $ADB -s "$CAR" shell "cat /proc/net/tcp /proc/net/tcp6 | grep -c 1B58" 2>/dev/null | tr -d '\r')
fi

S=$(timeout 8 $ADB -s "$CAR" shell "dumpsys package $PKG | grep -o 'stopped=[a-z]*'" 2>/dev/null | tr -d '\r')
M=$(timeout 8 $ADB -s "$CAR" shell "dumpsys media_projection | grep -c $PKG" 2>/dev/null | tr -d '\r')
echo "   $S"
[ -z "$P" ] || [ "$P" = "0" ] && echo "   [XETA] Port 7000 bagli" || echo "   [OK] Port 7000 aciq"
[ -z "$M" ] || [ "$M" = "0" ] && echo "   [!] Paylasim yoxdur -> sh ~/icaze.sh" || echo "   [OK] Paylasim var"

echo "6) Icazeler + ZeroTier + paylasim..."
sh "$HOME/icaze.sh" hamisi "$IP"
