# Für Entwickler

## Struktur des Systems

Das Feedbacksystem ist im Prinzip ein kleines verteiltes System. 

Es gibt einen Message Broker (Kafka), über den die einzelnen Microservices miteinander kommunizieren. Das ist der Webservice (WS), und die beiden Checker Images.

Folgende Abbildung verdeutlicht das generelle Zusammenspiel

![alt text](images/wiki_dev_overview01.png "Übersicht Feedbacksystem")

Der Doppelpfeil symboliert, das darüber Nachrichten versendet werden.

In Kafka können Nachrichten (Topic + Inhalt) versendet werden und man kann sich für gewisse Topics registrieren, dass einkommende Nachrichten dann weiterverarbeitet werden.


Das Projekt wird mittels Gradle verwaltet und ist in mehrere Gradle Module unterteilt. 

````gradle
rootProject.name = 'feedbacksystem'

include 'ws'
include 'java-checker'
include 'web-gui'
include 'secrettoken-checker'
include 'sql-checker'

````
Somit befindet sich unter jedem Modul eine eigene Applikation, die später dann auch jeweils compiliert und gestartet werden müssen.


### Übersicht *ws*

Der Scala Code befindet sich unter `src/../scala/de.thm.ii.**`

Der Webservice bietet eine REST Schnittstelle an, die einzelnen Routen sind je nach Entität in dem `controller` package. Die Controller beginnen jeweils mit dem Haupteinstiegspunkt der REST Route.

Die `CourseController.scala` beginnt dann mit
````Java
@RequestMapping(path = Array("/api/v1/courses"))
````

Der `HomeController.scala` beinhaltet die Konfiguration, dass außer der Rest Schnittstelle ansonsten die Angular Webanwendung geladen wird.

Unter `services` sind dann passend zu den Datenbankentitäten / Tabellen Getters und Setters verfügbar.

### Übersicht *secrettoken Checker*

Der Scala Code befindet sich bei diesem Modul entsprechend auch unter `src/../scala/de.thm.ii.**`. Dort sollten unter dem Package `checker` alle Checker implementierungen sein, jeweils pro Checker eine Klasse/Objekt-Datei.

Die Klasse `SecretTokenChecker` beinhaltet das Hauptprogramm, welches auch die Kafka Kommunikation abwickelt, dort werden die einzelnen Anfragen an die Testsystems weitergeleitet.


### Übersicht *sql Checker*

Der SQL Checker ist in einem seperaten Modul. Dieses Modul beinhaltet im Prinzip eine Main Klasse `SQLChecker`, die die Kafka Kommunikation abwickelt. Der `SQLTask` testen die Abgaben durch (Testdatenbank erstellen, Query ausführen und Resultate überprüfen).


### Starten der Applikation mit Gradle

Wie schon erwähnt ist das Projekt mittels Gradle Module organisiert. Vom Root Verzeichnis aus ist folgendes zu tun

Starten des WS:
`cd ws && ./gradlew ws:run `

Starten des Secrettokencheckers:
`cd secrettoken-checker && ../gradlew run`

Starten des SQL Checkers:
`cd sql-checker && ../gradlew run`

## Erstellung eines Checkers

### Codesytle (ToDO)

### Hello World Checker (Anleitung eines eigenen Checkers)

Der *Secrettokenchecker* ist ein Anwendung, die mehrere Testsysteme beinhaltet. Daher werden wir basierend auf dem Modul "Secrettokenchecker", eine eigenen Beispiel Checker schreiben.

Wir wollen ein `Hello World` Checker schreiben. Was der können soll, ist ganz einfach. Der Dozent kann eine Konfigurationsdatei hochladen, die den Text enthält, der mit der Studentenabgabe verglichen wird. Bei Übereinstmmung ist die Aufgabe bestanden.

Wir legen eine neue Klasse `HelloworldCheckExec` unter: `../scala/de.thm.ii.**/checker`

![alt text](images/wiki_dev_hllwrl_01_class.png "Anlegen Klasse")

mit folgendem Inhalt an:

````Scala
package de.thm.ii.submissioncheck.checker
import de.thm.ii.submissioncheck.SecretTokenChecker.{logger}
/**
  * Hello World Checker Class is an example
  * @param compile_production flagg which compiles the path corresponding if app runs in docker or not
  */
class HelloworldCheckExec(override val compile_production: Boolean) extends BaseChecker(compile_production) {
  /** the unique identification of a checker, will extended to "helloworldchecker" */
  override val checkername = "helloworld"
  /** define which configuration files the checker need - to be overwritten */
  override val configFiles: List[String] = List("configfile")

