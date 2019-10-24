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

**Info:**  Weitere Benutzer (normale Benutzer aber auch Moderaotren= können über oben beschriebenen Vorgang ebenso angelegt werden. In der Praxis wird das aber einfacher gelöst, siehe dazu Abschnitt [Neue Benutzerregistration][].

## Struktur der Benutzerverwaltung

Das *Feedbacksystem* hat drei generelle Benutzergruppen: *Admin, Moderator und User*.

Dann gibt es temporäre Rollen, das sind *Dozent und Tutoren*. Diese Rollen können egal welchem Benutzer für ein bestimmen Kurs zugewiesen werden. Ein *Dozent* ist also nur *Dozent* für diese Kurse, wo er die Rechte dazu hat. Für diee Kurse kann er dann Aufgaben anlegen, in die Auswertung der Studenten einsicht haben usw. Ein *Tutor* ist so ähnlich, er kann aber weniger ändern.

Der *Admin* ist der Administrator, das sollte soweit klar sein, alle Features welche um die Verwaltung des Systems da sind, kann dieser nutzen. Das meint, Kurse anl

Der *Moderator* ist dazu da, falls das System im großen Stil genutzt wird, dass dieser Kurse anlegen kann und Benutzern Dozenten und Tutorrollen für diese Kurse zuweisen kann. Das muss dann nicht nur der Administrator machen.





## Kurs erstellen



## Neue Benutzerregistration

Erklären das Einloggen über LDAP / CAS und dann man kann ändenr die ROLLEN
