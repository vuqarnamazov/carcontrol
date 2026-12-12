#!/data/data/com.termux/files/usr/bin/sh
# CarControl + ZeroTier: BUTUN icazeler ve qosulma (Termux + ADB, telefondan masina).
# CarControl ozu icaze vermir, ZeroTier-i idare etmir - hamisi bu skriptdedir.
#
# Istifade:
#   sh ~/icaze.sh              -> hamisi (CarControl + ZeroTier + paylasim + yoxlama)
#   sh ~/icaze.sh zt           -> yalniz ZeroTier (icaze + qosulma)
#   sh ~/icaze.sh paylasim     -> yalniz ekran paylasimi penceresi
#   sh ~/icaze.sh yoxla        -> yalniz yoxlama, hec ne deyismir
#   Sonuna IP yazmaq olar:     sh ~/icaze.sh zt 10.x.x.x
# Netice: ekrana + ~/icaze.log

PKG=az.namazov.carcontrol
SVC=$PKG/$PKG.CarAccessibilityService
ADB=adb
LOG=$HOME/icaze.log

MODE=hamisi
HINT=""
for a in "$@"; do
  case "$a" in
    hamisi|zt|paylasim|yoxla) MODE=$a ;;
    *.*.*.*) HINT=$a ;;
  esac
done

say() { echo "$*"; echo "$(date '+%m-%d %H:%M:%S') [$MODE] $*" >> "$LOG"; }

# --- masin ---
IP=$(sh "$HOME/find_car.sh" "$HINT" 2>/dev/null | tail -1)
[ -z "$IP" ] && IP="$HINT"
if [ -z "$IP" ]; then say "[XETA] Masin tapilmadi: sh ~/icaze.sh <IP>"; exit 1; fi
CAR=$IP:5555
timeout 5 $ADB start-server >/dev/null 2>&1
timeout 8 $ADB connect "$CAR" >/dev/null 2>&1
sleep 1
if ! timeout 6 $ADB -s "$CAR" shell true >/dev/null 2>&1; then
  say "[XETA] adb qosulmadi ($CAR) - masin yuxudadir ve ya ADB baglidir"; exit 1
fi
S() { timeout 20 $ADB -s "$CAR" shell "$@" 2>/dev/null | tr -d '\r'; }
say "[OK] Masin: $IP"

# ekran quruluşunu oxu (uiautomator), duymenin merkezini tap
ui() { S "uiautomator dump /sdcard/cc_ui.xml >/dev/null 2>&1; cat /sdcard/cc_ui.xml; rm -f /sdcard/cc_ui.xml" | tr '>' '\n'; }
center() { echo "$1" | grep -oE 'bounds="\[[0-9]+,[0-9]+\]\[[0-9]+,[0-9]+\]"' | head -1 \
           | tr -c '0-9' ' ' | awk '{ if (NF==4) print int(($1+$3)/2), int(($2+$4)/2) }'; }
tap_node() { XY=$(center "$1"); [ -n "$XY" ] && S input tap $XY && return 0; return 1; }

# ZeroTier paketi
ZT=$(S pm list packages | grep -oE 'com\.zerotier\.one|net\.kaaass\.zerotierfix' | head -1)
zt_up() { [ "$(S "ip -4 addr show tun0 2>/dev/null | grep -c inet")" != "0" ]; }

# ================= 1. CarControl icazeleri =================
cc_perm() {
  for OP in PROJECT_MEDIA RUN_IN_BACKGROUND RUN_ANY_IN_BACKGROUND START_FOREGROUND WAKE_LOCK; do
    S cmd appops set $PKG $OP allow >/dev/null
  done
  S dumpsys deviceidle whitelist +$PKG >/dev/null
  S am set-standby-bucket $PKG active >/dev/null
  CUR=$(S settings get secure enabled_accessibility_services)
  case "$CUR" in
    *CarAccessibilityService*) ;;
    null|"") S settings put secure enabled_accessibility_services $SVC ;;
    *) S settings put secure enabled_accessibility_services "$CUR:$SVC" ;;
  esac
  S settings put secure accessibility_enabled 1
  say "[OK] CarControl: fon icazeleri + toxunus xidmeti"
}

# ================= 2. ZeroTier icazeleri =================
zt_perm() {
  if [ -z "$ZT" ]; then say "[!] ZeroTier masinda yoxdur"; return 1; fi
  for OP in ACTIVATE_VPN RUN_IN_BACKGROUND RUN_ANY_IN_BACKGROUND START_FOREGROUND WAKE_LOCK; do
    S cmd appops set $ZT $OP allow >/dev/null
  done
  S dumpsys deviceidle whitelist +$ZT >/dev/null
  S am set-standby-bucket $ZT active >/dev/null
  # always-on VPN ZeroTier-i pozurdu (2026-12-09 testi) - sondurulur
  S settings put secure always_on_vpn_app null
  S settings put secure always_on_vpn_lockdown 0
  say "[OK] ZeroTier: VPN + fon icazeleri, always-on sonduruldu"
}

