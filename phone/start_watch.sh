#!/data/data/com.termux/files/usr/bin/sh
# watch.sh-ni arxa planda basladir.
termux-wake-lock 2>/dev/null
nohup sh $HOME/watch.sh > $HOME/watch.log 2>&1 &
sleep 1
pgrep -f "home/watch.sh" >/dev/null && echo "BASHLADI: watch.sh isleyir" || echo "XETA: watch.sh baslamadi"
