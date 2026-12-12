#!/data/data/com.termux/files/usr/bin/sh
# Termux-da bir defe ise salinir: adb paketini qurur, acari ve butun skriptleri yerlesdirir.
# Evvelce skriptleri ve adbkey fayllarini telefonun Download qovluguna kocur.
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

echo "=== 3. skriptler ==="
for f in cc.sh icaze.sh watch.sh start_watch.sh wake.sh find_car.sh fastscan.sh bigscan.sh prepare_boot.sh videos.sh; do
  if [ -f "$D/$f" ]; then cp "$D/$f" "$H/$f"; chmod +x "$H/$f"; echo "  $f"; fi
done

echo "=== 4. gozcunu yeniden basla ==="
pkill -f "home/watch.sh" 2>/dev/null
[ -f $H/prepare_boot.sh ] && sh $H/prepare_boot.sh >/dev/null 2>&1
sh $H/start_watch.sh

echo "=== 5. yoxlama ==="
adb version | head -1
echo "KURULUM_BITDI. Indi: sh ~/icaze.sh"