  /**
    * perform a check of request, will be executed after processing the kafka message
    * @param taskid submissions task id
    * @param submissionid submitted submission id
    * @param submittedFilePath path of submitted file (if zip or something, it is also a "file"
    * @param isInfo execute info procedure for given task
    * @param use_extern include an existing file, from previous checks
    * @return check succeeded, output string, exitcode
    */
  override def exec(taskid: String, submissionid: String, submittedFilePath: String, isInfo: Boolean, use_extern: Boolean): (Boolean, String, Int) = {
    var (baseFilePath, configfiles) = loadCheckerConfig(taskid)
    val docentsContent = scala.io.Source.fromFile(configfiles(0).toString).mkString
    val usersContent = scala.io.Source.fromFile(submittedFilePath).mkString
    logger.warning(usersContent)
    val success = (docentsContent.trim == usersContent.trim)
    val output = s"The ${checkername} checker results: ${success}"
    val exitcode = 0
    (success, output, exitcode)
  }

}



````


In `SecretTokenChecker.scala` registrieren wir die Mesage Handler

Zu nächste Klasse instanzieren

````Scala
val helloworldCheckExec = new HelloworldCheckExec(compile_production)
````

Dann die Handler registrieren
````Scala
private val control_helloworldchecker = Consumer
    .plainSource(consumerSettings, Subscriptions.topics(helloworldCheckExec.checkerSubmissionRequestTopic))
    .toMat(Sink.foreach(helloworldCheckExec.submissionReceiver))(Keep.both)
    .mapMaterializedValue(DrainingControl.apply)
    .run()

  private val control_helloworldtaskchecker = Consumer
    .plainSource(consumerSettings, Subscriptions.topics(helloworldCheckExec.checkerTaskRequestTopic))
    .toMat(Sink.foreach(helloworldCheckExec.taskReceiver))(Keep.both)
    .mapMaterializedValue(DrainingControl.apply)
    .run()
````


Siehe auch im SourceCode unter `secrettoken-checker/src/main/scala/de/thm/ii/submissioncheck/checker/HelloworldCheckExec.scala`.

### Hinweis

Je nachdem was ein Checker können muss, bleibt es nicht ausgeschlossen, dass auch das Webfrontend angepasst werden muss. Möchte man beispielsweise einen Multiple Choice Checker ermöglichen, dann müssen auch eine diesbezügliche Eingabemöglich überhaupt da sein.

### Eigenen Checker - Kafka Anbindung

Möchte man eine beliebige Anwendung an das Feedbacksystem anschließen, um es als Checker zu benutzen, muss folgendes implementiert werden.

Jedes Testsystem hat einen eindeutigen Namen, dieser wird bei der Registrierung des Systems bei dem Webservice angeben. Diese ID muss bei allen Interaktionen von dem Webservice mit dem Testsystem konsistent verwendet werden.

Die Beschreibung verwendet das Testsystem mit der ID „sqlchecker“ als Beispiel.

Im folgenden ist eine Tabelle die erklärt auf welche Topics das Feedbacksystem anfragen sendet und auf welche es hört, wenn Antworten gesendet werden.


*Kommunikation von dem Webservice zu den Testsystemen*


| Spring Boot Webservice    |  Testsystem | 
|---|---|
|SEND|LISTEN| 
| **Topic: [testsystemID]_new_task_request**  <br> Content (JSON): <ul><li>testfile_url</li> <li>taskid</li> <li>jwt_token</li> Wird benutzt beim Anlegen und Anpassen eines Tests und schickt die Testdatei an das Testsystem. <br> *Beispiel:* <br> <small>Topic: sqlchecker_new_task_request</small> <br> Content:  ``{"jwt_token":"eyJhb...","taskid":"12",    "testfile_url":"https://localhost:/.../tasks/12/..."}``|    **Topic: [testsystemID]_new_task_request**  <br> Der *jwt_token* wird zum Herunterladen der Datei unter *testfile_url* benötigt <br><br> Beispiel:<br> <small>Topic: sqlchecker_new_task_request</small> |
|  **Topic: [testsystemID]_check_request**  <br> Content (JSON): <br> Entweder: <ul> <li>fileurl</li> <li>jwt_token</li> <li>submissionid</li> <li>submit_typ = file</li> <li>taskid</li> <li>userid</li></ul> <br> **ODER:**  <br> <ul><li>data</li> <li>submissionid</li> <li>submit_typ = data</li> <li>taskid</li>  <li>userid</li></ul>  <br> Je nach dem welcher submit_typ gewählt wurde, werden andere Parameter erwartet <br> *Beispiel:* <small>Topic: sqlchecker_check_request</small> <br> Content: `{"fileurl":"https://.../tasks/90/files/submissions...,"jwt_token":"eyJhb...","submissionid":"213","submit_typ":"file","taskid":"90","userid":"xxxx"}`|   **Topic: [testsystemID]_check_request** <br> <br> Der `jwt_token` wird zum Herunterladen der Datei unter `fileurl` benötigt. Wird nur ein String (`data`) gesendet, ist ein Herunterladen natürlich nicht notwendig. Diese Kafka Nachricht triggert den Test-Prozess, der am Ende eine Kafka Nachricht mit dem Ergebnis des Tests auslöst. <br> *Beispiel:* <br> <small>Topic: sqlchecker_check_request <small> |


