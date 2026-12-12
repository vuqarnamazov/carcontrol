# >>> CarControl avto-start >>>
# Termux Samsung "Rejimy i procedury" ile (masin Bluetooth-u qosulanda) acilir.
# Yeni sessiyada gozcu ise dusur; masin sonende sessiya ozu baglanir.
# Dayandirmaq ucun: Ctrl+C (sonra Termux adi kimi isleyir).
if [ -z "$CC_AUTO" ] && [ -f "$HOME/watch.sh" ] && ! pgrep -f "home/watch.sh" >/dev/null 2>&1; then
  export CC_AUTO=1
  echo "CarControl gozcusu basladi. Dayandirmaq: Ctrl+C"
  sh "$HOME/watch.sh" 2>&1 | tee -a "$HOME/watch.log"
  [ "${PIPESTATUS[0]:-1}" = "0" ] && exit
fi
# <<< CarControl avto-start <<<
