PRAGMA foreign_keys = ON;

BEGIN;

INSERT INTO Player (PlayerID, Username, TrophyCount) VALUES
    (1, 'ArenaAtlas', 3200),
    (2, 'TowerScout', 3100);

INSERT INTO Card (CardID, CardName, Rarity, ElixirCost) VALUES
    (1, 'Knight', 'Common', 3),
    (2, 'Archers', 'Common', 3),
    (3, 'Arrows', 'Common', 3),
    (4, 'Fireball', 'Rare', 4),
    (5, 'Musketeer', 'Rare', 4),
    (6, 'Giant', 'Rare', 5),
    (7, 'Mini P.E.K.K.A', 'Rare', 4),
    (8, 'Skeletons', 'Common', 1);

INSERT INTO Deck (DeckID, PlayerID, DeckName)
VALUES (1, 1, 'Giant Starter');

INSERT INTO DeckCard (DeckID, CardID) VALUES
    (1, 1), (1, 2), (1, 3), (1, 4),
    (1, 5), (1, 6), (1, 7), (1, 8);

INSERT INTO Battle (BattleID, BattleDate, Player1ID, Player2ID, WinnerPlayerID)
VALUES (1, '2026-11-30', 1, 2, 1);

COMMIT;
