# CarControl: Termux acilan kimi masina emr versin.
# Bu bloku ~/.bashrc faylinin sonuna elave et:
#
#   cat >> ~/.bashrc << 'SON'
#   # >>> carcontrol >>>
#   if [ -f "$HOME/acilis.sh" ]; then
#     ( sh "$HOME/acilis.sh" >>"$HOME/acilis.log" 2>&1 & )
#   fi
#   # <<< carcontrol <<<
#   SON
#
# Sonra Termux-u baglayib yeniden ac. Jurnal: ~/acilis.log

if [ -f "$HOME/acilis.sh" ]; then
  ( sh "$HOME/acilis.sh" >>"$HOME/acilis.log" 2>&1 & )
fi
