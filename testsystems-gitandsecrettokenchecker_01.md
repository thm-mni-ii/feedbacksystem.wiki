### GIT und Secrettoken Checker


Möchte man den GIT Checker und den Secrettoken Checker hinter einander anwenden, dann muss beachtet werden, dass aktuell der Secrettoken Checker erwartet, dass sich in dem geclonten Repository von dem GIT Checker eine Datei `submission.txt` im root Verzeichnis befindet. (*Nimmt man den Ordnernamen dieser Datei hat man Zugriff auf das ganze Repo*).

Die Konfiguration für den `Secrettoken Checker` ist identisch, ob man direkt Abgaben einspielt oder diese von einem GIT Repo lädt. Siehe also für die Konfiguration der einzelnen Checker: [[GIT Checker|testsystems/gitchecker_01]] und
[[Secrettoken Checker|testsystems/secrettokenchecker_01]].




Wir legen nun also eine Aufgabe an, wo es zwei Testsysteme gibt. Ein weiteres Testsystem wird mit Klick auf `Weiteres Testystem hinzufügen` hinzugefügt.

![alt text](images/wiki_doc_c-task_twochecker.png "Aufgaben - zwei Testsysteme") 

Wie im Bild zusehen laden wir alle Testkonfigurationen hoch und klicken dann auf speichern.

Nun geben wir ein Git Repo an, welches so eine "submission.txt" Datei besitzt. 

![alt text](images/wiki_doc_ctask_2c_submit.png "Abgabe - zwei Testsysteme") 

Wir sehen nun, die Antwort ist je nach Testsystem augeteilt und kann leicht eingesehen werden. Bestanden ist natürlich nur, wenn alles bestanden wurde.

![alt text](images/wiki_doc_ctask_2c_fed1.png "Feedback - zwei Testsysteme") 

![alt text](images/wiki_doc_ctask_2c_fed2.png "Feedback - zwei Testsysteme") 

