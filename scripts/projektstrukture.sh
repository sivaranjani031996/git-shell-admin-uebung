#!/bin/bash

echo "=============================="
echo "     Projektstruktur"
echo "=============================="

read -p "Bitte Projektnamen eingeben: " projekt

if [ -z "$projekt" ]; then
    echo "Fehler: Es wurde kein Projektname eingegeben."
    exit 1
fi

if [ -e "$projekt" ]; then
    echo "Fehler: Der Projektordner '$projekt' existiert bereits."
    exit 1
fi

mkdir -p "$projekt/docs"
mkdir -p "$projekt/logs"
mkdir -p "$projekt/backup"

echo "Projekt: $projekt" > "$projekt/info.txt"
echo "Projekt wurde erfolgreich erstellt." >> "$projekt/info.txt"

echo ""
echo "Projektstruktur wurde erfolgreich erstellt."
echo "Projektordner: $projekt"
echo ""

ls -R "$projekt"
