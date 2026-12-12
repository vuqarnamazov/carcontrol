#!/data/data/com.termux/files/usr/bin/sh
# Termux:Boot ucun hazirliq.
set -e
mkdir -p $HOME/.termux/boot
cp $HOME/start_watch.sh $HOME/.termux/boot/start.sh
chmod +x $HOME/.termux/boot/start.sh

touch $HOME/.termux/termux.properties
grep -q '^allow-external-apps=true' $HOME/.termux/termux.properties || \
  echo 'allow-external-apps=true' >> $HOME/.termux/termux.properties
termux-reload-settings 2>/dev/null || true

echo "--- boot qovlugu ---"
ls -l $HOME/.termux/boot
echo "--- properties ---"
grep allow-external-apps $HOME/.termux/termux.properties
echo "HAZIR"
