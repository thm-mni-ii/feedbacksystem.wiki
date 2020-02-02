### Gitlab Checker

Möchte man Studenten ermöglichen, dass gitlab Repos abgegeben und diese Repos dann entsprechend vom Testsystem verarbeitet werden können, dann ist der GIT Checker dafür geeignet.

Dieser wird auch gerne in Kombination mit anderen Testsystemen verwendet. Daher wird in diesem Beispiel gleich auch noch der Secrettoken Checker nachgeschaltet.

Um den GIT Checker zu konfigurieren, wird mindestens die `structurecheck` benötigt (Syntax wie .gitignore Datei), da das  Testsystem auch noch testet ob gewisse Daten vorhanden sind oder auch explizit nicht vorhanden sind (Bspw `.idea` Ordner).

Die Datei sieht folgendermaßen aus:
````
.gitignore
README.md
!.idea 
````


Nun kann man den GIT Checker auch optional mit der Datei `config.json` konfigurieren, damit er einen API Zugriff auf GITLab bekommt. Das Feld `docents` wird benötigt, wenn der GIT Checker auch noch überprüfen soll, dass gewünschte Personen Zugriff auf das Repo haben.

Diese Datei sieht so aus:
````JSON
{
    "base_url": "https://git.thm.de/api/v4/projects/",
    //"docents": ["User Name"] (optinal)
}
````

Der `API_TOKEN` für GITLAB wird über die `globalen Einstellungen` an das Testsystem hinzugefügt, siehe [[Benutzeranleitung (Abschnitt Globale Einstellungen)|benutzeranleitung#globale-einstellungen]].

Ein Beispiel für die GIT Checker Konfiguration: [git-example.zip](examples/git-example.zip).