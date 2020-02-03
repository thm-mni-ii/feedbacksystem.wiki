#### Multiple Choice Checker

Der `Multiple Choice Checker` bietet die Möglichkeit Single oder Multiple Choice Aufgaben zu definieren und diese auszuwerten.
Pro Aufgabe wird eine CSV Datei benötigt, die die Antwortmöglichkeiten enthält. Diese ist sehr simple aufgebaut, die erste SPalte sind die Fragen, die zweite Spalte die Definition ob die Antwort richtig oder falsch ist:

```CS
"... ist eine mathematische Beweistechnik", true
"... kommt von intuitiv und heißt so viel wie, ist ganz einfach", false
"... wird in der Physik verwendet", false
"... keine Ahnung", false
```

*Wichtig* Hierbei muss beachtet werden, dass man "Aufgabenstellung von extern" laden aktiviert ist, da der Checker die CSV Datei passend zu einer Aufgabe konvertiert.

[choice-example.zip](examples/choice-example.zip).

Diese Konfiguration ergibt folgende Aufgabe:

