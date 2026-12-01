-- Clash Royale Database | Noah Pletcher
-- Run after schema.sql and seed.sql. Edit the example username or deck ID as needed.

-- 1. Find a player by username
SELECT PlayerID, Username, TrophyCount
FROM Player
WHERE Username = 'ArenaAtlas';

-- 2. List the cards in the Giant Starter deck
SELECT d.DeckName, c.CardName, c.Rarity, c.ElixirCost
FROM Deck AS d
JOIN DeckCard AS dc ON dc.DeckID = d.DeckID
JOIN Card AS c ON c.CardID = dc.CardID
WHERE d.DeckID = 1
ORDER BY c.CardName;

-- 3. Show ArenaAtlas's battle history
SELECT b.BattleID, b.BattleDate, opponent.Username AS Opponent,
       CASE
           WHEN b.WinnerPlayerID IS NULL THEN 'Draw'
           WHEN b.WinnerPlayerID = p.PlayerID THEN 'Win'
           ELSE 'Loss'
       END AS Result
FROM Player AS p
JOIN Battle AS b ON p.PlayerID IN (b.Player1ID, b.Player2ID)
JOIN Player AS opponent ON opponent.PlayerID = CASE
    WHEN p.PlayerID = b.Player1ID THEN b.Player2ID
    ELSE b.Player1ID
END
WHERE p.Username = 'ArenaAtlas'
ORDER BY b.BattleDate DESC, b.BattleID DESC;

-- 4. Count wins for each player, including players with zero wins
SELECT p.Username, COUNT(b.BattleID) AS Wins
FROM Player AS p
LEFT JOIN Battle AS b ON b.WinnerPlayerID = p.PlayerID
GROUP BY p.PlayerID, p.Username
ORDER BY Wins DESC, p.Username;

-- 5. Rank cards by the number of decks that contain them
-- Unused cards show zero. Cards with equal usage are listed alphabetically.
SELECT c.CardName, COUNT(dc.DeckID) AS DeckCount
FROM Card AS c
LEFT JOIN DeckCard AS dc ON dc.CardID = c.CardID
GROUP BY c.CardID, c.CardName
ORDER BY DeckCount DESC, c.CardName;

-- 6. Insert a demo player and retrieve the row
-- The savepoint makes the demo repeatable and preserves the original data.
SAVEPOINT insert_demo;
INSERT INTO Player (Username, TrophyCount)
VALUES ('DemoRoyal', 1500);

SELECT PlayerID, Username, TrophyCount
FROM Player
WHERE PlayerID = last_insert_rowid();

ROLLBACK TO insert_demo;
RELEASE insert_demo;

-- Verify that the demo row was rolled back
SELECT COUNT(*) AS DemoRowsRemaining
FROM Player
WHERE Username = 'DemoRoyal';

