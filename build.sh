#!/usr/bin/env bash
# CarControl build — 7.5: yalnız toxunuş + ekran paylaşımı
# Base: CarControl-6.8.apk (az.namazov.carcontrol)
#
# Java mənbəyindən (src/) yığılır: HostService, AutoStart, App, BootReceiver,
#   Hello, Upd, InstallDone  -> classes4.dex
# Bazadan silinir: AccFix, AdbGrant, AdbKeep, ConsentFix, Gate, Keeper, Zt,
#   ZtGate, PermAsk, Permit, WakeAlarm, NetBoot, Snap (avto-icazə, ADB,
#   ZeroTier, oyanma alarmı). İcazələri Termux + ADB verir (phone/icaze.sh).
#
#   ./build.sh <versionName> <versionCode>      (məs: ./build.sh 7.5 57)
#
# Windows (Git Bash) və Linux-da işləyir.
set -euo pipefail
cd "$(dirname "$0")"
ROOT="$(pwd)"

if [ $# -lt 2 ]; then
  echo "Istifade: ./build.sh <versionName> <versionCode>   (mes: ./build.sh 7.5 57)"
  exit 1
fi
VNAME="$1"
VCODE="$2"

SDK="${ANDROID_SDK_ROOT:-${ANDROID_HOME:-C:/Users/PC/AppData/Local/Android/Sdk}}"
JAVA_DIR="${JAVA_DIR:-/c/Program Files/Android/Android Studio/jbr}"
BT="${BT:-$SDK/build-tools/36.0.0}"
ANDROID_JAR="${ANDROID_JAR:-$SDK/platforms/android-34/android.jar}"
BASE_APK="${BASE_APK:-C:/Users/PC/Desktop/Claude/CarControl/CarControl-6.8.apk}"
KS="${KS:-C:/Users/PC/Desktop/Claude/CarControl/keystore/cc.jks}"
KS_PASS="${KS_PASS:-carcontrol}"
KS_ALIAS="${KS_ALIAS:-cc}"

# Windows / Linux fərqi
if [ -x "$JAVA_DIR/bin/javac.exe" ]; then X=".exe"; B=".bat"; CPS=";"; else X=""; B=""; CPS=":"; fi
JAVAC="$JAVA_DIR/bin/javac$X"; JAVA="$JAVA_DIR/bin/java$X"; JAR="$JAVA_DIR/bin/jar$X"
if command -v cygpath >/dev/null 2>&1; then ROOTW="$(cygpath -m "$ROOT")"; else ROOTW="$ROOT"; fi

mkdir -p tools work
[ -f tools/apktool.jar ] || curl -sL -o tools/apktool.jar \
  https://github.com/iBotPeaches/Apktool/releases/download/v2.11.1/apktool_2.11.1.jar

echo "==> javac"
rm -rf work/classes work/stub build
mkdir -p work/classes work/stub
# stub-lar yalnız kompilyasiya üçündür, APK-ya düşmür
"$JAVAC" -encoding UTF-8 --release 8 -nowarn -cp "$ANDROID_JAR" -d work/stub \
  src/az/namazov/carcontrol/CarAccessibilityService.java \
  stub/az/namazov/carcontrol/Lic.java stub/az/namazov/carcontrol/CaptureActivity.java
"$JAVAC" -encoding UTF-8 --release 8 -nowarn \
  -cp "$ANDROID_JAR$CPS$ROOTW/work/stub" -d work/classes \
  src/az/namazov/carcontrol/HostService.java \
  src/az/namazov/carcontrol/AutoStart.java \
  src/az/namazov/carcontrol/App.java \
  src/az/namazov/carcontrol/BootReceiver.java \
  src/az/namazov/carcontrol/Hello.java \
  src/az/namazov/carcontrol/Upd.java \
  src/az/namazov/carcontrol/InstallDone.java

echo "==> d8"
mkdir -p build
JAVA_HOME="$JAVA_DIR" "$BT/d8$B" --release --min-api 24 --lib "$ANDROID_JAR" \
  --output build $(find work/classes -name '*.class' | tr '\n' ' ')

echo "==> apktool"
rm -rf work/base
"$JAVA" -jar tools/apktool.jar d -f -o work/base "$BASE_APK" >/dev/null

echo "==> smali: silinən siniflər"
C='work/base/smali*/az/namazov/carcontrol'
for k in AccFix AdbGrant AdbKeep ConsentFix Gate Keeper Zt ZtGate PermAsk Permit \
         WakeAlarm NetBoot Snap App AutoStart BootReceiver HostService Upd; do
  rm -f $C/$k.smali $C/$k\$*.smali
done

echo "==> smali: yamaqlar"
CAS=$(ls $C/CarAccessibilityService.smali)
# 1) accessibility hadisələri: avto-təsdiq (ConsentFix) və ZeroTier işi yoxdur
perl -0777 -pi -e 's/(\.method public onAccessibilityEvent\(Landroid\/view\/accessibility\/AccessibilityEvent;\)V\r?\n\s*\.locals \d+\r?\n).*?(\.end method)/$1\n    return-void\n$2/s' "$CAS"
# 2) xidmət qoşulanda ConsentFix başlamır
perl -0777 -pi -e 's/[ \t]*invoke-static \{p0\}, Laz\/namazov\/carcontrol\/ConsentFix;->start\(Landroid\/accessibilityservice\/AccessibilityService;\)V\r?\n//' "$CAS"
# 3) ZeroTier ($1) və təsdiq ($2) tapşırıqları boşdur
for n in 1 2; do
  F=$(ls $C/CarAccessibilityService\$$n.smali)
  perl -0777 -pi -e 's/(\.method public run\(\)V\r?\n\s*\.locals \d+\r?\n).*?(\.end method)/$1\n    return-void\n$2/s' "$F"
done
# 4) MainActivity: «İdarəetməni aktiv et» — AccFix yox, sadə yoxlama + Ayarlar
MA=$(ls $C/MainActivity.smali)
perl -0777 -pi -e 's/[ \t]*invoke-static \{p0\}, Laz\/namazov\/carcontrol\/AccFix;->button\(Landroid\/app\/Activity;\)Z\r?\n\s*return-void\r?\n//' "$MA"
# 5) ViewerActivity: HELLO sətrinə ekran ölçüsü + telefon keçidi (7.3)
cp smali/az/namazov/carcontrol/ViewerActivity.smali \
   work/base/smali_classes3/az/namazov/carcontrol/ViewerActivity.smali

echo "==> manifest"
M=work/base/AndroidManifest.xml
perl -0777 -pi -e 's/[ \t]*<uses-permission android:name="android.permission.WRITE_SECURE_SETTINGS"\/>\r?\n//' $M
perl -0777 -pi -e 's/[ \t]*<uses-permission android:name="android.permission.SYSTEM_ALERT_WINDOW"\/>\r?\n/    <uses-permission android:name="android.permission.REQUEST_INSTALL_PACKAGES"\/>\n/' $M
perl -0777 -pi -e 's/[ \t]*<queries>.*?<\/queries>\r?\n//s' $M
perl -0777 -pi -e 's/[ \t]*<receiver android:exported="false" android:name=".WakeAlarm"\/>\r?\n//' $M
perl -0777 -pi -e 's|(</application>)|        <receiver android:exported="false" android:name=".InstallDone"/>\n    $1|' $M

sed -i "s/versionCode: .*/versionCode: $VCODE/; s/versionName: .*/versionName: $VNAME/" work/base/apktool.yml

"$JAVA" -jar tools/apktool.jar b work/base -o work/unsigned.apk >/dev/null

echo "==> merge dex"
# baza classes/2/3 istifadə edir -> yeni kod classes4-ə
cp build/classes.dex work/classes4.dex
( cd work && "$JAR" uf unsigned.apk classes4.dex )

echo "==> align + sign"
"$BT/zipalign$X" -p -f 4 work/unsigned.apk work/aligned.apk
JAVA_HOME="$JAVA_DIR" "$BT/apksigner$B" sign \
  --ks "$KS" --ks-key-alias "$KS_ALIAS" \
  --ks-pass "pass:$KS_PASS" --key-pass "pass:$KS_PASS" \
  --v1-signing-enabled true --v2-signing-enabled true --v3-signing-enabled true \
  --out "CarControl-$VNAME.apk" work/aligned.apk

echo "==> done: CarControl-$VNAME.apk"
