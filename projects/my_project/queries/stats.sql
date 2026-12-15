/* stats.sql   HOME PAGE: the numbers across the top      (Part 4, Step 5 of the guide)
   Returns ONE row. Each column becomes one number on the page, and the
   column's alias (the name after AS, in double quotes) is its label.
   Placeholders: none.
   Each number comes from its own small SELECT inside parentheses,
   called a subquery.

   The library version: projects/library_example/queries/stats.sql
   Write your SQL below this comment. */

-- show the total number of studios, games, and play sessions, and the average hours played.
SELECT
   (SELECT COUNT(*) FROM games) AS "Total Games",
    (SELECT COUNT(*) FROM studios) AS "Total Studios",
    (SELECT COUNT(*) FROM play_sessions) AS "Total Play Sessions",
    (SELECT ROUND(AVG(hours_played), 2) FROM play_sessions) AS "Average Hours Played";
      