# ================= 3. ZeroTier qosulma =================
zt_on() {
  [ -z "$ZT" ] && return 1
  if zt_up; then say "[OK] ZeroTier onsuz da qosuludur"; return 0; fi
  if [ "$ZT" = "com.zerotier.one" ]; then
    S am start -n com.zerotier.one/.ui.NetworkListActivity >/dev/null
  else
    S monkey -p $ZT -c android.intent.category.LAUNCHER 1 >/dev/null
  fi
  sleep 4
  U=$(ui)
  # VPN icaze penceresi (appops isleyibse cixmir)
  B=$(echo "$U" | grep 'com.android.vpndialogs' | grep 'android:id/button1')
  [ -n "$B" ] && tap_node "$B" && say "[OK] VPN penceresi tesdiqlendi" && sleep 2 && U=$(ui)
  # Sebeke acarini yalniz SONUKDURSE bas (6.7 dersi: qosulanda basmaq onu sondurur)
  SW=$(echo "$U" | grep -E 'id/network_start_network_switch"|class="android.widget.Switch"' | grep "package=\"$ZT\"" | head -1)
  if echo "$SW" | grep -q 'checked="false"'; then
    tap_node "$SW" && say "[OK] ZeroTier acari basildi"
  elif [ -z "$SW" ]; then
    say "[!] ZeroTier acari ekranda tapilmadi"
  fi
  # qosulmani gozle (20 san, basmadan)
  i=0
  while [ $i -lt 20 ]; do
    sleep 2; i=$((i + 2))
    U=$(ui)
    B=$(echo "$U" | grep 'com.android.vpndialogs' | grep 'android:id/button1')
    [ -n "$B" ] && tap_node "$B" && say "[OK] VPN penceresi tesdiqlendi"
    zt_up && break
  done
  S input keyevent 3 >/dev/null   # esas ekrana qayit
  if zt_up; then
    say "[OK] ZeroTier qosuldu: $(S "ip -4 addr show tun0 | grep -oE 'inet [0-9.]+'" | cut -d' ' -f2)"
  else
    say "[XETA] ZeroTier 20 saniyede qosulmadi"
  fi
}

# ================= 4. Ekran paylasimi =================
share_on() {
  if S dumpsys media_projection | grep -q $PKG; then
    say "[OK] Ekran paylasimi onsuz da aktivdir"; return 0
  fi
  S am start -n $PKG/.CaptureActivity >/dev/null
  sleep 2
  U=$(ui)
  # "yadda saxla / bir daha gosterme" qutusu
  R=$(echo "$U" | grep -E 'id/(remember|alwaysAllow)"' | grep 'checked="false"')
  [ -n "$R" ] && tap_node "$R" && sleep 1
  BTN=$(echo "$U" | grep -E 'resource-id="android:id/button1"' | grep -v vpndialogs | head -1)
  [ -z "$BTN" ] && BTN=$(echo "$U" | grep -iE 'text="(Start now|Start|Indi basla|İndi başla|立即开始|开始|Начать)"' | head -1)
  if tap_node "$BTN"; then
    say "[OK] Paylasim penceresi tesdiqlendi"
  else
    say "[!] Paylasim penceresi tapilmadi - masin ekraninda 'Start now' bas"
  fi
  sleep 3
}

# ================= 5. Yoxlama =================
check() {
  A=$(S dumpsys accessibility | grep -c CarAccessibilityService)
  M=$(S dumpsys media_projection | grep -c $PKG)
  P=$(S "cat /proc/net/tcp /proc/net/tcp6 | grep -c ':1B58 '")
  [ "$A" != "0" ] && say "[OK] Toxunus: var"    || say "[XETA] Toxunus: yox"
  [ "$M" != "0" ] && say "[OK] Paylasim: var"   || say "[XETA] Paylasim: yox"
  [ "$P" != "0" ] && say "[OK] Port 7000: aciq" || say "[XETA] Port 7000: bagli"
  if [ -n "$ZT" ]; then
    zt_up && say "[OK] ZeroTier: qosulu" || say "[XETA] ZeroTier: qosulu deyil"
  fi
}

case "$MODE" in
  hamisi)   cc_perm; zt_perm; zt_on; share_on; check ;;
  zt)       zt_perm; zt_on ;;
  paylasim) share_on; check ;;
  yoxla)    check ;;
esac
