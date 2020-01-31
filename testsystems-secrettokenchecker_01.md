### Secrettoken Checker

Der Secrettoken Checker übergibt dem Testskript immer den Pfad zu der Studentenabgabe. Es wird also erwartet, dass sich in dem Repository eine Datei `submission.txt` im root Verzeichnis befindet. (*Nimmt man den Ordnernamen dieser Datei hat man Zugriff auf das ganze Repo*).

Die Konfiguration für den `Secrettoken Checker` ist identisch, ob man direkt Abgaben einspielt oder diese von einem GIT Repo lädt.

Der `Secrettoken Checker` kann aktuell `php` und `bash` Dateien verarbeiten. Der Checker benötigt ein `scriptfile` welches vom Checker mit drei Argumenten versorgt wird. Weiter kann dem `Secrettoken Checker` noch ein `testfile` mitgegeben werden, indem noch weitere Parameter o.ä. gespeichert sind. Im folgenden ist ein mögliches Testskript dargestellt um einfach zu erklären, was sich in welcher Variable befindet.

Dem Testsystem wird immer eine Abgabedatei bereitgestellt, auch wenn der Benutzer das Testfeld genutzt hat. Wichtig ist auch, dass der Exitcode angibt, ob die Abgabe korrekt war oder nicht. Exitcode 0 meint korrekt, ansonsten war es falsch. Alles was das Skript an Output generiert wird an das Frontend weitergeleitet.

Die Variable `infoflag` enthält den String `"info"` oder `""`. Das ist dazu gedacht, dass man Benutzerspezifische Aufgabenstellungen generieren kann. Wenn der String `"info"` gesetzt ist, dann wird der generierte Output des Skriptes als Aufgabenstellung für den Nutzer generiert.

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