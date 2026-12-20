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
# Wächter (03.12.2026, Prüferbefund): Französisch muss dieselben Google-Kernsätze tragen.
for muss in "Google Ireland Limited" "Google Play Developer API" "obfuscatedAccountId" \
            "3.7 Liste des remboursements" "13 mois après la dernière modification" \
            "vérification quotidienne" "Rien ne quitte l’appareil" "âgées de 18 ans" \
            "accès réviseur pour l’examen de l’app par Google"; do
  grep -q "$muss" fr/index.html || { echo "FEHLER: fr/index.html nennt '$muss' nicht"; fehler=1; }
done
# Wächter (03.12.2026): Nutzungszähler je Apple-Kauf (appleVerbrauch.ts) muss in DE und FR stehen,
# inklusive "keine Nutzungsangaben an Apple ohne Einwilligung".
for muss in "3.8 Nutzungszähler je Apple-Kauf" "13 Monate nach der letzten Nutzung" \
            "Darum senden wir Apple keine Nutzungsangaben" "Erstattungsliste und den Nutzungszähler aus 3.8"; do
  grep -q "$muss" index.html || { echo "FEHLER: index.html nennt '$muss' nicht"; fehler=1; }
done
for muss in "3.8 Compteur d’utilisation par achat Apple" "13 mois après la dernière utilisation" \
            "nous n’envoyons à Apple aucune" "compteur d’utilisation décrit en 3.8"; do
  grep -q "$muss" fr/index.html || { echo "FEHLER: fr/index.html nennt '$muss' nicht"; fehler=1; }
done
grep -q "tägliche" index.html || { echo "FEHLER: index.html nennt die tägliche Löschprüfung nicht"; fehler=1; }
grep -q "ab 18 Jahren" index.html || { echo "FEHLER: index.html nennt das Mindestalter 18 nicht"; fehler=1; }
grep -q "Prüfer-Zugang für Googles App-Prüfung" index.html || { echo "FEHLER: index.html nennt den Prüfer-Zugang nicht"; fehler=1; }
# Veraltete Aussagen dürfen nicht zurückkommen (Cache-Zeit, Mindestalter 16 laut Play-Formular 18+).
for verboten in "längstens zehn Minuten" "längstens fünf Minuten" "16 Jahren" "16 ans" "cinq minutes"; do
  for f in index.html fr/index.html; do
    grep -q "$verboten" "$f" && { echo "FEHLER: '$verboten' steht noch in $f"; fehler=1; }
  done
done
# Wächter (20.12.2026): Ab 1.0.15 fragen App und Tastatur beim Öffnen nach einem Update.
grep -q "ob ein Update" index.html || { echo "FEHLER: index.html nennt die Update-Abfrage nicht"; fehler=1; }
grep -q "Vérification des mises à jour" fr/index.html || { echo "FEHLER: fr/index.html nennt die Update-Abfrage nicht"; fehler=1; }
# Keine Gedankenstriche (Lucas, Regel 6).
for f in index.html fr/index.html; do
  grep -q "[–—]" "$f" && { echo "FEHLER: Gedankenstrich in $f"; fehler=1; }
done
[ $fehler = 0 ] && echo "ok: Adresse, Google Play DE und FR, Alter 18, keine Gedankenstriche"
exit $fehler
