/* detail.sql   DETAIL PAGE: one item, everything about it      (Part 4, Step 7 of the guide)
   Returns ONE row (or none, if the id does not exist). The first column
   after id becomes the page heading; every other column is listed below
   it with its alias as the label.
   Placeholders:  :id   the id of the row that was clicked

   The library version: projects/library_example/queries/detail.sql
   Write your SQL below this comment. */

-- Show the details of one game and its studio.
SELECT
      g.game_id AS id,
      g.title AS "Game",
      s.studio_name AS "Studio",
      s.country AS "Country",
      g.release_year AS "Release Year",
      g.genre AS "Genre"
FROM games g
JOIN studios s ON s.studio_id = g.studio_id
WHERE g.game_id = :id;