# Installation

Das *Feedbacksystem* besteht aus mehreren Applikationen, welche alle in Scala geschrieben sind. Das GIT Repo könnt im Prinzip ausgecheckt werden und mit hilfe von Gradle alle Applikationen gebaut und gestartet werden. Siehe dazu den Abschnitt "Starten der Applikation mit Gradle". Die ist im Allgemeinen ein etwas langwieriger Prozess. 

Daher werden für die einzelnen Docker Images angeboten, die nun kurz vorgestellt werden. Es folgt dann eine Beispiel Konfiguration mit einer `docker-compose` Datei, da die einzelnen Images zum Teil mehrere Variablen benötien.


## Übersicht Docker Images

Gehostet unter: https://cloud.docker.com/u/thmmniii/repository/list

* **ws** - Webservice: Beinhaltet das Web Front- und Backend inklusive REST API
* **sqlchecker** - SQL Datenbank Checker: Kommuniziert mit **ws** über Kafka und testen SQL Aufgaben
* **secrettokenchecker** - (veralteter Name) Applikation enthält mehrere Checker / Testsysteme: GIT Checker, Node Checker, Skript Checker, ABAP Checker Kommuniziert mit **ws** über Kafka und testen passende Abgaben
* **nodeenv** - Node Image: Erweitertes Node Image mit MochaJS installation und angepassten Reporter
* **bashenv** - Bash Image: bash und php Interpreter für Skript Checker


## Starten mit Docker 

[docker-compose.yml](examples/docker-compose.yml).

Need a folder `docker-config` next to the `docker-compose.yml` file with following supfolder:

````bash
mkdir -p docker-config/secrettoken-checker/upload-dir docker-config/sql-checker/upload-dir docker-config/ws/upload-dir docker-config/ws/zip-dir docker-config/ws/markdown; cd docker-config; mkdir -p kafka1 mysql{1,2} zoo1; cd ..;

````

Erklären DOCKER Compose


 Zertifikat unter `./docker-config/ws/cert.p12`


# Konfiguration

LDAP und CAS in yaml, wie geh das, was zu beachten ist

Zertifikat verknüpfen


GITLAB Zugriff einrichten fü den entsprechenden Checker --> bzw was ist der öffentliche Schlüssel von meinem DOCKER??!!




## Starten der Applikation mit Gradle