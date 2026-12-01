-- tests.sql
-- Run after schema.sql and seed.sql (need schema and the data).
-- "ERROR" means the database rejects it, which means the rule is working.

PRAGMA foreign_keys = ON;


-- Tests that work 

-- Test 1: Add a new player
INSERT INTO Player (PlayerID, Username, TrophyCount) VALUES (3, 'TestPlayer', 2500); -- works

-- Test 2: Add a player without a trophy count
INSERT INTO Player (PlayerID, Username) VALUES (4, 'NewPlayer');
SELECT * FROM Player WHERE PlayerID = 4; 
-- trophy count is 0 (defaults to this so it works)

-- Test 3: Record a battle that ended in a draw (has no winner)
INSERT INTO Battle (BattleID, BattleDate, Player1ID, Player2ID, WinnerPlayerID)
VALUES (2, '2026-12-01', 3, 4, NULL);  
-- Works

-- Test 4: Show every card in the Giant Starter deck
-- Expecting 8 rows
SELECT d.DeckName, c.CardName, c.ElixirCost
FROM Deck d
JOIN DeckCard dc ON d.DeckID = dc.DeckID
JOIN Card c ON dc.CardID = c.CardID
WHERE d.DeckID = 1;
-- Success



-- Tests that fail

-- Test 5: Username that's already taken
INSERT INTO Player (PlayerID, Username, TrophyCount) VALUES (5, 'ArenaAtlas', 100);
-- ERROR (UNIQUE constraint failed)

-- Test 6: Negative trophies
INSERT INTO Player (PlayerID, Username, TrophyCount) VALUES (6, 'BadTrophies', -50);
-- ERROR (CHECK constraint failed)

-- Test 7: Card that costs 0 elixir
INSERT INTO Card (CardID, CardName, Rarity, ElixirCost) VALUES (9, 'Free Card', 'Common', 0);
-- ERROR (CHECK constraint failed)

-- Test 8: Deck for a player that doesn't exist
INSERT INTO Deck (DeckID, PlayerID, DeckName) VALUES (2, 999, 'Ghost Deck');
-- ERROR (FOREIGN KEY constraint failed)

-- Test 9: Same card added to the same deck twice (Knight is already in deck 1)
INSERT INTO DeckCard (DeckID, CardID) VALUES (1, 1);
-- ERROR (UNIQUE constraint failed)

-- Test 10: A player battling themselves
INSERT INTO Battle (BattleID, BattleDate, Player1ID, Player2ID, WinnerPlayerID)
VALUES (3, '2026-12-01', 1, 1, 1);
-- ERROR (CHECK constraint failed)

-- Test 11: Winner who wasn't in the battle (player 3 didn't play)
INSERT INTO Battle (BattleID, BattleDate, Player1ID, Player2ID, WinnerPlayerID)
VALUES (4, '2026-12-01', 1, 2, 3);
-- ERROR (CHECK constraint failed)

-- Test 12: Delete a player who is in a battle
DELETE FROM Player WHERE PlayerID = 1;
-- ERROR (FOREIGN KEY constraint failed)


-- Test 13: THERE WAS A LOGIC ERROR WITH THIS TEST!
INSERT INTO Card (CardID, CardName, Rarity, ElixirCost)
VALUES (9, 'Mega Card', 'Epic', 11);

SELECT * FROM Card WHERE CardID = 9;
-- ERROR (CHECK constraint failed) for the insert
-- Previous to this test, you could create a card that is over 10 elixir. Since this is 
-- not possible in the game, I updated the schema, and the test now gives an error, as it should.


-- Removes the test data from Tests 1-3, so the database is back to the seed data.
DELETE FROM Battle WHERE BattleID = 2;
DELETE FROM Player WHERE PlayerID IN (3, 4);
DELETE FROM Card WHERE CardID = 9;
