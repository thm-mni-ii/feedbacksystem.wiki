# Backups


Backups sind ein wichtiges Thema. Das Feedbacksystem liefert ein kleines python Skript mit welches unter "backup/backup.py" zu finden ist. Man konfiguriert die entsprechenden Variablen in der backup_config.json.

Der `DEST_BASEPATH` ist der Pfad zu dem geclonten Git Repo. Dort werden alle Änderungen eingefügt, also alle Änderungen werden dort übernommen, sei es neue Datei, Modifikaton oder Löschung.


Der `SRC_BASEPATH` dient zur Kurzschreibweise der `backup_dirs`.

Außerdem wird ein MySQL Export gemacht, konfiguriert unter `db`

````JSON
{
    "data": {
        "DEST_BASEPATH": "git_backup",
        "SRC_BASEPATH": "feedbacksyste,",
        "backup_dirs": [
            "docker-config/mysql1",
            "docker-config/mysql2",
            "docker-config/ws",
            "docker-config/secrettoken",
            "docker-config/sqlchecker",
            "ws/upload-dir",
            "secrettoken-checker/upload-dir",
            "sql-checker/upload-dir"
        ]
    },
    "db": {
        "host": "localhost",
        "port": 3306,
        "user": "root",
        "password": "passwd",
        "dbs": [
            "submissionchecker"
        ]
    }
}
````