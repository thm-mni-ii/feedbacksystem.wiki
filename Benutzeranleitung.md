# Intro 
Im folgenden werden verschiedene Szenarien durchgespielt, wie das *Feedbacksystem* bedient werden kann. Wir beginnen chronologisch, mit dem was als erstes gemacht werden muss, wenn das System aufgesetzt worden ist.

In dieser Dokumentation wird als Beispiel das laufende *Feedbacksystem* unter https://feedback.mni.thm.de genutzt. Für eigene Installation muss man entsprechend die URL anpassen, falls konkrete URLs als Beispiel angegeben werden.

Das vorliegende System ist zu diesem Zeitpunkt (24.10.2019) hat noch nicht alle Funktionen, wie man sich die vorstellen würde, da das System noch mitten in der Entwicklung ist.

Daher macht es durchaus Sinn sich an diese Doku zu halten, da manche Features leider noch nicht da sind.

## Erstmaliges Einloggen für Admin - Benutzer anlegen

Das Initialpassword für den Benutzer **admin** lautet: **AWObcEyYi6SZaYKU9daTgKt**. Dieser Benutzer muss als erstes angepasst bzw entfernt werden. Dazu die Webseite öffnen (https://feedback.mni.thm.de) und die Logindaten eingeben.


![alt text](images/wiki_admin_login.png "Login Admin")


Die nun geöffnete Seite, ist die Startseite, alle Adminfunkionen sind im **linken unteren Bereich* zu finden:

![alt text](images/wiki_admin_sidebar.png "Admin Sidebar")

Um die registrierten Benutzer zu verwalten, klicken wir auf den Reiter "Benutzer" 

![alt text](images/wiki_admin_sidebar_user.png "Admin Sidebar User")



### **Wichtig:** <span style="color:red"> Bitte die beiden Schritte in angegebener Reihenfolge durchführen, sonst könnte man sich leicht vom System ausschließen.</span>

Die Benutzervewaltung für ein frisch installiertes System enthält einen Benutzer.

![alt text](images/wiki_admin_fresh_user.png "Admin Benutzerverwaltung")


Wir legen nun zunächst einen neuen Benutzer an, der Administrationsrechte bekommt. Mit Klick auf `Lege einen Gastaccount an` öffnet sich ein Formularfeld. Dieses entsprechend ausfüllen und die Rolle auf **Admin** setzen.

Mit Klick auf `Hinzufügen` wird nun ein neuer Administrationsbenutzer angelegt.

![alt text](images/wiki_admin_create_user2.png "Admin Benutzererstellung")



Um nun den bekannten Adminzugang zu entfernen, kann nun mit Klick auf das "Mülleimer Symbol" dieser Zugang entfernt werden.


![alt text](images/wiki_admin_delete_admin2.png "Admin Löschen")

Das Löschen bestätigen wir. 

![alt text](images/wiki_admin_delete_admin_conf.png "Admin Löschen")


Jetzt ist unser System abgesichert und es kann mit dem nächsten Abschnitt weitergehen.

**Info:**  Weitere Benutzer (normale Benutzer aber auch Moderaotren= können über oben beschriebenen Vorgang ebenso angelegt werden. In der Praxis wird das aber einfacher gelöst, siehe dazu Abschnitt [Benutzerregistration](#Neue-Benutzerregistration).

## Struktur der Benutzerverwaltung

Das *Feedbacksystem* hat drei generelle Benutzergruppen: *Admin, Moderator und User*.

Dann gibt es temporäre Rollen, das sind *Dozent und Tutoren*. Diese Rollen können egal welchem Benutzer für ein bestimmen Kurs zugewiesen werden. Ein *Dozent* ist also nur *Dozent* für diese Kurse, wo er die Rechte dazu hat. Für diee Kurse kann er dann Aufgaben anlegen, in die Auswertung der Studenten einsicht haben usw. Ein *Tutor* ist so ähnlich, er kann aber weniger ändern.

Der *Admin* ist der Administrator, das sollte soweit klar sein, alle Features welche um die Verwaltung des Systems da sind, kann dieser nutzen. Das meint, Kurse anl

Der *Moderator* ist dazu da, falls das System im großen Stil genutzt wird, dass dieser Kurse anlegen kann und Benutzern Dozenten und Tutorrollen für diese Kurse zuweisen kann. Das muss dann nicht nur der Administrator machen.





## Kurs erstellen

Zunächt als Admin oder Moderator in das Feedbacksystem einloggen.

In der Sidebar auf `Kurs erstellen` klicken.

![alt text](images/wiki_admin_sidebar.png "Admin Sidebar")

Für die Kurserstellung werden nur Metadaten benötigt, was der Inhalt des Kurses ist usw. 

Das folgende Formular muss Schritt für Schritt ausgefüllt werden.

![alt text](images/wiki_mod_create_course.png "Kurserstellung")

Im folgenden gehen wir ein Beispiel durch um die einzelnen Felder besser zu veranschaulichen. Wir möchten einen Kurs erstellen, wo es um Datenbanken geht.

Wir gehen nun jeden Schritt im Detail durch, bei Bedarf können Schritte gerne übersprungen werden.

1. Den Namen des Kurses (bspw aus dem Modulhandbuch)
![alt text](images/wiki_mod_ccourse_name.png "Kurserstellung Name")

1. Beschreibung des Kurses, es kann Markdown verwendet werden
![alt text](images/wiki_mod_ccourse_desc.png "Kurserstellung Beschreibung")

1. Nun wird hinterlegt, welches Testsystem als Standart gesetzt werden soll. Die Testsysteme können jeweils nur bestimmte Aufgaben testen. In dem Fall geht es um Datenbanken und SQL, daher wählen wir den `SQL Checker`.
![alt text](images/wiki_mod_ccourse_checker2.png "Kurserstellung Checker") <!--![alt text](images/wiki_mod_ccourse_checker1.png "Kurserstellung Checker")-->

1. Folgende drei Felder sind optional, es geht um das Semster, Modul-ID und wann ein Modul wieder abgelaufen ist, sprich ungültig wird. Mit Klick auf weiter kann dies dann übersprungen werden.
![alt text](images/wiki_mod_ccourse_jump.png "Kurserstellung Überspringen") 


1. Datenschutzrechtlich wird nun festgelegt, ob Abgaben auch nach Beenden des Kurses noch aufbewart werden dürften. Dies wird so abgefragt, dass Studenten personenbezogen Daten aus ihren Abgaben entfernen sollen. Das ist die standartmäßige Einstellung.
![alt text](images/wiki_mod_ccourse_persdata.png "Kurserstellung Personenbezogene Daten").

1. Beim Erstellen vom Kurs kann schon gleich angegeben werden, welche Benutzer welche Berechtigun haben (Dozenten- und Tutorenrechte).
![alt text](images/wiki_mod_ccourse_docenttutor.png "Kurserstellung Dozenten Tutoren") 

1. Zum Schluss können die angegeben Eingaben noch überprüft und bstätigt werden.
![alt text](images/wiki_mod_ccourse_finalize.png "Kurserstellung Abschluss") 

1. Das *Feedbacksystem* leitet direkt zu dem neu erstellen Kurs weiter. 
![alt text](images/wiki_mod_ccourse_redirect.png "Kurserstellung Weiterleitung") 

## Kurs bearbeiten

Ein Kurs kann über die obere Menüleiste von den berechtigten Benutzern bearbeitet werden. Klickt man dort auf den Stift, so öffnet sich ein Modalfenster welches die selben Einstellungsmöglichkeiten bietet, wie eben beim Anlegen eines Kurses.

![alt text](images/wiki_mod_editcourse_leiste.png "Kurserstellung Bearbeiten") 

Das Modalfenster bietet somit alle Einstellungsmöglichkeiten.

![alt text](images/wiki_mod_editcourse_modal.png "Kurserstellung Bearbeiten") 


## Aufgaben erstellen

Nach erfolgreichem Anlegenen eines Kurses sollen nun Aufgaben angelegt werden. 

Dies wollen wir nun auch Anhand von Beispielen demonstrieren.

Um eine - egal welche - Aufgabe anzulegen, klickt man auf das Plus in der oberen Menüleiste eines Kurses.

![alt text](images/wiki_doc_c-task_add.png "Aufgaben hinzufügen") 

Bevor man eine Aufgabe anlegen will sllte man sich im Klaren sein, wie und was getesten werden soll. Die Möglichkeiten hängen natürlich von den Checkern ab, die in diesem System vorhanden sind.

Die Checker funktionieren von außen nach einem gleichen Schema, intern werden Abgaben ganz unterschiedlich verarbeitet, was zum Anfang etwas verwirrend sein kann.

Um eine Aufgabe anzulegen benötigt man für den Checker / Testsystem (die Begriffe werden äquivalent benutzt) mindestens eine Testdatei, gegen die der Checker testen kann. Wie so eine Testdatei aussehen muss ist, wie beschrieben, ganz unterschiedlich und wird in den Beispielen genauer verdeutlicht.

Es gibt außerdem die Möglichkeit verschiedene Checker miteinander zu verknüpfen. Das geht nur soweit wie das auch Sinn ergibt. 

Hier sehen wir nun die Eingabemaske, um eine neue Aufgabe zu erstellen. Zunächst gibt man einen Namen und eine Aufgabenbeschreibung ein.

![alt text](images/wiki_doc_c-task_modal.png "Aufgaben hinzufügen") 

Scrollt man in dem Modalfenser weiter nach unten gibt es die Möglichkeit eine Deadline für die Abgabe anzugeben.

Der Schritt davor, welcher "Lade Aufgabenstellung vom Testsystem" heißt bedeutet, dass man dem Testsystem hinterlegen kann, dass dieses Aufgaben abhängig vom angemeldeten Studenten generiert. Ist dies aktiviert, muss man natürlich auch dem Testsystem mitteilen wie das geschehen kann. 

**Tatsächlich hat aktuell nur der `Secrettoken Checker` und der `Multiple Choice Checker` dieses Feature implementiert. Bei allen anderen System passiert einfach nichts.**

![alt text](images/wiki_doc_c-task_modal2.png "Aufgaben hinzufügen") 

Wie man nun den Checker an sich konfiguriert, wird nun anhand von Beispielen erklärt.

Nach jedem Erstellen einer Aufgabe, gibt das jeweilige Testsystem ein Feedback, ob die abgegeben Testdateien korrekt waren, falls es Fehler gab, werden diese auch mitgeteilt. Die Antowrt kann schon ein paar Sekunden auf sich warten lassen.

![An image](images/wiki_doc_c-task_feedb_ok.png)

Es folgen nun einige Beispiele wie die einzelnen Testsysteme verwendet werden können. 

* [[SQL Checker|testsystems/sqlchecker_01]]

### Aufgaben anlegen - SQL Abgaben (Tests auf realer DB)
In unserem ersten Beispiel wollen wir nun eine SQL Aufgabe erstellen. Der zugehörige SQL Checker erwartet zwei Testdateien.

Da Studenten SQL Queries abgeben, muss natürlich definiert sein, wie die Datenbank aussieht, auf der die Queries ausgeführt werden. Dafür ist die Datei `db.sql` gedacht. Diese enthält also eine exportierte Datenbank.

Dann muss auch noch angegeben werden welches Query richtig ist und evt auch noch falsche Queries, die dem Studenten Hinweise geben darauf, was er falsch gemacht hat. Dies wird in `section.json` angegeben.

Ein Beispiel ist hier angehängt: [sql-example.zip](examples/sql-example.zip).

Nun kann man über das Textfeld Queries abschicken. Ein richtiges Query in unserem Beispiel wäre 
```SQL
select mitarbeiter.Name, mitarbeiter.PNr from mitarbeiter join abteilung on mitarbeiter.ANr = abteilung.ANr where abteilung.AName = 'Vertrieb' order by mitarbeiter.Name asc, mitarbeiter.PNr asc;
```

![alt text](images/wiki_doc_c-task_sql-submit.png "Aufgaben abgeben") 

Als Antwort erhält man nun:

![alt text](images/wiki_doc_c-task_sql-feedb.png "Aufgaben abgeben - Resultat") 

### Aufgaben anlegen - Gitlab Abgaben

Möchte man Studenten ermöglichen, dass diese gitlab Repos abgeben und diese Repos dann entsprechend vom Testsystem verarbeitet werden, dann ist der GIT Checker dafür geeignet.

Dieser wird auch gerne in Kombination mit anderen Testsystemen verwendet. Daher wird in diesem Beispiel gleich auch noch der Secrettoken Checker nachgeschaltet.

Um den GIT Checker zu konfigurieren, wird mindestens die `structurecheck` benötigt (Syntax wie .gitignore Datei), da das  Testsystem auch noch testet ob gewisse Daten vorhanden sind oder auch explizit nicht vorhanden sind (Bspw `.idea` Ordner).

Die Datei sueht so aus:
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
    "API_TOKEN": "Abxxxxxxxxxxxxxx",
    //"docents": ["User Name"] (optinal)
}
````


Ein Beispiel für die GIT Checker Konfiguration: [git-example.zip](examples/git-example.zip).

Nun ist ein Clonen von Git nicht sehr spannend, man möchte evt noch ein Skript auf eine gewisse des runtergeladenen Ordner laufen lassen. Das ist auch möglich, man muss dazu in der Aufgabe ein weiteres Testsystem definieren. Die Reihenfolge spielt eine wichtige Rolle, da jedes weitere Testsystem immer schon Daten vom vorheigen erwartet.

Der Secrettoken Checker übergibt dem Testskript immer den Pfad zu der Studentenabgabe. Es wird also erwartet, dass sich in dem Repository eine Datei `submission.txt` im root Verzeichnis befindet. (*Nimmt man den Ordnernamen dieser Datei hat man Zugriff auf das ganze Repo*).

Die Konfiguration für den `Secrettoken Checker` ist identisch, ob man direkt Abgaben einspielt oder diese von einem GIT Repo lädt.

Der `Secrettoken Checker` kann aktuell `php` und `bash` Dateien verarbeiten. Der Checker benötigt ein `scriptfile` welches vom Checker mit drei Argumenten versorgt wird. Weiter kann dem `Secrettoken Checker` noch ein `testfile` mitgegeben werden, indem noch weitere Parameter o.ä. gespeichert sind. Im folgenden ist ein mögliches Testskript dargestellt um einfach zu erklären, was sich in welcher Variable befindet.

Dem Testsystem wird immer eine Abgabedatei bereitgestellt, auch wenn der Benutzer das Testfeld genutzt hat. Wichtig ist auch, dass der Exitcode angibt, ob die Abgabe korrekt war oder nicht. Exitcode 0 meint korrekt, ansonsten war es falsch. Alles was das Skript an Output generiert wird an das Frontend weitergeleitet.


````bash
usershortname=$1 # CAS ID, i.e. abxx00
userinputfile=$2 # Pfad zu der abgegebenen Datei
infoflag=$3 # falls mit 'info' gesetzt, wird erwartet, dass eine Aufgabenstellung generiert wird.

# globale Variable
$TESTFILE_PATH # Pfad zu testfile
content=$(cat $2) # Lades des Inhalts der Datei
token=$(echo -n $content | tr '[:upper:]' '[:lower:]') # parsen des Inhalts

md5name=$(echo -n ${usershortname} | md5sum | awk '{print $1}') # Berechnen was die Lösung gewesen wäre

# generiere eine Aufgabenstellung, falls das gefordert wird
if [ "$infoflag" == "info" ]
then
    echo "Das ist eine Beispielaufgabe"
else
    if [ "$token" == "$md5name" ]  # Nun kann man testen ob die Abgabe richtig war und evt Erfolgsmeldungen und Fehlermeldungen senden
    then
        echo "correct: token and md5 hash are identical"
        exit 0
    else
        echo "fault: token and md5 hash are not identical"
      exit 1 
    fi
fi

````

Wir legen nun also eine Aufgabe an, wo es zwei Testsysteme gibt. Ein weiteres Testsystem wird mit Klick auf `Weiteres Testystem hinzufügen` hinzugefügt.

![alt text](images/wiki_doc_c-task_twochecker.png "Aufgaben - zwei Testsysteme") 

Wie im Bild zusehen laden wir alle Testkonfigurationen hoch und klicken dann auf speichern.

Nun geben wir ein Git Repo an, welches so eine "submission.txt" Datei besitzt. 

![alt text](images/wiki_doc_ctask_2c_submit.png "Abgabe - zwei Testsysteme") 

Wir sehen nun, die Antwort ist je nach Testsytem augeteilt und kann leicht eingesehen werden. Bestanden ist natürlich nur, wenn alles bestanden wurde.

![alt text](images/wiki_doc_ctask_2c_fed1.png "Feedback - zwei Testsysteme") 

![alt text](images/wiki_doc_ctask_2c_fed2.png "Feedback - zwei Testsysteme") 


## Aufgaben bearbeiten

Mit Klick auf Bearbeitet öffnet sich auch hier ein Modalfenster.

![alt text](images/wiki_doc_edit_task.png "Aufgaben bearbeiten") 

Dort kann man dann zuvor gemacht Fehler korrigieren :), die Deadline ändern oder angepasste Testdateien erneut hochladen. An der Struktur der Testsysteme kann nichts mehr geändert werden.

![alt text](images/wiki_doc_edit_task_modal.png "Aufgaben bearbeiten") 


### Beispielkonfigurationen für weitere Checker

#### Multiple Choice Checker

Der `Multiple Choice Checker` bietet die Möglichkeit Single oder Multiple Choice Aufgaben zu definieren und diese auszuwerten.
Pro Aufgabe wird eine CSV Datei benötigt, die die Antowrtmöglichkeiten enthält. Diese ist sehr simple aufgebaut, die erste SPalte sind die Fragenm die zweite Spalte die Definition ob die Antwort rihtig oder falsch ist:

```CS
"... ist eine mathematische Beweistechnik", true
"... kommt von intuitiv und heißt so viel wie, ist ganz einfach", false
"... wird in der Physik verwendet", false
"... keine Ahnung", false
```

*Wichtig* Hierbei muss beachtet werden, dass man "Aufgabenstellung von extern" laden aktiviert ist, da der Checker die CSV Datei passend zu einer Aufgabe konvertiert.

[choice-example.zip](examples/choice-example.zip).


#### Plagiat Checker

Der Plagiat Checker benötigt aktuell keine Konfiguration.


#### Node Checker

Der Node Checker erwartet eine npm configuration mit mocha Tests. Es handelt sich hierbei um mehrere Dateien, also wird diese Konfiguration als Zip abgegeben.

[node-example.zip](examples/node-example.zip).

Der Node Checker linkt die User Abgaben als `src` Ordner in den Node Config Ordner und startet folgenden Befehl: `npm run test`. Dieser muss dann mit sinnvollem Inhalt hinterlegt werden. Aktuell wird nur der Mocha Test unterstützt. Dieser wurdeim Node Checker so angepasst, dass die Ausgabe vom Testsystem verstanden wird.


#### Regex Beispiel (Secrettoken Checker)

Für den Secrettoken Checker gibt es auch eine Konfigurationen einer einfache Regex Aufgabe. Folgendes Zip enthält die PHP Datei, die den abgegbenen Regex eines Users auf eine Testdatei anwendet und überprüft ob alle Möglichkeiten richtig gematched wurden. Dieses Skript ist sicherlich noch erweiterbar.

[regex_secrettokenchecker.zip](examples/regex_secrettokenchecker.zip).



## Dozent Dashboard Benutzerabgaben

Als Dozent oder auch Tutor möchte man natürlich sehen wie der Status der Abgaben ist. Wir gehen dazu auf das `Dashboard`.

Hier sieht man anhand eines realen Kurses (Namen angepasst) wie so eine Übersicht aussehen könnte. Pro Aufgabe gibt es also zwei Infofelder. Das rechte Feld hat aktuell keine Aussage, dass ist für einen späteren Plagiatcheck gedacht, leider aktuell noch nicht implementiert.
Das linke Feld, wo standartmäßig eine Null und ansonsten Zahlen drin stehen, beschreibt den Abgabestatus der Aufgabe. Die Zahl bedeutet die Abgabeversuche, rot / grün meint nicht bestanden / bestanden.

Das Icon links vor dem Namen beschreibt ob alle Aufgaben bestanden sind, oder ob noch etwas fehlt, oder falsch war.

![alt text](images/wiki_doc_dashboard.png "Dashboard") 

## Neue Benutzerregistration

Hier noch ein Satz zu der Benutzerverwaltung. Man möchte die Nutzer nicht alle per Hand anlegen. Deshalb läuft ein Login über normalerweise über ein CAS / LDAP System. Jemand der sich zum ersten Mal einloggt, wird dann dem *Feedbacksystem* hinzugefügt. Etwaige Konfigurationen sind unter Abschnitt Installation nachzulesen.

## Studentenansicht

Für Studenten sind die oben beschriebenen Abläufe eher uninteressant, was nun also ein Student machen muss, um erfolgreich mit dem *Feedbacksystem* umgehen zu können, soll hier kurz erläutert werden.

Interessant ist, dass Studenten Kurse suchen / beitreten können. Über die Ansicht `Kurs suchen` kann das Suchfeld genutzt werden um bei zu vielen Kursen filtern zu können.

![alt text](images/wiki_std_course_search.png "Kurse suchen") 

Das Plus Symbol meint, dass man sich für diesen Kurs einschreibt, das bietet die Möglichkeit Kurse mit einem Passwort zu schützen, was aktuell aber noch nicht existiert.
Benutzer muss aber erst einem Kurs beigetreten sein, um Daten sehen zu können. 

Der Pfeil nach Rechts meint, dass man diesen Kurs öffnet.

Die andere Ansicht zeigt seine eigenen Kurse an, die man mit Klick öffnen kann.
![alt text](images/wiki_std_course_my.png "Meine Kurse") 


## Kurs importieren / exportieren

Wird das *Feedbacksystem* intensiver genutzt macht es Sinn Kurse exportieren und importieren zu können. Der Export geschieht in der Kursansicht. Wieder kann man die Menüleiste nutzen und dort auf `exportieren` klicken.

![alt text](images/wiki_doc_c_ie_menu.png "Export Kurse") 

Dadurch kann man eine Zip Datei runterladen, welche einerseits als Backup dient, aber auch als Grundlage genutzt werden kann, um einen neen Kurs zu erstellen.

![alt text](images/wiki_doc_c_ie_zip.png "Kurse Zip") 


Um einen Kurs nun also wieder zu importieren, nutzt man die `Kurs Importieren` Ansicht. Diese erlaubt  Zipdateien per Drag & Drop hochzuladen. Nun gibt zwei Möglicheiten wie der Kurs importiert werden soll.

![alt text](images/wiki_doc_c_ie_import.png "Kurse Importieren") 

Zum einen kann man einen Kurs zurückspielen, also als Wiederherstellung. Auch alle Studentenabgaben werden überschrieben, natürlich auch die Aufgabenstellungen. Dazu muss dann auch die KursID angegeben werden:


![alt text](images/wiki_doc_c_ie_recover.png "Kurse Importieren") 

Möchte man hingegen einen neuen Kurs bestehend auf einen früheren anlegen, wählt man den oberen Punkt:

![alt text](images/wiki_doc_c_ie_new.png "Kurse Importieren") 


Klick auf Importieren stößt den Import an.

## Admin Checker hinzufügen

Hat man einen neuen Checker implementiert (mehr dazu unter dem Entwicklerabschnitt) muss man diesem im System registrieren. Das wichtigste ist die eindeitige Checker ID, alles andere ist Beschreibung und Bennenung. Diese ID kommt vom Entwickler.

Die Registrierung geht unter dem Sidebar Menu `Verbundene Systeme`.

![alt text](images/wiki_admin_testsytems.png "Verbundene Systeme") 

Mit Klick auf `Hinzufügen` öffnet sich die Eingabemaske. Hat der Entwickler bspw. nun einen Multiple Choice Checker mit der ID `multichoicechecker` entwickelt, dann reicht folgende beispielhafte Eingabe um den Checker ordnungsgemäß zu registrieren:

![alt text](images/wiki_admin_testsytems_add.png "Hinzufügen eines Checkers") 


## Kurs Parameter

Ein Feature was aktuell noch nicht zur vollen Entfaltung gekommen ist, aber hoffentlich noch wird, sind **Kurs Parameter**. Das sind generische Parameter, die pro Kurs angelegt werden können und von jedem eingeschriebenen Studenten entsprechend mit Werten gefüllt werden können. Diese Parameter werden dann im Hintergrund automatisch bei jeder Abgabe dem Testystem übermittelt, nützlich für benutzerspezifische Daten (Zugangstoken usw.).

Als *Dozent* fügt man diese Parameter über die Kursansicht hinzu. In der Menüleiste zunächst auf das Rädchen klicken. Mit Hinzufügen können weitere Parameter hinzugefügt werden (mit Mülleimersymbol kann man die wieder löschen).
`Schließen und Speichern` fügt diese dem System hinzu.

![alt text](images/wiki_doc_course_param.png "Kurs Parameter") 

Als *Student* bearbeite ich meine Zugänge entsprechend über das Rad Symbol. Dort können dann Werte eingegeben und abgespeichert werden.

![alt text](images/wiki_doc_course_param_stud.png "Kurs Parameter") 


