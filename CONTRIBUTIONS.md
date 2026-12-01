# CSC 4480 Final Project Contributions

**Project:** Clash Royale Database

Add your individual contribution under your name before submission. Describe the work you personally completed and name the files or other deliverables you worked on. Update your entry if your work changes.

## Xavier Kolmer

I designed and implemented the five-table SQLite schema in schema.sql, including the primary and foreign keys, the composite key that prevents duplicate cards in a deck, and the constraints for battle participants and winners. I also prepared the starter seed.sql dataset and verified in VS Code that it loaded an eight-card deck and a battle into the database.

## Jack Orendac

I built the sample dataset in seed.sql to create 10 players, 20 cards, 20 decks, and 30 battles, building off of the seed starters that Xavier had made originally. The actual game has more than 20 cards, but I wanted to keep the selection small so our data had lots of crossover between decks. Each card and deck emulates the real life game (same elixir values, rarity, and name). All new rows of data I starter beyond the starters start at 10 rather than 1 more than the starters so as to not interfere with any of the tests Tyler made. Some edge cases I considered were draws (marked as NULL), players with no wins, and a card never used.

## Noah Pletcher

I wrote queries.sql to look up players, list the cards in a deck, show battle history, count wins, and rank cards by how many decks use them. I also created a demo that inserts a player, retrieves the new record, and rolls back the insert so the demo can be repeated. I ran the queries in SQLite, captured the results in Query_Results.txt, and added the SQL walkthrough to our presentation.

## Tyler Ruoff

I wrote tests.sql, which contains 13 tests. These ensure that the schema enforces the rules correctly. The first set of checks adds valid data. This includes adding a new player, a new player with the default trophy count, and a rare case in which the match ends in a draw. I then made a second round of checks, which, as expected, came back as errors. This includes adding an already existing username, a player with negative trophies and a card that costs 0 elixir. I tested other constraints to make sure the tables worked correctly. In the end, I found a logical error in the schema that allowed me to create a card that is more than 10 elixir. This is not possible in the actual game. I updated schema.sql with the correct constraint, and retested it to ensure validity.
