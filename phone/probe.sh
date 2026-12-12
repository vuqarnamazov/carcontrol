#!/data/data/com.termux/files/usr/bin/sh
echo "--- /proc/net/tcp (ilk setirler) ---"
head -5 /proc/net/tcp 2>&1
echo "--- port 0035 (53) ---"
grep -i ':0035' /proc/net/tcp /proc/net/tcp6 /proc/net/udp /proc/net/udp6 2>&1 | head -5
echo "--- bash varmi ---"
which bash; bash -c 'echo bash_ok'
echo "--- seq ---"
seq 2 4
echo "--- bitdi ---"
