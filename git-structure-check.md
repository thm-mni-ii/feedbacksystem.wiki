# Git Struktur Überprüfung

Um ein Git-Repository Strukturell zu überprüfen, kann der Bash-Checker mit folgenden Script verwendet werden.

<details>
<summary> <strong> main.sh </strong></summary>

```sh
#!/bin/bash

# Turn History Expansion off -> causes error with !
set +o histexpand

submission="submission"
content=$(cat $2)


# Helper functions

fb_failed() {
  echo -e $1
  exit 1
}

fb_exit_if_failed() {
  if test $1 -ne 0
  then
    fb_failed "$2"
  fi
}

fb_check_file() {
  if test $(find $submission -wholename $submission/$1 | wc -c) -gt 0
  then
    return 0
  fi

  return 1
}


# Check if config file exsist

if [[ ! -f $3 ]]; then
  fb_failed "Ungültige Konfiguration. Bitte wenden Sie sich an den Ersteller der Aufgabe."
fi


# install git

apk add --update git &> /dev/null


# Clone  Git-Repository

git_error=$(git clone $content $submission 2>&1 >/dev/null)

fb_exit_if_failed $? "Klonen des Repositorys fehlgeschlagen: \n$git_error"


# Check files

while IFS='' read -r line || [[ -n "$line" ]]; do
  set +f;
  file_name="${line//\!}"
  set -f;

  # If line starts with # -> skip
  if [[ $line == \#* ]]; then
    continue
  fi

  fb_check_file $file_name
  res=$?

  if [[ $line == !* ]]; then
    # If line starts with ! -> file should not be present
    if test $res -eq 0
    then
      fb_failed "'$file_name' sollte nicht vorhanden sein"
    fi
  else
    # file should be present
    if  test $res -eq 1
    then
      fb_failed "'$file_name' sollte vorhanden sein"
    fi
  fi
done <$3

echo "OK"

# Reset History Expansion
set -o histexpand
```

</details><br>

**Download**: [main.sh](examples/structure-check-example/main.sh)

Hierbei kann mit einer `sekundäre Datei` Konfiguriert werden, welche Struktur das Git-Repository erfüllen muss. In dieser kann man mit [`gitignore`](https://git-scm.com/docs/gitignore) Syntax definiert werden welche Dateien/Ordner vorhanden sein sollen und welche nicht. Zum Beispiel:

`config.txt`:

```.gitignore
# Kommentar
README.md # Muss vorhanden sein
!test.txt # Darf nicht vorhanden sein
!*.png    # Keine Bilder
```

Wurde ein Fehler festgestellt, gilt die Aufgabe als `nicht bestanden` und der Benutzer bekommt eine Fehlermeldung die, die fehlgeschlagene Regel enthält (z. B.: `'README.md' sollte vorhanden sein`). Hierbei ist zu beachten das, das Script bei dem ersten Fehler abbricht und somit keine weiteren Fehler findet (bzw. anzeigt).

## Konfiguration

Um eine Git Struktur Überprüfung durchzuführen muss zuerste eine Aufgabe erstellt werden.

![Aufgabe erstellen](images/wiki_sc_git_st_create_task.png)

Als nächste muss die Aufgabe noch mit dem Obrigen Script Konfiguriert werden. Hierbei fügt man eine neue Konfiguration hinzu und lädt die Beiden Oben Beschriebenen dateien hoch (`main.sh`, `config.txt`).

![Aufgabe Konfigurieren](images/wiki_sc_git_st_config_task_screen_higlighted.png)
![Aufgabe Konfigurieren](images/wiki_sc_git_st_config_task.png)

## Abgabe

Um jetzt ein Git-Repository überprüfen zu lassen muss man die `URL` zu diesem in folgendem format angeben: `https://oauth2:<token>@git.thm.de/<group>/<repo>.git`. Hierbei
entspricht `group` dem Besitzer des Repos und `repo` dem Namen (bzw. dem `Project slug`) des Repos. Diese können zum Beispiel aus der `URL` entnommen werden:

![Repo URL](images/wiki_sc_git_st_repo_url.png)

Der erste Parameter (`token`) enspricht einem Gilab Acess Token und dient zur Authentifikation. Dieser kann unter `Settings -> Access Tokens` generiert werden.

![Settings](images/wiki_sc_git_st_settings_acces_token.png)

Bei der Generation müssen einige Einstellungen vorgenommen werden. Zuerst kann man einen `Namen` für den `Access Token` festlegen, dieser dient alleinig zur Späteren Identifikation und kann frei vergeben werden. Als nächstes kann man noch ein `Ablaufdatum` festlegen, hierbei ist es nur wichtig das der Token bei der Abgabe noch gültig ist. Zulezt legt man noch fest über Welche Berechtigungen der Access Token verfügt. Hierbei wird nur die Berechtigung `read_repository` benötigt.

![Access Token generieren](images/wiki_sc_git_st_create_access_token.png)

Hat man den Token generiert kann man diesen Kopieren und zur Abgabe hinzufügen.

![Access Token Kopieren](images/wiki_sc_git_st_get_access_token.png)
![Abgabe](images/wiki_sc_git_st_submitt.png)
