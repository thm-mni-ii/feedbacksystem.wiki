## Features

- Live Kafka Reloader - Testsystems können live hinzugefügt werden, insofern diese laufen
- integrierte Benutzerverwaltung
- Benutzerverwaltung kann an CAS / LDAP angebunden werden
- Rollensystem: Admin, Moderator, Student; Kursspezifisch: Dozent, Tutor
- Kurs Parameter (Benutzerspezifische Daten können an Testsysteme geschickt werden)
- Dashboard aller Abgaben pro Kurs
- Kurse anlegen / verwalten
- Aufgaben anlegen / verwalten
- Testsysteme kommunizieren über einen Message Broker (Kafka)
- System läuft mittels Docker
- Nützliche Testsysteme werden schon mitgeliefert: Git-Checker, SQL-Checker, Skript-Checker (Bash, PHP), Node Checker (Mocha Tests), Plagiatchecker (nutzt sim https://manpages.ubuntu.com/manpages/trusty/man1/similarity-tester.1.html)
- Testsysteme können erwartete / gesendete vor-berechnete Daten senden, die von Tutoren verglichen werden können. Bspw bei SQL Aufgaben werden berechnete Resultsets zurückgesendet.


### Übersicht Rechte der Rollen

| Rolle    | Aufgaben abgeben | Kurs anlegen | Kurs bearbeiten | Kurs löschen | Aufgabe anlegen | Aufgabe löschen | Benutzer anlegen / löschen | Benutzer Rechte ändern | Dashboard | Dashboard Detailansicht|
|---|---|---|---|---|---|---|---|---|---|---|
|ADMIN|x|x|x|x|x|x|x|x|x|x| 
|MODERATOR|x|x|x|x|x|x|-|x|x|x| 
|DOZENT|x|-|x|-|x|x|-|-|x|x| 
|TUTOR|x|-|x|-|x|x|-|-|x|-| 
|USER / STUDENT|x|-|-|-|-|-|-|-|-|-| 