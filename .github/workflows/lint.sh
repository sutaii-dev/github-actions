#!/bin/bash

# Schauen, ob ich eine Datei angegeben habe
if [ -z "$1" ]; then
    echo "Nutzung: $0 <datei.java>"
    exit 1
fi

DATEI=$1

# Zeilen zählen
ZEILEN=$(wc -l < "$DATEI")

# Methoden zählen: Zeilen mit public/private/protected, Typ, Name und einer Klammer
# Konstruktoren haben keinen Typ, die zählen nicht
METHODEN=$(grep -E '(public|private|protected)( static)? +[A-Za-z0-9_<>]+ +[A-Za-z0-9_]+ *\(' "$DATEI" | wc -l)

# System.out.println zählen
PRINTLN=$(grep -o 'System.out.println' "$DATEI" | wc -l)

# Code aufräumen, damit nichts Falsches gezählt wird:
# Kommentare weg, Texte in Anführungszeichen weg, ++ -- -> weg, negative Zahlen weg
CODE=$(grep -v '^ *[/*]' "$DATEI" | sed -e 's|//.*||' -e 's/"[^"]*"/S/g' -e 's/++//g' -e 's/--//g' -e 's/->//g' -e 's/\([=(,]\) *-/\1 /g' -e 's/return *-/return /g')

# Verstöße zählen: Bei jedem Operator schauen, ob direkt davor oder danach
# ein Buchstabe, eine Zahl oder eine Klammer klebt (also kein Leerzeichen)
VERSTOESSE=0
for OP in '[=]' '[+]' '[-]' '[*]' '[/]'; do
    ANZAHL=$(echo "$CODE" | grep -oE "[A-Za-z0-9_)]$OP|$OP[A-Za-z0-9_(]" | wc -l)
    VERSTOESSE=$((VERSTOESSE + ANZAHL))
done

# Ergebnis ausgeben
echo "Zeilen: $ZEILEN"
echo "Methoden: $METHODEN"
echo "System.out.println Vorkommen: $PRINTLN"
echo "Verstöße gegen Formatierungsrichtlinie (2): $VERSTOESSE"