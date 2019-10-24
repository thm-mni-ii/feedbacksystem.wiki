#!/bin/bash

usershortname=$1 # CAS ID, i.e. abxx00
userinputfile=$2 # Pfad zu der abgegebenen Datei
infoflag=$3 # falls mit 'info' gesetzt, wird erwartet, dass eine Aufgabenstellung generiert wird.

# globale Variable
$TESTFILE_PATH # Pfad zu testfile
content=$(cat $2) # Lades des Inhalts der Datei
token=$(echo -n $content | tr '[:upper:]' '[:lower:]') # parsen den Inhalts

md5name=$(echo -n ${usershortname} | md5sum | awk '{print $1}') # Berechnen was die Lösung gewesen wäre

# generiere eine Aufgabenstellung, falls das gefordert wird
if [ "$infoflag" == "info" ]
then
    echo "Das ist eine Beispielaufgabe - gebe den MD5 String deines Benutzernames an (CAS Kennung)"
else
    if [ "$token" == "$md5name" ]  # Nun kann man testen ob die Abgabe richtig war und evt
    then
        echo correct: token and md5 hash are identical
        exit 0
    else
        echo fault: token and md5 hash are not identical
      exit 1 
    fi
fi
