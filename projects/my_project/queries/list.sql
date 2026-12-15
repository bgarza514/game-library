/* list.sql   BROWSE PAGE: every item in a table      (Part 4, Step 6 of the guide)
   Returns many rows. Must include a column named id: the page hides it
   and uses it to link each row to its detail page. Every other column
   is shown, with its alias as the column heading.
   Placeholders: none.

   The library version: projects/library_example/queries/list.sql
   Write your SQL below this comment. */

-- show each game with the studio name, ordered by the newest releases first.
SELECT
    g.game_id AS id,
    g.title AS "Game",
    s.studio_name AS "Studio",
    g.release_year AS "Release Year",
    g.genre AS "Genre"
FROM games g
JOIN studios s ON s.studio_id = g.studio_id
ORDER BY g.release_year DESC;
