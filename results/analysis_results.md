# Analyseergebnisse

Alle Geldbeträge sind in GBP (£) angegeben. Der Umsatz aus positiven Verkäufen wird nur dann berechnet, wenn die Rechnungsnummer nicht mit `C` beginnt, die Menge positiv und der Preis positiv ist. Es handelt sich nicht um den Nettoumsatz nach Retouren.

## Umsatzübersicht
- Umsatz aus positiven Verkäufen: **£10,666,702.54**
- Stornierungspositionen: **9,288**
- Importierte Datensätze in der Staging-Tabelle: **541,910**

## Umsatz nach Ländern – Top 10
| Land | Umsatz (£) |
|---|---:|
| Vereinigtes Königreich | 9,025,222.08 |
| Niederlande | 285,446.34 |
| Irland (EIRE) | 283,453.96 |
| Deutschland | 228,867.14 |
| Frankreich | 209,733.11 |
| Australien | 138,521.31 |
| Spanien | 61,577.11 |
| Schweiz | 57,089.90 |
| Belgien | 41,196.34 |
| Schweden | 38,378.33 |

Das Vereinigte Königreich erzielte ungefähr **84.6%** des Umsatzes aus positiven Verkäufen.

## Monatlicher Umsatz
| Monat | Umsatz (£) | Bestellungen |
|---|---:|---:|
| 2010-12 | 823,746.14 | 1,559 |
| 2011-01 | 691,364.56 | 1,086 |
| 2011-02 | 523,631.89 | 1,100 |
| 2011-03 | 717,639.36 | 1,454 |
| 2011-04 | 537,808.62 | 1,246 |
| 2011-05 | 770,536.02 | 1,681 |
| 2011-06 | 761,739.90 | 1,533 |
| 2011-07 | 719,221.19 | 1,475 |
| 2011-08 | 759,138.38 | 1,361 |
| 2011-09 | 1,058,590.17 | 1,837 |
| 2011-10 | 1,154,979.30 | 2,040 |
| 2011-11 | 1,509,496.33 | 2,769 |
| 2011-12 | 638,810.68 | 819 |

Der November 2011 war der umsatzstärkste Monat. Der Dezember 2011 ist unvollständig und sollte daher nicht direkt mit vollständigen Monaten verglichen werden.

## Top 10 reguläre Produkte
Spezielle bzw. nicht standardisierte Lagercodes (`DOT`, `POST`, `M`, `m`, `AMAZONFEE`, `B`, `S`) wurden ausschließlich für dieses Ranking ausgeschlossen.

| Rang | Produkt | Verkaufte Einheiten | Umsatz (£) | Durchschnittlicher Preis (£) |
|---:|---|---:|---:|---:|
| 1 | REGENCY CAKESTAND 3 TIER | 13,879 | 174,484.74 | 12.57 |
| 2 | PAPER CRAFT , LITTLE BIRDIE | 80,995 | 168,469.60 | 2.08 |
| 3 | WHITE HANGING HEART T-LIGHT HOLDER | 37,599 | 104,340.29 | 2.78 |
| 4 | PARTY BUNTING | 18,295 | 99,504.33 | 5.44 |
| 5 | JUMBO BAG RED RETROSPOT | 48,474 | 94,340.05 | 1.95 |
| 6 | MEDIUM CERAMIC TOP STORAGE JAR | 78,033 | 81,700.92 | 1.05 |
| 7 | RABBIT NIGHT LIGHT | 30,788 | 66,964.99 | 2.18 |
| 8 | PAPER CHAIN KIT 50'S CHRISTMAS | 19,355 | 64,952.29 | 3.36 |
| 9 | ASSORTED COLOUR BIRD ORNAMENT | 36,461 | 59,094.93 | 1.62 |
| 10 | CHILLI LIGHTS | 10,306 | 54,117.76 | 5.25 |

Das Produkt mit dem höchsten Umsatz war REGENCY CAKESTAND 3 TIER. PAPER CRAFT , LITTLE BIRDIE hatte unter diesen Produkten die höchste verkaufte Stückzahl. Der durchschnittliche Verkaufspreis entspricht nicht dem Gewinn, da keine Kostendaten verfügbar sind.

## Kundenanalyse
| Kunden-ID | Bestellungen | Artikel | Umsatz (£) |
|---:|---:|---:|---:|
| 14646 | 73 | 196,915 | 280,206.02 |
| 18102 | 60 | 64,124 | 259,657.30 |
| 17450 | 46 | 69,993 | 194,550.79 |
| 16446 | 2 | 80,997 | 168,472.50 |
| 14911 | 201 | 80,265 | 143,825.06 |

Transaktionen mit ungewöhnlich hohen Mengen wurden überprüft und nicht automatisch entfernt. Bevor sie als Fehler eingestuft werden, ist eine fachliche Bewertung im jeweiligen Geschäftskontext erforderlich.

## RFM-Kundensegmentierung
Referenzdatum: **2011-12-10**. Die Bewertungen reichen für Recency, Frequency und Monetary jeweils von 1 bis 5. Die RFM-Analyse umfasst ausschließlich Kunden mit einer bekannten Kunden-ID: **4,338**.

| Segment | Kunden | Durchschnittlicher Kundenumsatz (£) | Segmentumsatz (£) |
|---|---:|---:|---:|
| Champions | 965 | 6,027.76 | 5,816,792.28 |
| Loyal Customers (Treue Kunden) | 477 | 1,992.94 | 950,631.87 |
| At Risk (Abwanderungsgefährdete Kunden) | 437 | 2,068.28 | 903,838.97 |
| Hibernating (Inaktive Kunden) | 603 | 226.37 | 136,503.83 |
| Other Customers (Sonstige Kunden) | 1,856 | 594.64 | 1,103,658.95 |

Champions machten ungefähr 22.2% der RFM-Kunden aus und generierten rund 65.3% des gesamten Segmentumsatzes. Bei abwanderungsgefährdeten Kunden (At Risk) könnte sich eine gezielte Analyse zur Rückgewinnung lohnen.

## Abstimmung und Einschränkungen
Die Umsätze aller RFM-Segmente ergeben zusammen **£8,911,425.90**. Dieser Wert liegt unter dem Gesamtumsatz aus positiven Verkäufen, da Transaktionen ohne Kunden-ID keinem einzelnen Kunden zugeordnet werden können. Die Differenz beträgt ungefähr **£1,755,276.64**.

Weitere Einschränkungen:
- Die Umsatzkennzahl stellt den Umsatz aus positiven Verkäufen dar und nicht den Nettoumsatz nach Retouren.
- Fehlende Kunden-IDs werden ausschließlich bei kundenbezogenen Analysen ausgeschlossen.
- Der Ausschluss bestimmter Produktcodes ist eine bewusste analytische Entscheidung.
- Der Datensatz enthält ungewöhnlich hohe Mengen und spezielle Lagercodes. Diese wurden zur Überprüfung gekennzeichnet, aber nicht gelöscht.
- Die Grenzen der RFM-Bewertung durch `NTILE(5)` können dazu führen, dass Kunden mit identischen Werten auf benachbarte Bewertungsgruppen verteilt werden.
- Der Dezember 2011 ist unvollständig.
