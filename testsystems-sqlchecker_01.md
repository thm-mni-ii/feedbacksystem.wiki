### SQL Checker (Tests auf realer DB)

In unserem ersten Beispiel wollen wir nun eine SQL Aufgabe erstellen. Der zugehörige SQL Checker erwartet zwei Testdateien.

Da Studenten SQL Queries abgeben, muss natürlich definiert sein, wie die Datenbank aussieht, auf der die Queries ausgeführt werden. Dafür ist die Datei `db.sql` gedacht. Diese enthält also eine exportierte Datenbank.

```SQL

create table abteilung (
	ANr int,
    AName varchar(30),
    primary key (ANr)
);

create table mitarbeiter (
	PNr int not null,
    Name varchar (20),
    ANr int,
    Gehalt decimal,
    primary key(PNr),
    foreign key (ANr) references abteilung(ANr)
);

create table hotel (
	HNr int not null,
    HName varchar (60),
    Kategorie varchar(20),
    PLZ int,
    Ort varchar(30),
    primary key (HNr)
);

create table reisen (
	Mitarbeiter int not null,
    Hotel int not null,
    Beginndatum date,
    Dauer int,
    Kosten decimal,
    primary key (Mitarbeiter, Beginndatum),
    foreign key (Mitarbeiter) references mitarbeiter(PNr),
    foreign key (Hotel) references hotel(HNr)
);

insert into abteilung values 
	(37, 'Vertrieb'),
	(2, 'Buchhaltung'),
    (3, 'Produktion'),
    (4, 'Marketing');
    
insert into mitarbeiter values
	(1, 'Meier', 2, 2300),
    (2, 'Mueller', 3, 3100),
    (3, 'Schmidt', 2, 2450),
    (4, 'Wagner', 37, 3420),
    (5, 'Rainerts', 4, 2850),
    (6, 'Fogt', 37, 4100),
    (7, 'Schultheiss', 37, 3950);
    
insert into hotel values
	(1, 'City Hotel', 'Business', 80331, 'München'),
    (2, 'City Inn', 'Business', 50667, 'KÃ¶ln'),
    (3, 'Motel Five', 'Wellness', 20038, 'Hamburg'),
    (4, 'Adlon', 'Wellness', 10117, 'Berlin'),
    (5, 'Mariott', 'Business', 61169, 'Frankfurt'),
    (6, 'Hotel Valeria', 'Wellness', 70173, 'Stuttgart'),
    (7, 'Hotel Donaublick', 'Family', 93047, 'Regensburg'),
    (8, 'Hotel Alte Post', 'Family', 28195, 'Bremen'),
    (9, 'Hotel Garni', 'Business', 76131, 'Karlsruhe'),
    (10, 'Holiday Inn', 'Family', 50667, 'KÃ¶ln');
    
insert into reisen values
	(2, 8, '2011-05-06', 2, 380),
    (2, 3, '2013-07-30', 2, 420),
    (5, 2, '2014-05-24', 3, 420),
    (4, 5, '2014-06-23', 4, 530),
    (5, 10, '2014-08-19', 2, 278),
    (5, 8, '2014-08-24', 2, 410),
    (1, 5, '2014-09-03', 2, 240),
    (4, 3, '2015-02-07', 3, 480),
    (1, 7, '2015-03-22', 5, 760),
    (4, 7, '2015-04-05', 3, 320),
    (2, 10, '2015-05-12', 4, 760),
    (5, 10, '2015-05-12', 1, 150),
    (5, 3, '2015-06-16', 3, 545),
    (1, 2, '2015-12-07', 3, 300),
    (2, 2, '2015-12-07', 1, 150),
    (3, 5, '2015-12-07', 4, 640),
    (4, 2, '2015-12-07', 1, 120);



```


Dann muss auch noch angegeben werden welches Query richtig ist und evt auch noch falsche Queries, die dem Studenten Hinweise geben darauf, was er falsch gemacht hat. Dies wird in `section.json` angegeben.

```json
{
    "sections": [
        {
            "description": "OK",
            "query": "select mitarbeiter.Name, mitarbeiter.PNr from mitarbeiter join abteilung on mitarbeiter.ANr = abteilung.ANr where abteilung.AName = 'Vertrieb' order by mitarbeiter.Name asc, mitarbeiter.PNr asc;",
            "order": "PNr"
        },
        {
            "description": "Erst nach Namen, dann nach PNr sortieren",
            "query": "select mitarbeiter.Name, mitarbeiter.PNr from mitarbeiter join abteilung on mitarbeiter.ANr = abteilung.ANr where abteilung.AName = 'Vertrieb' order by mitarbeiter.PNr asc, mitarbeiter.Name asc;",
            "order": "PNr"
        },
        {
            "description": "Erst Namen, dann PNr ausgeben",
            "query": "SELECT PNr,Name FROM mitarbeiter M, abteilung A WHERE  A.ANr=M.ANr AND A.AName='Vertrieb' ORDER BY Name ASC ",
            "order": "PNr"
        },
        {
            "description": "Nicht aufsteigend sortiert.",
            "query": "select mitarbeiter.Name, mitarbeiter.PNr from mitarbeiter join abteilung on mitarbeiter.ANr = abteilung.ANr where abteilung.AName = 'Vertrieb' order by mitarbeiter.PNr desc, mitarbeiter.Name desc; ",
            "order": "PNr"
        },
        {
            "description": "Nicht sortiert.",
            "query": "select mitarbeiter.Name, mitarbeiter.PNr from mitarbeiter join abteilung on mitarbeiter.ANr = abteilung.ANr where abteilung.AName = 'Vertrieb'; ",
            "order": "PNr"
        },
        {
            "description": "Reihenfolge nicht eingehalten.",
            "query": "select mitarbeiter.PNr, mitarbeiter.Name from mitarbeiter join abteilung on mitarbeiter.ANr = abteilung.ANr where abteilung.AName = 'Vertrieb' order by mitarbeiter.PNr asc, mitarbeiter.Name asc; ",
            "order": "PNr"
        },
        {
            "description": "Nur Mitarbeiter aus dem Vertrieb sollen ausgegeben werden.",
            "query": "select mitarbeiter.PNr, mitarbeiter.Name  from mitarbeiter order by PNr asc, Name asc; ",
            "order": "PNr"
        }
    ]
}

```


Ein Beispiel ist hier angehängt: [sql-example.zip](examples/sql-example.zip).

Nun kann man über das Textfeld Queries abschicken. Ein richtiges Query in unserem Beispiel wäre 
```SQL
select mitarbeiter.Name, mitarbeiter.PNr from mitarbeiter join abteilung on mitarbeiter.ANr = abteilung.ANr where abteilung.AName = 'Vertrieb' order by mitarbeiter.Name asc, mitarbeiter.PNr asc;
```

![alt text](images/wiki_doc_c-task_sql-submit.png "Aufgaben abgeben") 

Als Antwort erhält man nun:

![alt text](images/wiki_doc_c-task_sql-feedb.png "Aufgaben abgeben - Resultat") 
