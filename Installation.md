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

Angehängt ist hier eine Beispiel Konfiguration: 
[docker-compose.yml](examples/docker-compose.yml).

Damit diese direkt mit `docker-compose up -d` gestartet werden kann, werden eine ganze Reihe an Ordnern benötift, die alle in die Docker Container gemounted werden.
Die Docker Compose Datei enthält Kommentare, die Erklären für was welche Einstellung nötig ist.

<!--Es wird ein Ordner `docker-config` im gleichen Verzeichnis wie die `docker-compose.yml` Datei mit folgenden Unterordnern benötigt:

* docker-config/secrettoken-checker/upload-dir
* docker-config/sql-checker/upload-dir
* docker-config/ws/upload-dir
* docker-config/ws/zip-dir
* docker-config/ws/markdown
* docker-config/kafka1
* docker-config/zoo1
* docker-config/mysql1
* docker-config/mysql2-->

Mit folgendem `Linux` Befehl werden diese Ordner alle auf einmal erstellt.

````bash
mkdir -p docker-config/secrettoken-checker/upload-dir; cd docker-config; mkdir -p sql-checker/upload-dir kafka1 mysql{1,2} zoo1 ws/zip-dir; cd ws; mkdir upload-dir markdown; cd ../..;

````

Es kann auch die Beispiel Ordnerstrucktur mit fertig konfigurierten `.yaml` Dateien für die Scala Applikationen benutzt werden: [docker-config.zip](examples/docker-config.zip).


Es werden aber auch noch weitere Konfigurationsdateien benötigt, um die Beispiel `docker-compose.yml` Datei zum Laufen zu bringen.

- eine p12 Keystone Zertifikat, benennung egal, muss aber in die `application.config` eingetragen des Webservices werden


- ./docker-config/ws/cert.p12:/usr/local/appconfig/cert.p12
- ./docker-config/sqlchecker/application.conf
- ./docker-config/ws/application.properties:/usr/local/appconfig/application.properties
- ./docker-config/secrettoken/application.conf:/usr/local/appconfig/application.config

Erklären DOCKER Compose


 Zertifikat unter `./docker-config/ws/cert.p12`


# Konfiguration

LDAP und CAS in yaml, wie geh das, was zu beachten ist

Zertifikat verknüpfen


GITLAB Zugriff einrichten fü den entsprechenden Checker --> bzw was ist der öffentliche Schlüssel von meinem DOCKER??!!




## Starten der Applikation mit Gradle