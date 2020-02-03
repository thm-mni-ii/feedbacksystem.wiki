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

**Info:**  Weitere Benutzer (normale Benutzer aber auch Moderatoren) können über oben beschriebenen Vorgang ebenso angelegt werden. In der Praxis wird das aber einfacher gelöst, siehe dazu Abschnitt [Benutzerregistration](#Neue-Benutzerregistration).

## Struktur der Benutzerverwaltung

Das *Feedbacksystem* hat drei generelle Benutzergruppen: *Admin, Moderator und User*.

Dann gibt es temporäre Rollen, das sind *Dozent und Tutoren*. Diese Rollen können egal welchem Benutzer für ein bestimmen Kurs zugewiesen werden. Ein *Dozent* ist also nur *Dozent* für diese Kurse, wo er die Rechte dazu hat. Für diese Kurse kann er dann Aufgaben anlegen, in die Auswertung der Studenten einsicht haben usw. Ein *Tutor* ist so ähnlich, er kann aber weniger ändern.

Der *Admin* ist der Administrator, das sollte soweit klar sein, alle Features welche um die Verwaltung des Systems da sind, kann dieser nutzen. Das meint, Kurse anl

Der *Moderator* ist dazu da, falls das System im großen Stil genutzt wird, dass dieser Kurse anlegen kann und Benutzern Dozenten und Tutorrollen für diese Kurse zuweisen kann. Das muss dann nicht nur der Administrator machen.





## Kurs erstellen

Zunächst als Admin oder Moderator in das Feedbacksystem einloggen.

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


1. Datenschutzrechtlich wird nun festgelegt, ob Abgaben auch nach Beenden des Kurses noch aufbewahrt werden dürften. Dies wird so abgefragt, dass Studenten personenbezogen Daten aus ihren Abgaben entfernen sollen. Das ist die standartmäßige Einstellung.
![alt text](images/wiki_mod_ccourse_persdata.png "Kurserstellung Personenbezogene Daten").

1. Beim Erstellen vom Kurs kann schon gleich angegeben werden, welche Benutzer welche Berechtigung haben (Dozenten- und Tutorenrechte).
![alt text](images/wiki_mod_ccourse_docenttutor.png "Kurserstellung Dozenten Tutoren") 

1. Zum Schluss können die angegeben Eingaben noch überprüft und bestätigt werden.
![alt text](images/wiki_mod_ccourse_finalize.png "Kurserstellung Abschluss") 

1. Das *Feedbacksystem* leitet direkt zu dem neu erstellen Kurs weiter. 
![alt text](images/wiki_mod_ccourse_redirect_empty.png "Kurserstellung Weiterleitung") 

## Kurs bearbeiten

Ein Kurs kann über die obere Menüleiste von den berechtigten Benutzern bearbeitet werden. Klickt man dort auf den Stift, so öffnet sich ein Modalfenster welches die selben Einstellungsmöglichkeiten bietet, wie eben beim Anlegen eines Kurses.

![alt text](images/wiki_mod_editcourse_leiste.png "Kurserstellung Bearbeiten") 

Das Modalfenster bietet somit alle Einstellungsmöglichkeiten. 

![alt text](images/wiki_mod_editcourse_modal.png "Kurserstellung Bearbeiten") 


## Aufgaben erstellen

Nach erfolgreichem Anlegen eines Kurses sollen nun Aufgaben angelegt werden. 

Dies wollen wir nun auch Anhand von Beispielen demonstrieren.

Um eine - egal welche - Aufgabe anzulegen, klickt man auf das Plus in der oberen Menüleiste eines Kurses.

![alt text](images/wiki_doc_c-task_add.png "Aufgaben hinzufügen") 

Bevor man eine Aufgabe anlegen will sollte man sich im Klaren sein, wie und was getestet werden soll. Die Möglichkeiten hängen natürlich von den Checkern ab, die in diesem System vorhanden sind.

Die Checker funktionieren von außen nach einem gleichen Schema, intern werden Abgaben ganz unterschiedlich verarbeitet, was zum Anfang etwas verwirrend sein kann.

Um eine Aufgabe anzulegen benötigt man für den Checker / Testsystem (die Begriffe werden äquivalent benutzt) mindestens eine Testdatei, gegen die der Checker testen kann. Wie so eine Testdatei aussehen muss ist, wie beschrieben, ganz unterschiedlich und wird in den Beispielen genauer verdeutlicht.

Es gibt außerdem die Möglichkeit verschiedene Checker miteinander zu verknüpfen. Das geht nur soweit wie das auch Sinn ergibt. 

Hier sehen wir nun die Eingabemaske, um eine neue Aufgabe zu erstellen. Zunächst gibt man einen Namen und eine Aufgabenbeschreibung ein.

![alt text](images/wiki_doc_c-task_modal.png "Aufgaben hinzufügen") 

Scrollt man in dem Modalfenster weiter nach unten gibt es die Möglichkeit eine Deadline für die Abgabe anzugeben.

Der Schritt davor, welcher "Lade Aufgabenstellung vom Testsystem" heißt bedeutet, dass man dem Testsystem hinterlegen kann, dass dieses Aufgaben abhängig vom angemeldeten Studenten generiert. Ist dies aktiviert, muss man natürlich auch dem Testsystem mitteilen wie das geschehen kann. 

**Tatsächlich hat aktuell nur der `Secrettoken Checker` und der `Multiple Choice Checker` dieses Feature implementiert. Bei allen anderen System passiert einfach nichts.**

![alt text](images/wiki_doc_c-task_modal2.png "Aufgaben hinzufügen") 

Wie man nun den Checker an sich konfiguriert, wird nun anhand von Beispielen erklärt.

Nach jedem Erstellen einer Aufgabe, gibt das jeweilige Testsystem ein Feedback, ob die abgegeben Testdateien korrekt waren, falls es Fehler gab, werden diese auch mitgeteilt. Die Antwort kann schon ein paar Sekunden auf sich warten lassen.

![An image](images/wiki_doc_c-task_feedb_ok.png)

Es folgen nun einige Beispiele wie die einzelnen Testsysteme verwendet werden können. 

#### Beispiele von konkreten Aufgaben

* [[Multiplechoice Checker|testsystems/multichoicechecker_01]]
* [[GIT Checker|testsystems/gitchecker_01]]
* [[Secrettoken Checker|testsystems/secrettokenchecker_01]]
* [[Secrettoken Checker (Regex Beispiel)|testsystems/secrettokenchecker_02]]
* [[SQL Checker|testsystems/sqlchecker_01]]
* [[Node Checker|testsystems/nodechecker_01]]
* [[MultiChecker: GIT und Secrettoken|testsystems/gitandsecrettokenchecker_01]]
* [[Plagiat Checker|testsystems/plagiatchecker_01]]




## Aufgaben bearbeiten

Mit Klick auf Bearbeitet öffnet sich auch hier ein Modalfenster.

![alt text](images/wiki_doc_edit_task.png "Aufgaben bearbeiten") 

Dort kann man dann zuvor gemacht Fehler korrigieren :), die Deadline ändern oder angepasste Testdateien erneut hochladen. An der Struktur der Testsysteme kann nichts mehr geändert werden.

