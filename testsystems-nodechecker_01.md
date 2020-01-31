
#### Node Checker

Der Node Checker erwartet eine npm configuration mit mocha Tests. Es handelt sich hierbei um mehrere Dateien, also wird diese Konfiguration als Zip abgegeben.

[node-example.zip](examples/node-example.zip).

Der Node Checker linkt die User Abgaben als `src` Ordner in den Node Config Ordner und startet folgenden Befehl: `npm run test`. Dieser muss dann mit sinnvollem Inhalt hinterlegt werden. Aktuell wird nur der Mocha Test unterstützt. Dieser wurdeim Node Checker so angepasst, dass die Ausgabe vom Testsystem verstanden wird.
#### Plagiat Checker

Der Plagiat Checker benötigt aktuell keine Konfiguration. Weitere Features in Bearbeitung.
