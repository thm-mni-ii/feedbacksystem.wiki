# Installation

Das *Feedbacksystem* besteht aus mehreren Applikationen, welche alle in Scala geschrieben sind. Das GIT Repo könnt im Prinzip ausgecheckt werden und mit hilfe von Gradle alle Applikationen gebaut und gestartet werden. Siehe dazu den Abschnitt "Starten der Applikation mit Gradle". Die ist im Allgemeinen ein etwas langwieriger Prozess. 

Daher werden für die einzelnen Docker Images angeboten, die nun kurz vorgestellt werden. Es folgt dann eine Beispiel Konfiguration mit einer `docker-compose` Datei, da die einzelnen Images zum Teil mehrere Variablen benötien.






## Übersicht Docker Images

Gehostet unter: https://cloud.docker.com/u/thmmniii

* **http** - Webservice: Beinhaltet das Web Front- und Backend inklusive REST API
* **sqlchecker** - SQL Datenbank Checker: Kommuniziert mit **ws** über Kafka und testen SQL Aufgaben
* **master-runner** - Applikation enthält Testsysteme: Bash-, SQL-Checker Kommuniziert mit **http** über http(s) und testen passende Abgaben
* **bashenv** - Bash Image: bash und php Interpreter für Skript Checker


## Starten mit Docker 

Angehängt ist hier eine Beispiel Konfiguration: 
[docker-compose.yml](examples/installation/docker-compose.yml).

Damit diese direkt mit `docker-compose up -d` gestartet werden kann, werden eine ganze Reihe an Ordnern benötigt und Daten.

[docker-config.zip](examples/docker-config.zip) kann genutz werden um dies zu vereinfachen.

Es folgt nun aber eine Erklärung welche Konfigurationen alle unter Umständen gemacht werden müssen.

### Konfiguration von den Docker Images

Zunächst sollte man die [docker-config.zip](examples/docker-config.zip) entpackend, welche die grundlegende Ordnerstruktur beinhaltet.

#### Konfiguration von *http*

Das Image beinhaltet eine Spring Boot Webanwendung. Diese wird über die `config/env/http.env` Datei konfiguriert, dort werden u.a. Datenbankverbindungen und die Zugangs-Daten der verwendeten Konferenzdienste konfiguriert.


**Hinweise:**
* `JWT_SECRET` sollte aus Sicherheitsgründen immer auf einen sicheren zufälligen Wert gesetzt werden. Auch ist es empfollen 
* Die `SERVER_HOST` variable muss prinzipiel immer angepasst werden auf die URL, unter der das Feedbacksystem laufen soll
* `MYSQL_PASSWORD` sollte geändert und auf den selben Wert wie in `mysql1.env` gesetzt werden
* Die Variablen in `BBB` müssen geändert werden soll das Konferenz-Feature verwendet werden.

#### Konfiguration von *master-runner*

Diese wird über die `config/env/master-runner.env` konfiguriert, dort werden u.a. Datenbankverbindungen für den SQL-Checker konfiguriert.

**Hinweise:**
* `SQL_SERVER_PASSWORD` sollte geändert und auf den selben Wert wie in `mysql2.env` gesetzt werden

#### Konfiguration von des Reverse-Proxy

Bei der Installation des FBS wird empfohlen Nginx als Reverse-Proxy zur verwenden.

Dieser wird über die `config/nginx/nginx.conf` konfiguriert.

Dort muss `server_name` auf den Hostname der verwendet werden soll gesetzt werden.

##### Ändern der SSL-Certifikate

Für den Produktiv Einsatz ist es notwendig das Zertifikat und den Schlüssel in 'config/nginx-ssl'. Durch ein gültiges Zertifikat und dazugehörigen Schlüssel zu ersetzen.

**Wichtig:** Die Zertifikats-Datei sollte die gesamte Zertifikats-Kette (bis auf die Root-CA) beinhalten, sonst kommt es von einigen Client-Systemen aus zu Verbindungsproblemen!
