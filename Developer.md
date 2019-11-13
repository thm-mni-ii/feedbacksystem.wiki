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

### Codesytle

#### TODO TODO TODO TODO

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


### Advances (TODO)

Einen Checker mit Python bauen

## Deployment 

Die Feedback Software ist unter Docker Hub verfügbar (https://hub.docker.com/repository/docker/thmmniii/ws). Um Codeänderungen zur Verfügung zu stellen, muss einfach ein `tag` gepusht werden. Das Bauen und Veröffentlichen der Images läuft alles dann über Travis.

Möchte man beispielsweise den Tag `v0.3.13` zu einem Commit mit dem Hash `18ad02e311fa7563ee0ea88d2cc09918d5d50d4d` hinzufügen, dann nutze man folgenden Befehl:
`git tag -a v0.3.13 -m v0.3.13 18ad02e311fa7563ee0ea88d2cc09918d5d50d4d`

Um den Tag zu veröffentlichen, sodass Travis auch informiert wird, pusht man den Tag mit: 
`git push origin --tags`.


