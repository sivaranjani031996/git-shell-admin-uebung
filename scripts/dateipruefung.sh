#!/bin/bash

echo "=============================="
echo "       Datei-Prüfung"
echo "=============================="

read -p "Bitte Dateiname oder Pfad eingeben: " datei

if [ -z "$datei" ]; then
    echo "Fehler: Es wurde keine Eingabe gemacht."
elif [ -e "$datei" ]; then
    echo "Erfolg: Die Datei bzw. der Pfad existiert."
else
    echo "Fehler: Die Datei bzw. der Pfad existiert nicht."
fi
