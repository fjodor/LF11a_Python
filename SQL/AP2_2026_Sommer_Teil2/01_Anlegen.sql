/* Leere DB öffnen */

CREATE TABLE Tierkategorie (
	TK_ID INTEGER PRIMARY KEY,
	TK_Kategorie TEXT NOT NULL
);

INSERT INTO Tierkategorie (TK_ID, TK_Kategorie)
VALUES
	('1', 'Kühe'),
	('2', 'Schweine'),
	('3', 'Hühner');

CREATE TABLE Tierbestand (
    TB_ID           INTEGER PRIMARY KEY,
    TB_TKID         INTEGER,
    TB_ChipNr       TEXT NOT NULL,
    TB_GebDat       DATE NOT NULL,
    TB_SchlachtDat  DATE,

    FOREIGN KEY (TB_TKID)
        REFERENCES Tierkategorie (TK_ID)
);

INSERT INTO Tierbestand (TB_ID, TB_TKID, TB_ChipNr, TB_GebDat, TB_SchlachtDat)
VALUES
	('1001', '2', 'S03-333-567', '2022-01-03', NULL),
	('1002', '2', 'S03-343-566', '2022-01-05', NULL),
	('1003', '1', 'K77-899988', '2021-08-12', NULL),
	('1004', '2', 'S12-222-322', '2024-11-03', NULL);

CREATE TABLE TierZusatzInfo (
	TZI_ID			INTEGER PRIMARY KEY,
	TZI_TBID		INTEGER,
	TZI_ErfasstAm	DATE NOT NULL,
	TZI_Gewicht		INTEGER,
	TZI_Bemerkung	TEXT,
	
	FOREIGN KEY (TZI_TBID)
		REFERENCES Tierbestand (TB_ID)
);

INSERT INTO TierZusatzInfo (TZI_ID, TZI_TBID, TZI_ErfasstAm, TZI_Gewicht, TZI_Bemerkung)
VALUES
	('1', '3', '2026-02-12', '334', 'ohne Befund'),
	('2', '1', '2026-02-12', '655', 'ohne Befund'),
	('3', '3', '2026-03-11', '342', 'schläfrig'),
	('4', '3', '2026-04-12', '344', 'ohne Befund');

-- Archiv_Tierbestand anlegen

CREATE TABLE Archiv_Tierbestand (
	A_TBID INTEGER PRIMARY KEY, 
	A_Tierkategorie TEXT NOT NULL, 
	A_ChipNr TEXT NOT NULL, 
	A_GebDat DATE NOT NULL, 
	A_SchlachtDat DATE NOT NULL, 
	A_MaxGewicht INTEGER);
	
INSERT INTO Archiv_Tierbestand (A_TBID, A_Tierkategorie, A_ChipNr, A_GebDat, A_SchlachtDat, A_MaxGewicht)
VALUES
	('505', 'Schweine', 'S02-333-322', '2020-04-01', '2023-04-01', '466'),
	('506', 'Schweine', 'S02-343-166', '2021-05-05', '2023-04-01', '578'),
	('508', 'Kühe', 'K55-899777', '2021-05-05', '2023-04-05', '712');