![alt text](images/wiki_doc_edit_task_modal.png "Aufgaben bearbeiten") 




## Dozent Dashboard Benutzerabgaben

Als Dozent oder auch Tutor möchte man natürlich sehen wie der Status der Abgaben ist. 
Mehr dazu unter: [[Dasboard|admin/dashboard]].

Wir gehen dazu auf das `Dashboard`.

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

Dadurch kann man eine Zip Datei runterladen, welche einerseits als Backup dient, aber auch als Grundlage genutzt werden kann, um einen neuen Kurs zu erstellen.

![alt text](images/wiki_doc_c_ie_zip.png "Kurse Zip") 


Um einen Kurs nun also wieder zu importieren, nutzt man die `Kurs Importieren` Ansicht. Diese erlaubt  Zipdateien per Drag & Drop hochzuladen. Nun gibt zwei Möglichkeiten wie der Kurs importiert werden soll.

![alt text](images/wiki_doc_c_ie_import.png "Kurse Importieren") 

Zum einen kann man einen Kurs zurückspielen, also als Wiederherstellung. Auch alle Studentenabgaben werden überschrieben, natürlich auch die Aufgabenstellungen. Dazu muss dann auch die KursID angegeben werden:



<img src="images/wiki_doc_c_ie_recover.png" alt="Kurse Importieren" width="350"/> 

