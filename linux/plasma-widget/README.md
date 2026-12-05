# BBS Unterrichtszeit für die KDE-Kontrollleiste

Während des Unterrichts zeigt das Widget zum Beispiel **3. Stunde · 12:45**. Die zweite Angabe zählt die verbleibenden Minuten und Sekunden herunter. In einer Pause wechselt die Anzeige zum Pausennamen. Ein Klick öffnet die Details mit Zeitspanne, nächstem Abschnitt und Ferienhinweis. An freien Tagen erscheint dort der nächste Unterrichtsbeginn.

Das Widget verwendet die Systemzeit und die Stundenplanlogik der installierten Linux-App. Dadurch gelten dieselben Unterrichtszeiten, Feiertage, Ferien und verkürzten Schultage. Die Berechnung läuft lokal in der Zeitzone Europe/Berlin.

## Ansichten

Die beiden folgenden Aufnahmen zeigen dieselbe Beispielsituation: In der dritten Stunde sind noch 12 Minuten und 45 Sekunden übrig.

**Kontrollleiste**

![Kompakte Anzeige „3. Stunde · 12:45“](images/panel.png)

**Detailfenster nach einem Klick**

![Dritte Stunde von 09:45 bis 10:30 Uhr mit Restzeit, nächster Stunde und Ferienhinweis](images/details.png)

## Installation

Getestet mit Debian 13 und KDE Plasma 6.3.6. Installiere zuerst das [Debian-Paket der Unterrichtszeit-App](../../docs/INSTALLATION.md). Es stellt den Stundenplan und Ferienkalender unter `/usr/share/unterrichtszeit` bereit. Die App muss während der Anzeige nicht geöffnet sein.

Führe im Hauptverzeichnis dieses Repositorys folgenden Befehl aus:

```sh
kpackagetool6 -t Plasma/Applet -i linux/plasma-widget/plasmoid
```

Öffne in KDE **Miniprogramme hinzufügen**, suche nach **BBS Unterrichtszeit** und ziehe das Widget in die Kontrollleiste.

## Einstellungen

Per Rechtsklick auf das Widget öffnest du **BBS Unterrichtszeit einrichten …**.

- **Anzeige** – Bezeichnung, Zeitspanne und Restzeit für die Leiste auswählen. Im Detailfenster lassen sich auch der nächste Abschnitt und der Ferienhinweis einblenden. Hier stehen das Schullogo und der Name Marc Schulz.
- **Begriffe** – Eigene Bezeichnungen für Stunden, Pausen und schulfreie Zeiten festlegen. Mit `Std. {nr}` wird etwa „Std. 3“ angezeigt. `{name}` übernimmt den Namen des Feiertags oder der Ferien.
- **Farben** – Eigene Statusfarben für Unterricht, Pause, die Zeit vor Schulbeginn, Feierabend und freie Tage wählen oder die KDE-Textfarbe verwenden.
- **Schrift** – Schriftfamilie, Größe, Fett und Kursiv für Kontrollleiste und Detailfenster getrennt einstellen. Größe und Stil lassen sich direkt mit der KDE-Standardschrift ändern.

**Einstellungsseite „Anzeige“**

![Schullogo der BBS Einbeck, Marc Schulz und die Auswahl der Angaben für Kontrollleiste und Detailfenster](images/anzeige.png)

## Aktualisieren und entfernen

Nach dem Aktualisieren des Repositorys installiert dieser Befehl die neue Fassung:

```sh
kpackagetool6 -t Plasma/Applet -u linux/plasma-widget/plasmoid
```

Falls Plasma weiterhin die alte Oberfläche zeigt, melde dich einmal ab und wieder an. Zum Deinstallieren des Widgets:

```sh
kpackagetool6 -t Plasma/Applet -r de.bbs-einbeck.unterrichtszeit.panel
```
