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

Damit diese direkt mit `docker-compose up -d` gestartet werden kann, werden eine ganze Reihe an Ordnern benötigt, die alle in die Docker Container gemounted werden.
Die Docker Compose Datei enthält Kommentare, die Erklären für was welche Einstellung nötig ist.

Die verlinkte Ordnerstrucktur mit fertig konfigurierten `.yaml` Dateien für die Scala Applikationen kann benutzt werden um direkt zu starten [docker-config.zip](examples/docker-config.zip).

Es folgt nun aber eine Erklärung welche Konfigurationen alle unter Umständen gemacht werden müssen.

### Konfiguration von den Docker Images

Zunächst sollte man sich eine Ordnerstruktur erstellen um die Daten aus den Docker Container zu auch nach Beenden noch zu haben. Mit folgendem `Linux` Befehl werden diese Ordner alle auf einmal erstellt.

````bash
mkdir -p docker-config/secrettoken-checker/upload-dir; cd docker-config; mkdir -p sql-checker/upload-dir kafka1 mysql{1,2} zoo1 ws/zip-dir; cd ws; mkdir upload-dir markdown; cd ../..;

````

#### Konfiguration von *ws*

Das Image beinhaltet eine Spring Boot Webanwendung. Diese erwartet eine Konfigurationsdatei `application.properties`, dort werden u.a. Datenbankverbindungen und das SSL Zertifikat konfiguriert. Die oben angegebene Datei ist schon für die Docker Composition eingerichtet, da die korrekten hostnamen angegeben wurden.

*Hinweis:* Die Zeile `cas.client-host-url` muss prinzipiel immer angepasst werden auf die URL, unter der das Feedbacksystem laufen soll

Falls ein anderer CAS und LDAP Server verwendet wird, müssen folgende Zeilen entsprechend angepasst werden. 
````yaml
# CAS Configuration
cas.server-url-prefix: https://cas.thm.de/cas/
cas.server-login-url: https://cas.thm.de/cas/login
cas.client-host-url: https://feedback.mni.thm.de/
cas.validation-type: CAS3

# Use this option if you want to enable LDAP Authentification. It also is used to retreive more data than from CAS
ldap.basedn: dc=fh-giessen-friedberg,dc=de
ldap.url: ldaps://ldap.fh-giessen.de 
````

Es ist außerdem erforderlich ein gültiges *p12 Keystone Zertifikat* anzugeben. Folgende Zeile müssen entsprechend angepasst werden. Die `server.ssl.key-store` option verweist auf den Pfad **in** dem Docker Image. Daher wird auch in der Compose Datei das Zertifikat gemountet. Das kann beliebig gemacht werden.

````yaml
server.ssl.key-store: file:/usr/local/appconfig/cert.p12
server.ssl.key-store-password: "superpassword" # Das zugehörige Password angeben
````

#### Konfiguration von *sqlchecker* und *secrettokenchecker*

Die beiden Images beinhalten eine Scala Anwendung. Diese erwarten eine Konfigurationsdatei `application.conf`, dort werden u.a. Datenbankverbindungen und der Kafka Server angegeben.

Es muss zunächst dort nichts angepasst werden, diese müssen den Images aber angeben werden.


Für den `secrettokenchecker` wird ein gültiger Private and Public RSA Key benötigt. Das Docker Image entählt immer selbstgenerierte Schlüssel. Der Public Key kann über folgenden Befehl herausgefunden werden.

````bash
 docker exec -it <Container ID> cat /root/.ssh/id_rsa.pub
````

Um sich Neukonfigurationen zu ersparen können auch eigene Schlüssel gemountet werden, wobei der *private key* die Berechtigung 400 haben muss. Ein Beispiel ist auch in dem Config Ordner angegeben.

**WICHITG** Der priavte key sollte bald möglichst ausgetauscht werden

#### Gitlab Zugriff 

Das Docker Image `Secrettokenchecker` beinhaltet auch noch den GIT Checker. Dieser hat einen öffentlichen ssh Schlüssel, der dann in einen geigneten GITlab Account eingefügt werden muss. Den Schlüssel und mehr Informationen dazu unter: https://hub.docker.com/r/bees4ever/docker-git-ssh.
