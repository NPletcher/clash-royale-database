PRAGMA foreign_keys = ON;

BEGIN;

INSERT INTO Player (PlayerID, Username, TrophyCount) VALUES
    (1, 'ArenaAtlas', 3200),
    (2, 'TowerScout', 3100),
    (10, 'ElixirBaron', 5400),
    (11, 'HogCycleHank', 4800),
    (12, 'LogBaitLarry', 4500),
    (13, 'BalloonBella', 4100),
    (14, 'PekkaPrime', 3800),
    (15, 'ValkyrieVic', 2900),
    (16, 'KingTowerKai', 1800),
    (17, 'FreshSpawn', 600);

INSERT INTO Card (CardID, CardName, Rarity, ElixirCost) VALUES
    (1, 'Knight', 'Common', 3),
    (2, 'Archers', 'Common', 3),
    (3, 'Arrows', 'Common', 3),
    (4, 'Fireball', 'Rare', 4),
    (5, 'Musketeer', 'Rare', 4),
    (6, 'Giant', 'Rare', 5),
    (7, 'Mini P.E.K.K.A', 'Rare', 4),
    (8, 'Skeletons', 'Common', 1),
    (10, 'Ice Spirit', 'Common', 1),
    (11, 'Zap', 'Common', 2),
    (12, 'Minions', 'Common', 3),
    (13, 'Cannon', 'Common', 3),
    (14, 'Hog Rider', 'Rare', 4),
    (15, 'Valkyrie', 'Rare', 4),
    (16, 'Goblin Barrel', 'Epic', 3),
    (17, 'Baby Dragon', 'Epic', 4),
    (18, 'Balloon', 'Epic', 5),
    (19, 'Golem', 'Epic', 8),
    (20, 'The Log', 'Legendary', 2),
    (21, 'Princess', 'Legendary', 3);

INSERT INTO Deck (DeckID, PlayerID, DeckName) VALUES 
    (1, 1, 'Giant Starter'),
    (10, 1, 'Atlas Hog Cycle'),
    (11, 2, 'Scout Giant Beatdown'),
    (12, 2, 'Scout Balloon'),
    (13, 10, 'Baron Hog Valk'),
    (14, 10, 'Baron Log Bait'),
    (15, 11, 'Hank Hog 2.6'),
    (16, 11, 'Hank Hog Balloon'),
    (17, 12, 'Larry Classic Bait'),
    (18, 12, 'Larry Bait Balloon'),
    (19, 13, 'Bella Balloon Drag'),
    (20, 13, 'Bella Giant Balloon'),
    (21, 14, 'Prime Mini Control'),
    (22, 14, 'Prime Giant Double'),
    (23, 15, 'Vic Valk Control'),
    (24, 15, 'Vic Goblin Valk'),
    (25, 16, 'Kai Giant Swap'),
    (26, 16, 'Kai Mini Rush'),
    (27, 17, 'Fresh Balloon Try'),
    (28, 17, 'Fresh Princess Mix');

