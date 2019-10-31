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


````



Hinzufügen Topic definitionen

````Scala
  private val HELLOWORLD_SYSTEMIDTOPIC = "helloworld"
  private val HELLOWORLD_CHECK_TOPIC = HELLOWORLD_SYSTEMIDTOPIC + LABEL_CHECK_REQUEST
  private val HELLOWORLD_TASK_TOPIC = HELLOWORLD_SYSTEMIDTOPIC + LABEL_TASK_REQUEST
  /** provides a Label for helloworld*/
  val HELLOWORLD_CHECK_ANSWER_TOPIC = HELLOWORLD_SYSTEMIDTOPIC + LABEL_CHECK_ANSWER
  /** provides a Label for task answer of helloworld*/
  val HELLOWORLD_TASK_ANSWER_TOPIC = HELLOWORLD_SYSTEMIDTOPIC + LABEL_TASK_ANSWER
````


--> Als ZIP runterladen

### Hinweis

Je nachdem was ein Checker können muss, bleibt es nicht ausgeschlossen, dass auch das Webfrontend angepasst werden muss. Möchte man beispielsweise einen Multiple Choice Checker ermöglichen, dann müssen auch eine diesbezügliche Eingabemöglich überhaupt da sein.


### Advances

Einen Checker mit Python bauen

## Deployment 


