#!/data/data/com.termux/files/usr/bin/sh
# CarControl 7.4 — masindaki butun icazələri telefondan (Termux) verir.
# Istifade: sh ~/icaze.sh [masin-IP]
# IP verilmese: ~/car_ip fayli, o da yoxdursa find_car.sh axtarir.

PKG=az.namazov.carcontrol
IP="$1"
[ -z "$IP" ] && IP=$(cat "$HOME/car_ip" 2>/dev/null)
[ -z "$IP" ] && IP=$(sh "$HOME/find_car.sh" 2>/dev/null | tail -1)
if [ -z "$IP" ]; then
  echo "[XETA] Masin tapilmadi. Ipucu: sh ~/icaze.sh 10.0.0.5"
  exit 1
fi

CAR="$IP:5555"
timeout 5 adb start-server >/dev/null 2>&1
timeout 8 adb connect "$CAR" >/dev/null 2>&1
if ! timeout 6 adb -s "$CAR" shell true >/dev/null 2>&1; then
  echo "[XETA] $IP cavab vermir (yuxuda ve ya adb bagli)"
  exit 1
fi

A="adb -s $CAR"
echo "Masin: $IP"

# Bir emri isledir, neticesini yazir.
step() {
  NAME="$1"; shift
  OUT=$("$@" 2>&1)
  if [ $? -eq 0 ]; then
    echo "[OK]   $NAME ${OUT:+-> $OUT}"
    return 0
  fi
  echo "[XETA] $NAME ${OUT:+-> $OUT}"
  return 1
}

# 1) Adi icazə
step "WRITE_SECURE_SETTINGS" timeout 10 $A shell pm grant $PKG android.permission.WRITE_SECURE_SETTINGS

# 2) Xususi icazələr (appops)
for OP in SYSTEM_ALERT_WINDOW REQUEST_INSTALL_PACKAGES RUN_IN_BACKGROUND \
          RUN_ANY_IN_BACKGROUND START_FOREGROUND; do
  step "$OP" timeout 10 $A shell cmd appops set $PKG $OP allow
done

# 3) Yuxuda saxlamama
step "doze whitelist" timeout 10 $A shell cmd deviceidle whitelist +$PKG
step "standby bucket" timeout 10 $A shell am set-standby-bucket $PKG active

# 4) Ekrana toxunma icazəsi (accessibility). Kohnə səs xidməti saxlanilir.
OLD="com.incall.apps.speechassistant/.accessbility.SksAccessService"
step "accessibility services" timeout 10 $A shell settings put secure \
  enabled_accessibility_services "$OLD:$PKG/$PKG.CarAccessibilityService"
step "accessibility enabled" timeout 10 $A shell settings put secure accessibility_enabled 1

# 5) Yoxlama
echo "--- yoxlama ---"
$A shell dumpsys package $PKG | grep -E "WRITE_SECURE_SETTINGS: granted" | tr -d '\r'
$A shell "cmd appops get $PKG SYSTEM_ALERT_WINDOW" | tr -d '\r'
$A shell "cmd appops get $PKG START_FOREGROUND" | tr -d '\r'
$A shell "cmd deviceidle whitelist" | grep $PKG | tr -d '\r'
$A shell "settings get secure enabled_accessibility_services" | tr -d '\r'
echo "HAZIR"
