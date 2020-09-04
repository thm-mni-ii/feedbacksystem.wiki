Um die Kommunikation zwischen Studenten und Lehrenden zu vereinfachen bietet das Feedbacksystem die Möglichkeit über eine Schnittstelle
webbasierte Konferenzsysteme zu integrieren. Aktuell existieren Anbindungen zu [Jitsi](https://github.com/jitsi) und [BigBlueButton](https://github.com/bigbluebutton/bigbluebutton). Neben dem Kommunizieren über Konferenzsysteme gibt es ein internes Ticketsystem welches hilft gezielt Tutoren an Studenten mit Hilfewunsch zuzuordnen. 

Nach einem Klick auf den "Go Online" Button befindet man sich in der Übersicht des Digitalen Übungsraumes. Die Rechte innerhalb des Raumes sind auf die Rollen Dozent/Tutor und Student verteilt.

## Use Cases
Die Folgenden Use Cases beschreiben den Umfang des Features:

1.	Ein Studierender kann ein Ticket erstellen und teilt so dem Dozenten/den Tutoren mit, dass er Hilfe benötigt.
2.  	Dozenten/Tutoren sehen geöffnete Tickets und können mit einem Klick auf das Ticket in die Konferenz des Erstellers wechseln 
3.      Wenn der Ticketersteller in keiner Konferenz ist, wird er/sie gebeten, in eine neu erstellte Konferenz zu kommen.
4.	Für Studierende besteht die Möglichkeit, eigene Konferenzräume zu erstellen (Gruppenaufgaben).
5.	Studierende können offenen Konferenzräumen beitreten (Gruppenaufgaben).
6.	Dozenten/Tutoren können jederzeit in alle Konferenzen mit einem Klick wechseln.
7. 	Der Dozent kann eine (Audio-)Mitteilung an alle Kursteilnehmer senden.

### Ticket erstellen
Um zu signalisieren, dass ein Student Hilfe braucht, erstellt er ein Ticket mit einem Titel und einer kurzen Beschreibung.
Dieses Ticket wird jetzt in einer Schlange aller geöffneten Tickets eingereiht. Ist ein Tutor mit seinem letzten Ticket fertig, kann er sich
das neu erstellte Ticket zuweisen und entweder den Studenten über das Ticket anrufen oder gegebenenfalls in eine existierende Konferenz
dazukommen.

### Eigene Konferenzräume
Häufig werden studentische Abgaben als Gruppen bearbeitet. Damit Übungsgruppen sich schnell zusammenfinden können, haben Studenten das Recht eigene Konferenzräume zu öffnen und anderen Studenten die Erlaubnis zum beitreten zu geben. Ist die Gruppe vollzählig kann der Student die Konferenz für andere Studenten verbergen. Wenn die Gruppe hilfe von einem Tutor in Anspruch nimmt, kann dieser der Konferenz beitreten und mit allen Gruppenmitgliedern kommunizieren.

### Kurskonferenz
Es gibt eine Konferenz pro Kurs, die der Dozent benutzen kann um alle Mitglieder im Übungsraum zu erreichen. Durch eine Mitteilung werden zuerst alle Studenten aufgefordert der Kurskonferenz beizutreten und anschliessend kann der Dozent Mitteilungen an alle machen.

## Interface

Tutoren und Dozenten haben auf der Übersichtsseite eine Liste mit allen Kursmitgliedern die aktuell dem Übungsraum beigetreten sind.
Diese Liste dient der Übersicht der anwesenden Teilnehmer und bietet das Einladen einzelner Nutzer zu einer Konferenz an.
Ausserdem befindet sich hier die Anzeige der aktuell geöffneten Tickets. Der Bearbeitungsstatus wird durch eine Farbe gekennzeichnet.
- weis = unbearbeitet und nicht zugewiesen
- rot = zugewiesen und in bearbeitung
- grün = der eigenen person zugewiesen

Für Studenten ist die gleiche Übersichtsseite mit weniger Information über andere Teilnehmer vorgesehen. So sehen Studenten lediglich die eigenen
Tickets, deren Status sowie Dozenten/Tutoren in der Mitgliederliste, jedoch keine anderen Studenten. Über eine Positionsnummer sieht ein Student wie weit das eigene Ticket in der Ticketschlange ist und wann er mit einer Rückmeldung eines Tutoren rechnen kann.
