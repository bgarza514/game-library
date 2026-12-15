# YOUR project's names and labels. Fill these in during Part 4, Step 2 of
# the guide (docs/04-write-your-sql.md). Change only the text inside the
# quotes. projects/library_example/settings.py shows every one filled in.

SITE_NAME = "Video Game Library"            # the name at the top of every page
TAGLINE = "This site will keep track of your video games."
ICON = "controller"                            # any icon name from icons.getbootstrap.com

YOUR_NAME = "Branden Garza"
COURSE = "CIS 4720"                          # or CIS 2020
GITHUB_URL = ""                              # your repository address, once you have one

# What one row on the Browse page is called, for example "recipe" and "recipes"
ITEM = "Game"
ITEMS = "Games"

BROWSE_TITLE = "My Games"
BROWSE_INTRO = "browse your games, in order. Click a game to see its details."

DETAIL_RELATED_TITLE = "Play Sessions"
DETAIL_RELATED_EMPTY = "No play sessions recorded."

SEARCH_HINT = "Search by game title or genre"

REPORT_TITLE = "Games by Genre"
REPORT_INTRO = "This report compares the number of games in each genre in the video game library."

ADD_TITLE = "Add a game"

# One entry for each box on the Add page, in the order they should appear.
# The name must match a placeholder in queries/add.sql (name "title" fills
# :title). Leave this list empty until you reach Step 11 of Part 4.
#
#   type "text"    a text box
#   type "number"  a number box
#   type "date"    a date picker, saved as YYYY-MM-DD
#   type "select"  a dropdown, filled by the query file named in "options"
#
# Example, from the library:
#   ADD_FORM = [
#       {"name": "title", "label": "Title", "type": "text", "required": True},
#       {"name": "author_id", "label": "Author", "type": "select",
#        "options": "queries/add_options.sql", "required": True},
#       {"name": "pages", "label": "Pages", "type": "number"},
#   ]
ADD_FORM = [ {"name": "title", "label": "Game Title", "type": "text", "required": True},
    {"name": "release_year", "label": "Release Year", "type": "number", "required": True},
    {"name": "genre", "label": "Genre", "type": "text", "required": True},
    {"name": "studio_id", "label": "Studio", "type": "select",
     "options": "queries/add_options.sql", "required": True},
     ]
