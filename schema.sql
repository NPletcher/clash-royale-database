PRAGMA foreign_keys = ON;

BEGIN;

CREATE TABLE Player (
    PlayerID INTEGER PRIMARY KEY,
    Username TEXT NOT NULL UNIQUE,
    TrophyCount INTEGER NOT NULL DEFAULT 0
        CHECK (typeof(TrophyCount) = 'integer' AND TrophyCount >= 0)
);

CREATE TABLE Deck (
    DeckID INTEGER PRIMARY KEY,
    PlayerID INTEGER NOT NULL REFERENCES Player (PlayerID),
    DeckName TEXT NOT NULL
);

CREATE TABLE Card (
    CardID INTEGER PRIMARY KEY,
    CardName TEXT NOT NULL UNIQUE,
    Rarity TEXT NOT NULL,
    ElixirCost INTEGER NOT NULL
        CHECK (typeof(ElixirCost) = 'integer' AND ElixirCost BETWEEN 1 AND 10)
);

CREATE TABLE DeckCard (
    DeckID INTEGER NOT NULL REFERENCES Deck (DeckID),
    CardID INTEGER NOT NULL REFERENCES Card (CardID),
    PRIMARY KEY (DeckID, CardID)
);

CREATE TABLE Battle (
    BattleID INTEGER PRIMARY KEY,
    BattleDate TEXT NOT NULL, -- Store dates as YYYY-MM-DD.
    Player1ID INTEGER NOT NULL REFERENCES Player (PlayerID),
    Player2ID INTEGER NOT NULL REFERENCES Player (PlayerID),
    WinnerPlayerID INTEGER REFERENCES Player (PlayerID), -- NULL means draw.
    CHECK (Player1ID <> Player2ID),
    CHECK (WinnerPlayerID IS NULL OR WinnerPlayerID IN (Player1ID, Player2ID))
);

COMMIT;

-- After loading sample data, this query should return zero rows.
-- SELECT d.DeckID, d.DeckName, COUNT(dc.CardID) AS CardCount
-- FROM Deck AS d
-- LEFT JOIN DeckCard AS dc ON dc.DeckID = d.DeckID
-- GROUP BY d.DeckID, d.DeckName
-- HAVING COUNT(dc.CardID) <> 8;
