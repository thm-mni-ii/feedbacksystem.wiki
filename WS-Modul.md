### Generelle Funktionalitäten im ws Modul
Das WebService Modul ist die Gateway des Feedbacksystem. Hier ist die zentrale API der Web-GUI implementiert und es finden die Datenbankzugriffe statt.

### Grundstruktur des ws Moduls
Hier wird Scala 2 in Kombination mit dem Spring Framework verwendet.
Die REST Schnittstelle verwendet Spring Boot Starter Web 

#### Scala:

- config: Enthält Konfigurationen und Beans für den WebService und den verwendeten JSON Parser (Jackson)
- controller: Beinhaltet die Verarbeitung aller HTTP Routen.
- model:
- security:
- services:
- util:

#### Resources:
- application.yml: Grundlegende Konfiguration von Spring Anwendungen. 
- static:
- SQL scripts:
- keystore:

### Tests:

### Debugging:
- Docker bis auf ws starten
- ws starten