INSERT INTO DeckCard (DeckID, CardID) VALUES
    -- Giant Starter
    (1, 1), (1, 2), (1, 3), (1, 4), (1, 5), (1, 6), (1, 7), (1, 8),
    -- Atlas Hog Cycle: Hog Rider, Musketeer, Ice Spirit, Skeletons, Cannon, Fireball, The Log, Knight
    (10, 14), (10, 5), (10, 10), (10, 8), (10, 13), (10, 4), (10, 20), (10, 1),
    -- Scout Giant Beatdown: Giant, Musketeer, Mini P.E.K.K.A, Minions, Arrows, Zap, Skeletons, Baby Dragon
    (11, 6), (11, 5), (11, 7), (11, 12), (11, 3), (11, 11), (11, 8), (11, 17),
    -- Scout Balloon: Balloon, Baby Dragon, Minions, Knight, Arrows, Fireball, Ice Spirit, Cannon
    (12, 18), (12, 17), (12, 12), (12, 1), (12, 3), (12, 4), (12, 10), (12, 13),
    -- Baron Hog Valk: Hog Rider, Valkyrie, Musketeer, Ice Spirit, Skeletons, Zap, Fireball, Cannon
    (13, 14), (13, 15), (13, 5), (13, 10), (13, 8), (13, 11), (13, 4), (13, 13),
    -- Baron Log Bait: Goblin Barrel, Princess, Knight, The Log, Ice Spirit, Cannon, Fireball, Archers
    (14, 16), (14, 21), (14, 1), (14, 20), (14, 10), (14, 13), (14, 4), (14, 2),
    -- Hank Hog 2.6: Hog Rider, Musketeer, Ice Spirit, Skeletons, Cannon, Fireball, The Log, Archers
    (15, 14), (15, 5), (15, 10), (15, 8), (15, 13), (15, 4), (15, 20), (15, 2),
    -- Hank Hog Balloon: Hog Rider, Balloon, Valkyrie, Minions, Zap, Arrows, Skeletons, Musketeer
    (16, 14), (16, 18), (16, 15), (16, 12), (16, 11), (16, 3), (16, 8), (16, 5),
    -- Larry Classic Bait: Goblin Barrel, Princess, Knight, The Log, Zap, Minions, Valkyrie, Fireball
    (17, 16), (17, 21), (17, 1), (17, 20), (17, 11), (17, 12), (17, 15), (17, 4),
    -- Larry Bait Balloon: Goblin Barrel, Balloon, Princess, Valkyrie, Arrows, The Log, Ice Spirit, Musketeer
    (18, 16), (18, 18), (18, 21), (18, 15), (18, 3), (18, 20), (18, 10), (18, 5),
    -- Bella Balloon Drag: Balloon, Baby Dragon, Valkyrie, Minions, Zap, Fireball, Archers, Skeletons
    (19, 18), (19, 17), (19, 15), (19, 12), (19, 11), (19, 4), (19, 2), (19, 8),
    -- Bella Giant Balloon: Giant, Balloon, Musketeer, Minions, Zap, Arrows, Ice Spirit, Mini P.E.K.K.A
    (20, 6), (20, 18), (20, 5), (20, 12), (20, 11), (20, 3), (20, 10), (20, 7),
    -- Prime Mini Control: Mini P.E.K.K.A, Valkyrie, Musketeer, Cannon, The Log, Fireball, Skeletons, Hog Rider
    (21, 7), (21, 15), (21, 5), (21, 13), (21, 20), (21, 4), (21, 8), (21, 14),
    -- Prime Giant Double: Giant, Mini P.E.K.K.A, Baby Dragon, Archers, Arrows, Zap, Knight, Minions
    (22, 6), (22, 7), (22, 17), (22, 2), (22, 3), (22, 11), (22, 1), (22, 12),
    -- Vic Valk Control: Valkyrie, Knight, Archers, Musketeer, Cannon, Fireball, The Log, Skeletons
    (23, 15), (23, 1), (23, 2), (23, 5), (23, 13), (23, 4), (23, 20), (23, 8),
    -- Vic Goblin Valk: Goblin Barrel, Valkyrie, Princess, Hog Rider, Ice Spirit, Zap, Minions, Archers
    (24, 16), (24, 15), (24, 21), (24, 14), (24, 10), (24, 11), (24, 12), (24, 2),
    -- Kai Giant Swap: Knight, Archers, Giant, Minions, Arrows, Fireball, Baby Dragon, Musketeer
    (25, 1), (25, 2), (25, 6), (25, 12), (25, 3), (25, 4), (25, 17), (25, 5),
    -- Kai Mini Rush: Mini P.E.K.K.A, Hog Rider, Knight, Skeletons, Minions, Zap, Arrows, Archers
    (26, 7), (26, 14), (26, 1), (26, 8), (26, 12), (26, 11), (26, 3), (26, 2),
    -- Fresh Balloon Try: Balloon, Giant, Knight, Archers, Minions, Arrows, Zap, Skeletons
    (27, 18), (27, 6), (27, 1), (27, 2), (27, 12), (27, 3), (27, 11), (27, 8),
    -- Fresh Princess Mix: Princess, Goblin Barrel, Baby Dragon, Archers, Knight, Skeletons, Zap, Fireball
    (28, 21), (28, 16), (28, 17), (28, 2), (28, 1), (28, 8), (28, 11), (28, 4);

INSERT INTO Battle (BattleID, BattleDate, Player1ID, Player2ID, WinnerPlayerID) VALUES 
    (1, '2026-11-30', 1, 2, 1),
    (10, '2026-11-01', 10, 11, 10),
    (11, '2026-11-02', 12, 13, 12),
    (12, '2026-11-03', 14, 15, 14),
    (13, '2026-11-04', 16, 17, NULL),
    (14, '2026-11-05', 1, 16, 1),
    (15, '2026-11-06', 2, 17, 2),
    (16, '2026-11-07', 10, 12, 10),
    (17, '2026-11-08', 11, 13, 11),
    (18, '2026-11-09', 1, 14, 14),
    (19, '2026-11-10', 15, 16, 15),
    (20, '2026-11-11', 10, 1, 10),
    (21, '2026-11-12', 12, 11, NULL),
    (22, '2026-11-13', 13, 17, 13),
    (23, '2026-11-14', 2, 14, 2),
    (24, '2026-11-15', 10, 13, 10),
    (25, '2026-11-16', 11, 15, 11),
    (26, '2026-11-17', 16, 2, 2),
    (27, '2026-11-18', 1, 12, 12),
    (28, '2026-11-19', 14, 13, NULL),
    (29, '2026-11-20', 17, 15, 15),
    (30, '2026-11-21', 10, 14, 14),
    (31, '2026-11-22', 11, 1, 1),
    (32, '2026-11-23', 12, 15, 12),
    (33, '2026-11-24', 16, 13, 13),
    (34, '2026-11-25', 2, 1, 2),
    (35, '2026-11-26', 10, 11, 11),
    (36, '2026-11-27', 17, 1, 1),
    (37, '2026-11-28', 12, 10, 10),
    (38, '2026-11-29', 15, 2, 15);    

COMMIT;
