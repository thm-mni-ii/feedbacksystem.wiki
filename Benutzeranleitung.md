<script src="https://gist.github.com/andyferra/2554919.js"></script>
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


### Aufgaben anlegen - SQL Abgaben (Tests auf realer DB)
In unserem ersten Beispiel wollen wir nun eine SQL Aufgabe erstellen. Der zugehörige SQL Checker erwartet zwei Testdateien.

Da Studenten SQL Queries abgeben, muss natürlich defineirt sein, wie die Datenbank aussieht, auf der die Queries ausgeführt werden.

### Aufgaben anlegen - Gitlab Abgaben

### Aufgaben anlegen - Text Abgaben (Tests durch Skripts)

## Aufgaben bearbeiten

## Dozent Dashboard Benutzerabgaben



## Neue Benutzerregistration

Erklären das Einloggen über LDAP / CAS und dann man kann ändenr die ROLLEN


## Benutzer kann Kurse suchen / beitreten
Möglichkeit Kurse password zu schützen als Feature zu erweitern.
Benutzer muss somit erst beitreten um Daten zu sehen

## Kurs importieren / exportieren

## Admin Checker hinzufügen ber GUI (Name, ID)


## Kurs Parameter

## Aufgabenstellung vom Testsystem generieren lassen