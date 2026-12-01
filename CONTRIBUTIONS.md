# CSC 4480 Final Project Contributions

**Project:** Clash Royale Database

Add your individual contribution under your name before submission. Describe the work you personally completed and name the files or other deliverables you worked on. Update your entry if your work changes.

## Xavier Kolmer

I designed and implemented the five-table SQLite schema in schema.sql, including the primary and foreign keys, the composite key that prevents duplicate cards in a deck, and the constraints for battle participants and winners. I also prepared the starter seed.sql dataset and verified in VS Code that it loaded an eight-card deck and a battle into the database.

## Jack Orendac

<!-- Replace this comment with your contribution statement and the files you worked on. -->

## Noah Pletcher

<!-- Replace this comment with your contribution statement and the files you worked on. -->

## Tyler Ruoff

I wrote tests.sql, which contains 13 tests. These ensure that the schema enforces the rules correctly. The first set of checks adds valid data. This includes adding a new player, a new player with the default trophy count, and a rare case in which the match ends in a draw. I then made a second round of checks, which, as expected, came back as errors. This includes adding an already existing username, a player with negative trophies and a card that costs 0 elixir. I tested other constraints to make sure the tables worked correctly. In the end, I found a logical error in the schema that allowed me to create a card that is more than 10 elixir. This is not possible in the actual game. I updated schema.sql with the correct constraint, and retested it to ensure validity.
