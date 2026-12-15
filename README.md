# E-Commerce-Vertriebs- und Kundenanalyse mit PostgreSQL

## 📊 Power BI Dashboard

Erkunden sie das Power BI dashboard das für dieses Projekt erzeugt wurde

**[Download the Power BI Dashboard (.pbix)](dashboard/ecommerce_dashboard.pbix)**

### Umsatz Analyse
![Power BI Umsatzanalyse](dashboard/Umsatz%20Analyse.png)


### Kunden und RFM Analyse
![Power BI Kundenanalyse](dashboard/Kunden%20Analyse.png)
---

## Projektübersicht
Dieses Projekt analysiert den UCI-Datensatz „Online Retail II“ (2010–2011) mithilfe von PostgreSQL. Es demonstriert SQL-Kenntnisse anhand von Datenqualitätsprüfungen, Umsatzanalysen, Produktperformance, Kundenanalysen, monatlichen Umsatzentwicklungen und einer RFM-Kundensegmentierung.

## Geschäftliche Fragestellungen
- Wie hoch war der erzielte Umsatz aus positiven Verkäufen?
- Welche Länder und Produkte generierten den höchsten Umsatz?
- Wie hat sich der Umsatz von Monat zu Monat entwickelt?
- Welche Kunden haben am meisten zum Gesamtumsatz beigetragen?
- Welche Kundensegmente sind besonders wertvoll oder möglicherweise abwanderungsgefährdet?

## Datensatz
- Quelle: [UCI Machine Learning Repository – Online Retail II](https://archive.ics.uci.edu/dataset/502/online+retail+ii)
- Zeitraum: Tabellenblatt 2010–2011
- Importierte Datensätze im Staging-Bereich: 541.910
- Währung: GBP (£)
- Verwendeter CSV-Dateiname: `online_retail_2010_2011.csv`

Der Datensatz ist nicht in diesem Repository enthalten. Weitere Informationen befinden sich in `data/README.md`.

## Verwendete Tools
PostgreSQL, DBeaver, SQL, Git und GitHub, Power BI

## Repository-Struktur
```text
ecommerce-sql-data-analysis/
├── data/README.md
├── sql/
│   ├── 01_database_setup.sql
│   ├── 02_data_cleaning_and_quality_checks.sql
│   ├── 03_data_transformation.sql
│   ├── 04_sales_analysis.sql
│   ├── 05_customer_analysis.sql
│   ├── 06_product_analysis.sql
│   └── 07_advanced_rfm_analysis.sql
├── results/analysis_results.md
├── dashboard/README.md
│   ├── ecommerce_dashboard
│   ├── Umsatz Analyse.png
│   ├── Kunden Analyse.png
└── README.md
```

## Datenaufbereitung
Der ursprüngliche Datenimport bleibt unverändert in der Tabelle `staging_online_retail` erhalten. Die bereinigte Analysetabelle heißt `online_retail_clean`.

Bei der Datenbereinigung werden Leerzeichen aus Textfeldern entfernt, Mengen in Ganzzahlen umgewandelt, Rechnungsdaten konvertiert, Preise in das Format `NUMERIC(12,2)` überführt und fehlende Kunden-IDs als NULL beibehalten.

Die SQL-Skripte setzen voraus, dass beide Tabellen bereits in der Datenbank `ecommerce_analysis` vorhanden sind. Der CSV-Import wurde über DBeaver durchgeführt. Vor dem erneuten Ausführen von Tabellenerstellungsbefehlen sollten die entsprechenden Kommentare und Hinweise überprüft werden.

## Wichtigste Ergebnisse
- Umsatz aus positiven Verkäufen: **10.666.702,54 £**
- Umsatz im Vereinigten Königreich: **9.025.222,08 £** (ca. 84,6 %)
- Umsatzstärkster Monat: **November 2011 (1.509.496,33 £)**
- Umsatzstärkstes reguläres Produkt: **REGENCY CAKESTAND 3 TIER (174.484,74 £)**
- RFM-Kunden mit vorhandener Kunden-ID: **4.338**
- Champions: **965 Kunden**, die zusammen einen Umsatz von ca. **5,82 Millionen £** generierten.

Detaillierte Ergebnisse sind in `results/analysis_results.md` dokumentiert.

## Demonstrierte SQL-Kenntnisse
Filterung von Daten, Aggregationen, GROUP BY, HAVING, Sortierung, Datumsfunktionen, CTEs, `LAG()`, `NTILE()`, `CASE WHEN` sowie sichere Divisionen mithilfe von `NULLIF()`.

## Analytische Definitionen und Einschränkungen
1. Der Umsatz aus positiven Verkäufen umfasst Datensätze, bei denen die Rechnungsnummer nicht mit `C` beginnt, die Menge größer als 0 ist und der Preis ebenfalls über 0 liegt. Es handelt sich nicht um den Nettoumsatz nach Berücksichtigung von Rücksendungen.
2. Stornierungen sowie Datensätze mit nicht positiven Mengen oder Preisen werden bei der Analyse positiver Verkäufe ausgeschlossen, aber nicht gelöscht.
3. Fehlende Kunden-IDs bleiben in der Umsatzanalyse erhalten, können jedoch nicht in die kundenbezogene RFM-Analyse einbezogen werden.
4. Bei der Produktrangliste werden identifizierte Sondercodes ausgeschlossen: `DOT`, `POST`, `M`, `m`, `AMAZONFEE`, `B` und `S`.
5. Für die RFM-Analyse wird das feste Referenzdatum **10.12.2011** verwendet.
6. Der Dezember 2011 ist unvollständig und sollte daher nicht direkt mit vollständigen Monaten verglichen werden.
7. `NTILE(5)` erstellt Gruppen mit ungefähr gleicher Anzahl an Datensätzen. Bei identischen Werten können Datensätze an den Gruppengrenzen unterschiedlichen Gruppen zugeordnet werden.

## Ausführung des Projekts
1. Eine Verbindung zur PostgreSQL-Datenbank `ecommerce_analysis` erstellen und herstellen.
2. Das CSV-Tabellenblatt für den Zeitraum 2010–2011 in die Tabelle `staging_online_retail` importieren.
3. Die Zuordnung der Spalten im Staging-Bereich überprüfen.
4. Die SQL-Dateien in numerischer Reihenfolge überprüfen und ausführen.
5. Ergebnisexporte oder Screenshots des Dashboards in den entsprechenden Ordnern speichern.
6. Ergebnisse der Analyse in Power BI visuell Darstellen
7. Alle Daten auf Github hochladen
8. Repository mit Portfolio verbinden 

## Autor
SQL-Portfolio-Projekt, entwickelt als praxisorientierter Nachweis von Kenntnissen in PostgreSQL und Datenanalyse.