Möchte man hingegen einen neuen Kurs bestehend auf einen früheren anlegen, wählt man den oberen Punkt:

<img src="images/wiki_doc_c_ie_new.png" alt="Kurse Importieren" width="350"/> 


Klick auf Importieren stößt den Import an.

## Admin Checker hinzufügen

Hat man einen neuen Checker implementiert (mehr dazu unter dem Entwicklerabschnitt) muss man diesem im System registrieren. Das wichtigste ist die eindeutige Checker ID, alles andere ist Beschreibung und Benennung. Diese ID kommt vom Entwickler.

Die Registrierung geht unter dem Sidebar Menu `Verbundene Systeme`.

![alt text](images/wiki_admin_testsytems.png "Verbundene Systeme") 

Mit Klick auf `Hinzufügen` öffnet sich die Eingabemaske. Hat der Entwickler bspw. nun einen Multiple Choice Checker mit der ID `multichoicechecker` entwickelt, dann reicht folgende beispielhafte Eingabe um den Checker ordnungsgemäß zu registrieren:

![alt text](images/wiki_admin_testsytems_add.png "Hinzufügen eines Checkers") 

Außerdem kann zu einem Testsystem festgelegt werden, welche `globalen Parameter` dieses Testsystem verwenden kann, das geht unter dem Abschnitt `Settings Keys`.

Wie diese Einstellungen erstellt und angepasst werden können, wird im nächsten Abschnitt erklärt.


## Globale Einstellungen

Manche Aktionen, wie API Request an einen GITLAB Server benötigen Parameter / Einstellugen, diese können unter dem Menüpunkt `Einstellungen` hinzugefügt werden.


![alt text](images/wiki_doc_global_settings_01.png "Übersicht globaler Einstellungen") 

Mit Klick auf **Neue systemweite Einstellung hinzufügen** öffnet sich ein Dialog, mit folgenden Eingabemöglichkeiten:

<img src="images/wiki_doc_global_settings_02.png" alt="neue Einstellung hinzufügen" width="400"/> 

Es wird ein eindeutiger *Schlüssel* benötigt, wie auf den Wert zugegriffen werden kann. Der *Wert* ist die tatsächliche Inforamtion und der Typ ist wohl meistens `TEXT`, wobei die Eingabe bei *INT*, *BOOL* und *DATE* entsprechend geparsed abgespeichert und an das Testsystem übermittelt wird.

## Kurs Parameter

Ein Feature was aktuell noch nicht zur vollen Entfaltung gekommen ist, aber hoffentlich noch wird, sind **Kurs Parameter**. Das sind generische Parameter, die pro Kurs angelegt werden können und von jedem eingeschriebenen Studenten entsprechend mit Werten gefüllt werden können. Diese Parameter werden dann im Hintergrund automatisch bei jeder Abgabe dem Testsystem übermittelt, nützlich für benutzerspezifische Daten (Zugangstoken usw.).

Als *Dozent* fügt man diese Parameter über die Kursansicht hinzu. In der Menüleiste zunächst auf das Rädchen klicken. Mit Hinzufügen können weitere Parameter hinzugefügt werden (mit Mülleimersymbol kann man die wieder löschen).
`Schließen und Speichern` fügt diese dem System hinzu.

![alt text](images/wiki_doc_course_param.png "Kurs Parameter") 

Als *Student* bearbeite ich meine Zugänge entsprechend über das Rad Symbol. Dort können dann Werte eingegeben und abgespeichert werden.

![alt text](images/wiki_doc_course_param_stud.png "Kurs Parameter") 


