#!/bin/zsh
# Wächter: Impressum-Adresse muss stimmen (Obernburg am Main = 63785).
fehler=0
for f in index.html fr/index.html; do
  grep -q "63795" "$f" && { echo "FEHLER: falsche PLZ 63795 in $f"; fehler=1; }
  n=$(grep -c "63785 Obernburg am Main" "$f")
  [ "$n" -ge 2 ] || { echo "FEHLER: $f hat nur $n Mal '63785 Obernburg am Main' (erwartet 2)"; fehler=1; }
done
[ $fehler = 0 ] && echo "ok: Adresse stimmt"
exit $fehler
