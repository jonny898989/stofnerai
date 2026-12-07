# Notiz zum Umbau — LIVE: https://ipfs.filebase.io/ipfs/QmV8xTq4k71S1vYLSnmWtn56adSQ1XnLEVhcdfJd6K21bJ — 26.11.2026

Quelle: https://litter.catbox.moe/ekutbq.html (HTTP 200, 19.074 Bytes, abgerufen 26.11.2026 16:33)
Lokale Sicherung: `quelle.html`, unverändert. `single.html` ist byte-identisch mit der Quelle.
Arbeitsstand vor dem Umbau: `index.vorher.html`.

## Was geändert wurde

1. **Hero** neu getextet: Aufhänger „Die KI sitzt in Ihrer Kasse. Angegriffen hat sie noch niemand." Kicker, Buttons und Vertrauenszeile (keine Cookies, keine Fremdinhalte) bleiben.
2. **Neue Sektion `#vorfaelle`** direkt nach dem Hero: vier Vorfälle, je Karte Datum, Kurzerzählung und eine Zeile „Schadensbild" mit Übersetzung in Shop-Geld. Jede Karte ist in drei Sätzen auf den Punkt: Zusage, Falschberatung, Mailabfluss, Rechte-Aufweichung.
3. **Problemssektion** behält die vier klassischen Karten (Kasse, Gutschein, Konto, Verwaltung) und bekommt darunter „Und wenn bei Ihnen eine KI bedient" mit drei Karten: Prompt Injection über Kundenbewertung, Agent mit Schreibrecht, RAG über interne Dateien.
4. **Ablauf** (Tag 2 und 3) um konkrete KI-Arbeit ergänzt: präparierte Bewertung/Mail/PDF, Rechte-Audit der Agenten.
5. **Preise**: Satz zur Preislogik für den KI-Anteil ergänzt (ein Tag, 2.500 €, entfällt ohne KI), plus Hinweis, dass Schätzungen im Bericht ihre Annahme mitliefern. Bestehende Preise unverändert übernommen.
6. **Beleg** von einem Auth-Token-Befund auf einen Chatbot-Befund umgestellt (Bestellstatus fremder Kunden per Nummernraten), inklusive HTTP-Ausschnitt. Format `dl.befund` und `pre` unverändert.
7. **FAQ** um drei Einträge erweitert: Shop ohne KI, Prompt Injection, Rechte des Agenten im Test.
8. **Kontakt** um eine Zeile ergänzt, was der Assistent darf, damit der Umfang daran hängt.
9. **Rechtstexte zurück in die Datei** (Anker `#impressum`, `#datenschutz`): die Auslagerung auf `impressum.html` / `datenschutz.html` ist raus, damit die Datei für sich steht. Der Datenschutz-Abschnitt war in der Quelle mitten im Satz abgeschnitten und mit `</section>` statt `</div>` geschlossen — repariert und um Verantwortlicher, Server-Protokolle, Mailanfragen, Betroffenenrechte, Cookies ergänzt.
10. Kleinigkeiten: Titel und Meta-Description auf KI erweitert, vier Tippfehler der Quelle korrigiert („keinen Prüfsiegel", „ein Kopie", „gibt es es auch"), CSS-Regel `.kasten` ergänzt (wurde benutzt, war aber nie definiert).
11. Layout, Farben, Schriften, Klassen und Tonalität unverändert; keine neuen Schriften, keine Skripte, keine externen URLs.

## Geprüft

- Tag-Bilanz per HTML-Parser: keine offenen oder falsch geschlossenen Elemente.
- Jede benutzte CSS-Klasse existiert auch im Stylesheet (keine undefined classes).
- Keine externen Ressourcen: alle `href` sind Anker oder `mailto:`.
- „In der heutigen digitalen Welt" und „devastating" kommen nicht vor.

## Was noch fehlt / offen ist

- **Screenshot-Prüfung fehlt.** Headless-Chromium hängt in dieser Umgebung, der Seitenbrowser antwortet nicht. Optik ist also nur strukturell geprüft, nicht mit Bild.
- **Impressum und Datenschutz sind Platzhalter**: `[NAME]`, `[STRASSE]`, `[PLZ ORT]`, `[NUMMER]`, `[DE…]`, `[BANK]`, `[ANZAHL]` Tage Log-Aufbewahrung. Muss vor dem Livegang gefüllt werden.
- **Preis für den KI-Prüftag (2.500 €)** ist von mir gesetzt, nicht aus der Quelle belegt. Bitte bestätigen oder ändern.
- **Erfundene Details, die als Beispiel durchgehen, aber belegt sein sollten**: der Beleg-Befund (Bestellnummern 1043–1049, `support-bot.js`, sieben Namen) und die Werkzeugnamen. Ebenso „Deckungssumme eine Million Euro" — steht schon in der Quelle, ist also ihre Angabe, nicht meine.
- Zwei Vorfälle sind gegenüber der Meldung verkürzt: der Tahoe-Fall war ein Händler-Chatbot mit Fußmatten-Kontext, der Copilot-Fall war EchoLeak gegen M365. Datum ist jeweils die Erstmeldung. Formulierung „nach öffentlichen Berichten verkürzt nacherzählt" steht als Fußnote darunter.
- Kopfdaten: Die Marke `Angriffstest.shop` und die Kontaktadresse `kontakt@ihre-domain.de` sind weiter Platzhalter aus der Quelle.
- Hilfsdateien im Ordner: `build.py`, `fix1..4.py`, `validate.py`, `text.py`, `check.py`, `shots.sh`, `shots2.sh`, `probe.sh`, `headers.txt`. Der Umbau ist fertig eingespielt; die Skripte laufen nicht von selbst.

## Wiederherstellen des alten Stands

`cp index.vorher.html index.html`