*Kommunikation vom Testsystem zu dem Webservice*

| Spring Boot Webservice    |  Testsystem | 
|---|---|
|SEND|LISTEN| 
| **Topic: [testsystemID]_new_task_answer** <br> Content (JSON): <br> <ul> <li>accept (true, false)</li> <li>error (etwaige Fehlermeldung)</li>  <li>taskid</li> </ul> <br> *Beispiel:* <br> <small>Topic: sqlchecker_check_answer</small> <br> Content: <br> ` {"accept:false,"error":"Please provide a file called db.sql”,"taskid":90}` <br> | **Topic: [testsystemID]_new_task_answer**  <br> Der Webservice speichert die Info zu der entsprechenden Aufgabe in die Datenbank. <br> |
| **Topic: [testsystemID]_check_answer** <br>
Content (JSON):  <br> <ul><li>passed (0=fail,1=passed)</li> <li>userid</li><li>taskid</li><li>submissionid</li> <li>data (Fehlermeldungen, Infos)</li><li>exitcode</li></ul> <br> Nachdem eine Abgabe ausgewertet wurde, wird das Ergebnis an den Webservice zurückgeschickt. <br> <small>Beispiel: </small> <br> <small>Topic: sqlchecker_check_answer</small><br> <small> Content:</small> `{ "exitcode":0, "userid":55, "taskid":90, "submissionid":1034 }` |  **Topic: [testsystemID]_check_answer** <br> Die Auswertung des Testsystems wird in der verbundenen Datenbank hinterlegt und dem Anwender per Webseite Sichtbar gemacht.|  


### Einfacher Python Checker (TODO)

Einen Checker mit Python bauen


## Lokales Arbeiten am System
Als Entwicklungsumgebung eignet sich für das Projekt am besten Jetbrains Intellij. Durch
gute Einbindung von Scala und Gradle lässt sich das Projekt einfach einrichten. Auf der
Startseite wählt man bei dem zu öffnenden Projekt den Gitlink dieses Repositories und Intellij
kümmert sich automatisch um das herunterladen und indexieren der Dateien.

Damit jetzt an einem bestimmten Systemteil entwickelt werden kann, wird dieser am besten aus dem Dockerumfeld
entfernt behandelt und Referenzen im Code müssen dementsprechend angepasst werden.
Die Anderen Services werden mit einem Aufruf von "docker-compose up -d" zum laufen gebracht.

Weil die essenziellen Codeteile sich aus dem Frontend und dem Webservice(ws) zusammensetzen werde ich im
folgenden beschreiben, wie man an diesen Teilen arbeiten kann.

Derzeit befinden sich im Frontend zwei Referenzen welche die Anbindung an das Backend darstellen.
Um das lokale Arbeiten zu ermöglichen, ist ein hinzufügen des "httpInterceptorProvider" notwendig.
Unter dem Pfad "feedbacksystem/web-gui/src/app/app.module.ts" findet sich die Datei, welche Angular Module verwaltet.
Damit eine Portweiterleitung auf localhost:8080 erfolgen kann muss Zeile 215 entsprechend mit "providers: [CookieService],[httpInterceptorProviders]" ersetzt werden.

Die Zweite Referenz bezieht sich auf den Endpunkt des Websockets für die Konferenz Services.
Die Datei befindet sich unter "feedbacksystem/web-gui/src/app/service/classroom.service.ts". In Zeile
76 muss die Domain "https://feedback.mni.thm.de/websocket" mit "https://localhost:8080/websocket" ersetzt werden.

### Arbeiten am Frontend
Um ein Neustarten des Webservices bei arbeiten am Frontend zu verhindern, bietet Angular die Möglichkeit
mit einem Webservice ein automatisches aktualisieren der Seite im Browser durch Änderungen an den Quelldateien an.
Um diesen Webservice zu starten muss man lediglich in der Kommandozeile zu dem Pfad "feedbacksystem/web-gui/"
navigieren und "npm start" eingeben. Die Addresse "localhost:4200" spiegelt jetzt immer ein Abbild des Quellcodes dar.
Sollte die automatische Aktualisierung ausbleiben kann das starten des Arbeitsenvironments mit sudo das Problem lösen.

## Deployment 

Die Feedback Software ist unter Docker Hub verfügbar (https://hub.docker.com/repository/docker/thmmniii/ws). Um Codeänderungen zur Verfügung zu stellen, muss einfach ein `tag` gepusht werden. Das Bauen und Veröffentlichen der Images läuft alles dann über Travis.

Möchte man beispielsweise den Tag `v0.3.13` zu einem Commit mit dem Hash `18ad02e311fa7563ee0ea88d2cc09918d5d50d4d` hinzufügen, dann nutze man folgenden Befehl:
`git tag -a v0.3.13 -m v0.3.13 18ad02e311fa7563ee0ea88d2cc09918d5d50d4d`

Um den Tag zu veröffentlichen, sodass Travis auch informiert wird, pusht man den Tag mit: 
`git push origin --tags`.


