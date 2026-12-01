SELECT TB_ID, TB_GebDat
FROM Tierbestand;

-- Datumsformat?

SELECT
    TB_GebDat,
    strftime('%Y', TB_GebDat)
FROM Tierbestand;

/* Zeigen Sie auch Monat und Tag in einzelnen Spalten, mit sinnvoller Beschriftung */



SELECT tk.TK_Kategorie,
	COUNT(tb.TB_ID) AS AnzahlTiere,
	/* MAX(tzi.MaxGewicht) AS SchwerstesTier,
	MAX(DATEDIFF(YEAR, tb.TB_GebDat, NOW())) AS ÄltestesTier,
	AVG(DATEDIFF(YEAR, tb.TB_GebDat, NOW())) AS DurchschnittAlter */  -- geht nicht in Sqlite
	MAX(tzi.MaxGewicht) AS SchwerstesTier,
    MAX(
        CAST(strftime('%Y', 'now') AS INTEGER)
        - CAST(strftime('%Y', tb.TB_GebDat) AS INTEGER)
    ) AS ÄltestesTier,
    ROUND(
		AVG(
			CAST(strftime('%Y', 'now') AS INTEGER)
			- CAST(strftime('%Y', tb.TB_GebDat) AS INTEGER)
		)
	, 1)	AS DurchschnittAlter
FROM
	Tierkategorie tk
LEFT JOIN
	Tierbestand tb ON tk.TK_ID = tb.TB_TKID
	AND tb.TB_SchlachtDat IS NULL
LEFT JOIN (
	SELECT TZI_TBID, MAX(TZI_Gewicht) AS MaxGewicht
	FROM TierZusatzInfo
	GROUP BY TZI_TBID) tzi
	ON tb.TB_ID = tzi.TZI_TBID
GROUP BY
	tk.TK_Kategorie;

/* Warum hier Unterabfrage?
Zum Vergleich: */

SELECT
    tk.TK_Kategorie,
    COUNT(tb.TB_ID) AS AnzahlTiere,
    MAX(tz.TZI_Gewicht) AS SchwerstesTier,
    MAX(
        CAST(strftime('%Y', 'now') AS INTEGER)
        - CAST(strftime('%Y', tb.TB_GebDat) AS INTEGER)
    ) AS ÄltestesTier,
    ROUND(
        AVG(
            CAST(strftime('%Y', 'now') AS INTEGER)
            - CAST(strftime('%Y', tb.TB_GebDat) AS INTEGER)
        ),
        1
    ) AS DurchschnittAlter
FROM Tierkategorie tk
LEFT JOIN Tierbestand tb
    ON tk.TK_ID = tb.TB_TKID
    AND tb.TB_SchlachtDat IS NULL
LEFT JOIN TierZusatzInfo tz
    ON tb.TB_ID = tz.TZI_TBID
GROUP BY tk.TK_Kategorie;

/* Zeigen Sie Tiere (ID) und Tierkategorien (TB_TKID und TK_Kategorie) */

SELECT tb.TB_ID, tb.TB_TKID, tk.TK_Kategorie
FROM ... as tb
LEFT JOIN ... as tk
	ON ... ;
	
/* Tierkategorien und Gewicht */
/* Aufgabe: Abfrage korrigieren: doppelte Einträge */

SELECT tb.TB_ID, tb.TB_TKID, tk.TK_Kategorie, tz.TZI_Gewicht
FROM Tierbestand as tb, TierZusatzInfo as tz
LEFT JOIN Tierkategorie as tk
	ON tb.TB_TKID = tk.TK_ID
LEFT JOIN TierZusatzInfo
	ON tz.TZI_TBID = tb.TB_ID;

/* Korrektur */

SELECT tb.TB_ID, tb.TB_TKID, tk.TK_Kategorie, tz.TZI_Gewicht
FROM ... AS tb
LEFT JOIN ... AS tk
	ON tb.TB_TKID = tk.TK_ID
LEFT JOIN ... AS tz
	ON tz.TZI_TBID = tb.TB_ID;

/* Nur eine Zeile pro Tier, mit dessen max. Gewicht? */

SELECT tb.TB_ID, tb.TB_TKID, tk.TK_Kategorie, MAX(tz.TZI_Gewicht) AS MaxGewicht
FROM Tierbestand AS tb
LEFT JOIN Tierkategorie AS tk
	ON tb.TB_TKID = tk.TK_ID
LEFT JOIN TierZusatzInfo AS tz
	ON tz.TZI_TBID = tb.TB_ID;


/* Korrektur mit dem richtigen GROUP BY */
/* Grundregel: Alle nicht aggregierten Spalten gehören ins GROUP BY. */
	
SELECT tb.TB_ID, tb.TB_TKID, tk.TK_Kategorie, MAX(tz.TZI_Gewicht) AS MaxGewicht
FROM Tierbestand AS tb
LEFT JOIN Tierkategorie AS tk
	ON tb.TB_TKID = tk.TK_ID
LEFT JOIN TierZusatzInfo AS tz
	ON tz.TZI_TBID = tb.TB_ID
GROUP BY
	tb.TB_ID,
	tb.TB_TKID,
	tk.TK_Kategorie;

/* Wenn ein Primärschlüssel gruppiert wird, sind viele weitere Spalten bereits eindeutig festgelegt 
und müssten logisch nicht mehr gruppiert werden. */
	
SELECT tb.TB_ID, tb.TB_TKID, tk.TK_Kategorie, MAX(tz.TZI_Gewicht) AS MaxGewicht
FROM Tierbestand AS tb
LEFT JOIN Tierkategorie AS tk
	ON tb.TB_TKID = tk.TK_ID
LEFT JOIN TierZusatzInfo AS tz
	ON tz.TZI_TBID = tb.TB_ID
GROUP BY
	... ;

/* Mit Unterabfrage */

SELECT tb.TB_ID, tb.TB_TKID, tk.TK_Kategorie, tzi.MaxGewicht
FROM Tierbestand AS tb
LEFT JOIN Tierkategorie AS tk
	ON tb.TB_TKID = tk.TK_ID
LEFT JOIN (
	SELECT
		TZI_TBID,
		MAX(TZI_Gewicht) AS MaxGewicht
	FROM TierZusatzInfo
	GROUP BY TZI_TBID
) AS tzi
	ON tzi.TZI_TBID = tb.TB_ID;
	
/* Wann braucht man eine Unterabfrage?
Es kommt darauf an, wann aggregiert wird.
Wenn man zuerst aggregiert und dann mit der aggregierten Tabelle weiterarbeitet, braucht man eine Unterabfrage, 
d. h. z. B. ein SELECT innerhalb eines JOIN.
Beispiel: Ermittle für jede Tierkategorie den Durchschnitt der maximalen Tiergewichte.

Kategorie
-> pro Tier Maximalgewicht bestimmen
-> über diese Maximalgewichte mitteln */

SELECT TK_Kategorie, AVG(MaxGewicht) AS DurchschnittMaxGewicht
FROM (
	SELECT
		tb.TB_ID,
		tk.TK_Kategorie,
		MAX(tz.TZI_Gewicht) AS MaxGewicht
	FROM Tierbestand as tb
	LEFT JOIN Tierkategorie AS tk
		ON tb.TB_TKID = tk.TK_ID
	LEFT JOIN TierZusatzInfo AS tz
		ON tz.TZI_TBID = tb.TB_ID
	GROUP BY tb.TB_ID
	) t
GROUP BY TK_Kategorie;

/* Hier gibt es allerdings nichts zu mitteln ... */

