#!/bin/zsh
# Wächter: Impressum-Adresse muss stimmen (Obernburg am Main = 63785).
fehler=0
for f in index.html fr/index.html; do
  grep -q "63795" "$f" && { echo "FEHLER: falsche PLZ 63795 in $f"; fehler=1; }
  n=$(grep -c "63785 Obernburg am Main" "$f")
  [ "$n" -ge 2 ] || { echo "FEHLER: $f hat nur $n Mal '63785 Obernburg am Main' (erwartet 2)"; fehler=1; }
done
# Wächter (03.12.2026): Android ist im Play Store, die Erklärung muss Google nennen
# (Google gleicht sie mit den Datensicherheits-Angaben ab).
for muss in "Google Ireland Limited" "Google Play Developer API" "obfuscatedAccountId" \
            "3.7 Erstattungsliste" "13 Monate nach der letzten Änderung" "Dabei verlässt nichts das Gerät"; do
  grep -q "$muss" index.html || { echo "FEHLER: index.html nennt '$muss' nicht"; fehler=1; }
done
# Keine Gedankenstriche (Lucas, Regel 6).
for f in index.html fr/index.html; do
  grep -q "[–—]" "$f" && { echo "FEHLER: Gedankenstrich in $f"; fehler=1; }
done
[ $fehler = 0 ] && echo "ok: Adresse, Google Play, keine Gedankenstriche"
exit $fehler
