#!/usr/bin/env bash
# CarControl build (multi-viewer + cihaz/maşın rejimləri)
# Base: CarControl-6.8.apk (az.namazov.carcontrol)
# Replaces HostService / WakeAlarm / Upd with the Java sources in src/,
# patches ViewerActivity (HELLO sətri + telefon keçidi) and App.smali
# (şəbəkə ilə işə düşmə), then signs with the original key.
#
#   ./build.sh [versionName] [versionCode]
set -euo pipefail
cd "$(dirname "$0")"
ROOT="$(pwd)"
ROOTW="$(cygpath -m "$ROOT")"
VNAME="${1:-7.3}"
VCODE="${2:-55}"

SDK="${ANDROID_SDK_ROOT:-${ANDROID_HOME:-C:/Users/PC/AppData/Local/Android/Sdk}}"
JAVA_DIR="${JAVA_DIR:-/c/Program Files/Android/Android Studio/jbr}"
BT="$SDK/build-tools/36.0.0"
ANDROID_JAR="$SDK/platforms/android-34/android.jar"
BASE_APK="${BASE_APK:-C:/Users/PC/Desktop/Claude/CarControl/CarControl-6.8.apk}"
KS="${KS:-C:/Users/PC/Desktop/Claude/CarControl/keystore/cc.jks}"
KS_PASS="${KS_PASS:-carcontrol}"
KS_ALIAS="${KS_ALIAS:-cc}"

mkdir -p tools work
[ -f tools/apktool.jar ] || curl -sL -o tools/apktool.jar \
  https://github.com/iBotPeaches/Apktool/releases/download/v2.11.1/apktool_2.11.1.jar

echo "==> javac"
rm -rf work/classes work/stub build
mkdir -p work/classes work/stub
"$JAVA_DIR/bin/javac.exe" -encoding UTF-8 --release 8 -nowarn \
  -cp "$ANDROID_JAR" -d work/stub src/az/namazov/carcontrol/CarAccessibilityService.java \
  stub/az/namazov/carcontrol/*.java
"$JAVA_DIR/bin/javac.exe" -encoding UTF-8 --release 8 -nowarn \
  -cp "$ANDROID_JAR;$ROOTW/work/stub" -d work/classes \
  src/az/namazov/carcontrol/HostService.java \
  src/az/namazov/carcontrol/WakeAlarm.java \
  src/az/namazov/carcontrol/Hello.java \
  src/az/namazov/carcontrol/PermAsk.java \
  src/az/namazov/carcontrol/Permit.java \
  src/az/namazov/carcontrol/NetBoot.java \
  src/az/namazov/carcontrol/Upd.java \
  src/az/namazov/carcontrol/InstallDone.java

echo "==> d8"
mkdir -p build
JAVA_HOME="$JAVA_DIR" "$BT/d8.bat" --release --min-api 24 --lib "$ANDROID_JAR" \
  --output build $(find work/classes -name '*.class' | tr '\n' ' ')

echo "==> apktool"
rm -rf work/base
"$JAVA_DIR/bin/java.exe" -jar tools/apktool.jar d -f -o work/base "$BASE_APK" >/dev/null

echo "==> smali patch"
# bu siniflər Java mənbəyindən yenidən qurulur
rm -f work/base/smali*/az/namazov/carcontrol/HostService*.smali \
      work/base/smali*/az/namazov/carcontrol/WakeAlarm*.smali \
      work/base/smali*/az/namazov/carcontrol/Upd*.smali
# ViewerActivity: HELLO sətrinə ekran ölçüsü + telefon keçidində təkrar pəncərə olmasın
cp smali/az/namazov/carcontrol/ViewerActivity.smali \
   work/base/smali_classes3/az/namazov/carcontrol/ViewerActivity.smali
# App: şəbəkə gələndə işə düşmə (NetBoot)
perl -0777 -pi -e 's/(invoke-super \{p0\}, Landroid\/app\/Application;->onCreate\(\)V)/$1\r\n\r\n    invoke-static {p0}, Laz\/namazov\/carcontrol\/NetBoot;->init(Landroid\/content\/Context;)V/' \
  work/base/smali_classes3/az/namazov/carcontrol/App.smali

echo "==> manifest patch"
perl -0777 -pi -e 's|(<uses-permission android:name="android.permission.SYSTEM_ALERT_WINDOW"/>)|$1\r\n    <uses-permission android:name="android.permission.REQUEST_INSTALL_PACKAGES"/>|' \
  work/base/AndroidManifest.xml
perl -0777 -pi -e 's|(</application>)|        <receiver android:exported="false" android:name=".InstallDone"/>\r\n    $1|' \
  work/base/AndroidManifest.xml

sed -i "s/versionCode: .*/versionCode: $VCODE/; s/versionName: .*/versionName: $VNAME/" work/base/apktool.yml

"$JAVA_DIR/bin/java.exe" -jar tools/apktool.jar b work/base -o work/unsigned.apk >/dev/null

echo "==> merge dex"
# the base uses classes/2/3 -> the new code goes to classes4
cp build/classes.dex work/classes4.dex
"$JAVA_DIR/bin/jar.exe" uf work/unsigned.apk -C work classes4.dex

echo "==> align + sign"
"$BT/zipalign.exe" -p -f 4 work/unsigned.apk work/aligned.apk
JAVA_HOME="$JAVA_DIR" "$BT/apksigner.bat" sign \
  --ks "$KS" --ks-key-alias "$KS_ALIAS" \
  --ks-pass "pass:$KS_PASS" --key-pass "pass:$KS_PASS" \
  --v1-signing-enabled true --v2-signing-enabled true --v3-signing-enabled true \
  --out "CarControl-$VNAME.apk" work/aligned.apk

echo "==> done: CarControl-$VNAME.apk"
