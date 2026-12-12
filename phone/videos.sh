#!/data/data/com.termux/files/usr/bin/sh
# Masindan (Android bas blok) videolari telefona goturur.
# Istifade:
#   sh ~/videos.sh            -> menyu: hansi qovluqlar
#   sh ~/videos.sh URGENCY    -> birbasa URGENCY videolari
#   sh ~/videos.sh hamisi     -> butun DVR qovluqlari
#
# Her fayl evvel ".part" kimi yazilir, olcusu cihazdaki olcu ile tutusanda adlanir.
# Yarimciq fayl novbeti defe yeniden cekilir, hazir fayllar atlanir.

LOG=$HOME/videos.log
DIKEY=$HOME/.android/adbkey

say() { echo "$1"; echo "$(date '+%Y-%m-%d %H:%M:%S') $1" >> "$LOG"; }
die() { say "[XETA] $1"; exit 1; }

# ---------- 1. saxlama yeri ----------
if [ -d "$HOME/storage/shared" ]; then
  SD=$HOME/storage/shared
elif [ -d /sdcard ]; then
  SD=/sdcard
else
  die "Telefon yaddasi gorunmur. Termux-da bir defe: termux-setup-storage"
fi
OUT=$SD/Masin_Videolar
mkdir -p "$OUT" || die "Qovluq yaradilmadi: $OUT"

# ---------- 2. masini tap ve qosul ----------
[ -f "$DIKEY" ] || say "[XEBARDARLIQ] adb acari yoxdur ($DIKEY). Ilk defe masin icaze isteyecek."

say "1) Masin axtarilir..."
IP=""
for i in 1 2 3; do
  IP=$(timeout 120 sh "$HOME/find_car.sh" 2>/dev/null | tail -1)
  [ -n "$IP" ] && break
  say "   cehd $i: tapilmadi, tekrar..."
done
[ -z "$IP" ] && die "Masin tapilmadi. Masin acik ve hotspot-a qosulmus olmalidir."
CAR=$IP:5555
say "   [OK] Masin: $IP"

say "2) adb qosulur..."
timeout 10 adb start-server >/dev/null 2>&1
timeout 15 adb connect "$CAR" >/dev/null 2>&1
timeout 15 adb -s "$CAR" shell true >/dev/null 2>&1 || die "adb qosulmadi ($CAR)."
say "   [OK] Qosuldu"

dev()   { timeout 90 adb -s "$CAR" shell "$1" 2>/dev/null | tr -d '\r'; }
rsize() { dev "stat -c %s '$1'" | tail -1; }
freekb() { df -k "$OUT" | tail -1 | awk '{print int($4)}'; }
files_of() { dev "cd '$1' 2>/dev/null && ls *.mp4 *.ts 2>/dev/null"; }
mb_of() { dev "cd '$1' 2>/dev/null && ls -l *.mp4 *.ts 2>/dev/null | awk '{s+=\$5} END {print int(s/1048576)}'" | tail -1; }

# ---------- 3. qovluqlari tap ----------
say "3) Video qovluqlari oxunur..."
SRCS=$(dev "ls -d /evs/Evs/*/DVR 2>/dev/null" | grep -v 'No such')
[ -z "$SRCS" ] && die "Masinda /evs/Evs/*/DVR qovluqu yoxdur."

LIST=""
i=0
for d in $SRCS; do
  i=$((i+1))
  n=$(files_of "$d" | grep -c '[^ ]')
  mb=$(mb_of "$d"); [ -z "$mb" ] && mb=0
  LIST="$LIST$i|$d|$n|$mb
"
done

pick=""
if [ -n "$1" ]; then
  if [ "$1" = "hamisi" ] || [ "$1" = "all" ]; then
    pick=$SRCS
  else
    for line in $LIST; do
      case "$line" in
        *"|"*/"$1"/DVR"|"*) pick="$pick $(echo "$line" | cut -d'|' -f2)" ;;
      esac
    done
    [ -z "$pick" ] && die "'$1' adli qovluq yoxdur."
  fi
else
  echo
  echo "Masindaki video qovluqlari:"
  for line in $LIST; do
    echo "  $(echo "$line" | cut -d'|' -f1)) $(echo "$line" | cut -d'|' -f2 | sed 's#^/evs/Evs/##')  -  $(echo "$line" | cut -d'|' -f3) fayl, $(echo "$line" | cut -d'|' -f4) MB"
  done
  echo "  a) hamisi"
  echo
  printf "Secim (nomre; bir nece nomre bosluqla; ve ya a): "
  read -r sel
  [ -z "$sel" ] && die "Secim edilmedi."
  case "$sel" in
    a|A|all|hamisi) pick=$SRCS ;;
    *)
      for s in $sel; do
        for line in $LIST; do
          [ "$(echo "$line" | cut -d'|' -f1)" = "$s" ] && pick="$pick $(echo "$line" | cut -d'|' -f2)"
        done
      done ;;
  esac
  [ -z "$pick" ] && die "Duzgun secim edilmedi."
fi

# ---------- 4. cekme ----------
for d in $pick; do
  name=$(echo "$d" | awk -F/ '{print $(NF-1)}')
  dst=$OUT/$name
  mkdir -p "$dst"
  total=0
  for f in $(files_of "$d"); do total=$((total+1)); done
  say "=== $name: $total fayl -> $dst ==="
  n=0; ok=0; skip=0; bad=0
  for f in $(files_of "$d"); do
    n=$((n+1))
    sz=$(rsize "$d/$f")
    if [ -z "$sz" ]; then say "[$n/$total] XETA $f (olcu oxunmadi)"; bad=$((bad+1)); continue; fi
    if [ -f "$dst/$f" ] && [ "$(stat -c %s "$dst/$f")" = "$sz" ]; then
      skip=$((skip+1)); continue
    fi
    if [ "$(freekb)" -lt $((sz/1024 + 200)) ]; then
      die "Telefonda yer qalmadi ($name/$f). Bos yer lazimdir: $((sz/1048576)) MB."
    fi
    timeout 900 adb -s "$CAR" exec-out cat "$d/$f" > "$dst/$f.part" 2>/dev/null
    got=$(stat -c %s "$dst/$f.part" 2>/dev/null)
    if [ "$got" = "$sz" ]; then
      mv -f "$dst/$f.part" "$dst/$f"
      ok=$((ok+1)); say "[$n/$total] OK $f ($((sz/1048576)) MB)"
    else
      rm -f "$dst/$f.part"
      bad=$((bad+1)); say "[$n/$total] XETA $f ($got/$sz bayt)"
    fi
  done
  say "=== $name bitdi: yeni=$ok atlanan=$skip xeta=$bad ==="
done

say "Hazir. Qovluq: $OUT"
say "Jurnal: $LOG"
