#!/data/data/com.termux/files/usr/bin/sh
# Termux-da bir defe ise salinir: adb paketini qurur, acari ve cc.sh-ni yerlesdirir.
D=/sdcard/Download
H=$HOME

echo "=== 1. paketler ==="
pkg update -y
pkg install -y android-tools

echo "=== 2. acar ==="
mkdir -p $H/.android
cp $D/adbkey $H/.android/adbkey
cp $D/adbkey.pub $H/.android/adbkey.pub
chmod 600 $H/.android/adbkey

echo "=== 3. skript ==="
cp $D/cc.sh $H/cc.sh
chmod +x $H/cc.sh

echo "=== 4. yoxlama ==="
adb version
echo "KURULUM_BITDI"
