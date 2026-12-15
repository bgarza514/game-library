/* ==========================================================================
   schema.sql   YOUR TABLES                        (Part 4, Step 3 of the guide)
   The app runs this file first, every time it starts.

   Requirements
     * At least 3 tables, in third normal form.
     * Every table has a primary key:      some_id INTEGER PRIMARY KEY
     * At least 2 foreign keys linking the tables:
           FOREIGN KEY (author_id) REFERENCES authors(author_id)
     * Parent tables first. A table can only point at a table created
       above it.
     * CIS 4720 also: at least one CREATE VIEW and one CREATE TRIGGER,
       added at the bottom of this file in Part 4, Step 12.

   SQLite notes, if you are used to MySQL
     * INTEGER PRIMARY KEY numbers the rows for you. No AUTO_INCREMENT.
     * Use TEXT for words and dates (dates as 'YYYY-MM-DD'), INTEGER for
       whole numbers, REAL for decimals.
     * End every statement with a semicolon.

   Look at projects/library_example/schema.sql for a finished example.
   Write your CREATE TABLE statements below this line.
   ========================================================================== */

-- Create the studios table to store information about game studios.
CREATE TABLE studios (
    studio_id INTEGER PRIMARY KEY,
    studio_name TEXT NOT NULL,
    country TEXT
);

-- Create the games table to store information about video games.
CREATE TABLE games (
    game_id INTEGER PRIMARY KEY,
    title TEXT NOT NULL,
    release_year INTEGER,
    genre TEXT,
    studio_id INTEGER,
    FOREIGN KEY (studio_id) REFERENCES studios(studio_id)
);

-- Create the play_sessions table to record the game play sessions.
CREATE TABLE play_sessions (
    session_id INTEGER PRIMARY KEY,
    game_id INTEGER,
    played_on TEXT,
    hours_played REAL,
    FOREIGN KEY (game_id) REFERENCES games(game_id) 
);

-- Create a catalog of games with their studio manes.
CREATE VIEW game_catalog AS
SELECT
    g.game_id,
    g.title,
    s.studio_name AS studio_name,
    s.country AS studio_country,
    g.release_year,
    g.genre
FROM games g
JOIN studios s ON s.studio_id = g.studio_id;
-- Avoic adding a game with a future release year.
CREATE TRIGGER check_game_release_year
BEFORE INSERT ON games
FOR EACH ROW
WHEN NEW.release_year > CAST(strftime('%Y', 'now') AS INTEGER)
BEGIN
    SELECT RAISE(ABORT, 'Release year cannot be in the future.');
END;  