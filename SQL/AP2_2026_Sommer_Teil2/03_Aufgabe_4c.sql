/* Archivtabelle für geschlachtete Tiere
Aufgabe: SQL-Anweisung, mit der alle Daten der geschlachteten Tiere, der Tierkategorie und dem höchsten gewogenen Gewicht 
in die Tabelle Archiv_Tierbestand über einen Befehl archiviert werden. */

/* Test: Nur SELECT */

SELECT 
	tb.TB_ID,
	tk.TK_Kategorie,
	tb.TB_ChipNr,
	tb.TB_GebDat,
	tb.TB_SchlachtDat,
	MAX(tzi.TZI_Gewicht)
FROM Tierbestand tb
LEFT JOIN
	... tk ON tb.TB_TKID = tk.TK_ID
LEFT JOIN
	... tzi ON tb.TB_ID = tzi.TZI_TBID
WHERE
	tb.TB_SchlachtDat ... # nicht NULL
GROUP BY
	tb.TB_ID,
	tk.TK_Kategorie,
	tb.TB_ChipNr,
	tb.TB_GebDat,
	tb.TB_SchlachtDat;

/* Es gibt aktuell keine geschlachteten Tiere in Tierbestand!
ID 1001 wurde heute geschlachtet ... */

UPDATE Tierbestand
	SET TB_SchlachtDat = ...('...')  # DATUM('jetzt')
	WHERE TB_ID = ...;

/* Obige Abfrage wiederholen */
	
/* Realer Durchlauf: Archivieren */

INSERT INTO Archiv_Tierbestand (A_TBID, A_Tierkategorie, A_ChipNr, A_GebDat, A_SchlachtDat, A_MaxGewicht)
	SELECT 
		tb.TB_ID,
		tk.TK_Kategorie,
		tb.TB_ChipNr,
		tb.TB_GebDat,
		tb.TB_SchlachtDat,
		MAX(tzi.TZI_Gewicht)
	FROM ... tb
	LEFT JOIN
		... tk ON tb.TB_TKID = tk.TK_ID
	LEFT JOIN
		... tzi ON tb.TB_ID = tzi.TZI_TBID
	WHERE
		tb.TB_SchlachtDat ... # nicht NULL
	GROUP BY
		tb.TB_ID,
		tk.TK_Kategorie,
		tb.TB_ChipNr,
		tb.TB_GebDat,
		tb.TB_SchlachtDat;

		
/* Alle zugehörigen Daten der archivierten Datensätze aus den Tabellen entfernen */

/* Test */

SELECT * FROM TierZusatzInfo
	WHERE TZI_TBID IN (SELECT ... FROM Archiv_Tierbestand);

SELECT * FROM Tierbestand
	WHERE TB_ID IN (SELECT ... FROM Archiv_Tierbestand);

/* Reale Ausführung */

... FROM TierZusatzInfo
	WHERE TZI_TBID IN (SELECT ... FROM Archiv_Tierbestand);

... FROM Tierbestand
	WHERE TB_ID IN (SELECT ... FROM Archiv_Tierbestand);