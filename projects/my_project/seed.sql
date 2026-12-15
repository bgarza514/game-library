/* ==========================================================================
   seed.sql   YOUR SAMPLE ROWS                     (Part 4, Step 4 of the guide)
   The app runs this right after schema.sql, every time it starts. This is
   the data your site shows, so make it realistic.

   Requirements
     * At least 10 rows in every table.
     * Parent rows first: a row must exist before a foreign key points at it.
     * Text and dates go in single quotes: 'Ana Lopez', '2026-03-15'.
       Numbers and NULL do not.
     * A name with an apostrophe doubles it: 'O''Brien'.

   One INSERT can add many rows, separated by commas:
       INSERT INTO authors (author_id, name) VALUES
           (1, 'Jane Austen'),
           (2, 'Mary Shelley');

   Look at projects/library_example/seed.sql for a finished example.
   Write your INSERT statements below this line.
   ========================================================================== */

-- Add 10 rows to the studios tbale.
INSERT INTO studios (studio_id, studio_name, country) VALUES
    (1, 'Nintendo', 'Japan'),
    (2, 'Valve Corporation', 'United States'),
    (3, 'Rockstar Games', 'United States'),
    (4, 'Capcom', 'Japan'),
    (5, 'Naughty Dog', 'United States'),
    (6, 'Valve', 'United States'),
    (7, 'Sega', 'Japan'),
    (8, 'Ubisoft', 'France'),
    (9, 'CD Projekt Red', 'Poland'),
    (10, 'Bethesda', 'United States');

-- add 10 games to the games table.
INSERT INTO games (game_id, title, release_year, genre, studio_id) VALUES
    (1, 'The Legend of Zelda: Breath of the Wild', 2017, 'Action-adventure', 1),
    (2, 'Half-Life 2', 2004, 'First-person shooter', 2),
    (3, 'Grand Theft Auto V', 2013, 'Action-adventure', 3),
    (4, 'Resident Evil 2', 2019, 'Survival horror', 4),
    (5, 'The Last of Us Part II', 2020, 'Action-adventure', 5),
    (6, 'Portal 2', 2011, 'Puzzle-platformer', 6),
    (7, 'Sonic the Hedgehog', 1991, 'Platformer', 7),
    (8, 'Assassin''s Creed Valhalla', 2020, 'Action role-playing', 8),
    (9, 'Cyberpunk 2077', 2020, 'Action role-playing', 9),
    (10, 'The Elder Scrolls V: Skyrim', 2011, 'Action role-playing', 10);
  
-- add 10 rows to the play_sessions table.
INSERT INTO play_sessions (session_id, game_id, played_on, hours_played) VALUES
    (1, 1, '2026-01-05', 2.5),
    (2, 2, '2026-01-08', 1.0),
    (3, 3, '2026-01-12', 3.0),
    (4, 4, '2026-02-01', 1.5),
    (5, 5, '2026-02-03', 3.0),
    (6, 6, '2026-02-15', 2.5),
    (7, 7, '2026-03-02', 1.5),
    (8, 8, '2026-03-10', 4.0),
    (9, 9, '2026-03-15', 3.5),
    (10, 10, '2026-03-20', 4.0);
