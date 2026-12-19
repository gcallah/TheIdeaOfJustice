# The Idea of Justice

I'll be teaching a class on this topic in spring 2027. I will outline that course here, as well as add thoughts on potential future modules.

## Editing the site

The site is plain HTML and CSS, published by GitHub Pages from `main` at
https://gcallah.github.io/TheIdeaOfJustice/.

After changing `style.css`, run `bin/bump-css-version` before committing. It
updates the `?v=` version on every page's stylesheet link, so browsers fetch the
new CSS instead of using a cached copy.

To start a new section, run `bin/new-section` with its numeral, title and
thinkers, e.g.

    bin/new-section VI "The Nineteenth Century" Hegel Marx "John Stuart Mill"

It creates the section's folder and pages, links it from the home page, and
adds a style rule per page. Background images are left for you: fill in each
`TODO` in the new style rules and page footers (see the comment at the top of
the script).

To turn a Markdown essay in a section folder into a page, run `bin/md-page`,
e.g.

    bin/md-page AncientGreece/intro.md

It writes `AncientGreece/intro.html` in the site's style. Edit the Markdown and
run it again; don't edit the generated HTML. It needs `pandoc`. (The site has a
`.nojekyll` file, so GitHub Pages serves the files as they are and doesn't try to
render the Markdown itself.)

To make a slide show of a book's episodes, write `SECTION/NAME-outline.md` and
run `bin/outline`, e.g.

    bin/outline AncientGreece/iliad-outline.md

Each `## Headline` in the Markdown becomes a page, `iliad-01.html`,
`iliad-02.html`, ..., with that episode's picture as its background and
Previous / Next links (or the arrow keys) to move between them; the script also
writes the list of episodes. With `contents: book` under the title (as for all
three books so far) the list goes on the book's own page, between its
`<!-- outline -->` and `<!-- /outline -->` lines; otherwise on a contents page
of its own, `NAME-outline.html`. Under each headline, the lines
`label:`, `image:` (a file in `images/`), `position:` (its CSS
`background-position`, optional) and `credit:` (HTML for the footer) describe
the episode; write your notes below them, replacing the `<!-- ... -->`
placeholder, and run the script again. The comment at the top of `bin/outline`
gives the details.

### Notes from the iPad

Notes for the outlines can be written anywhere and saved to the iCloud Drive
folder Documents > **IdeaOfJustice** (`~/Documents/IdeaOfJustice` on the Mac), as `.md` or `.txt` files. Head each note with its book and
chapter, e.g. `# Iliad, Book 6`, `# Antigone: Second Episode` or
`# Ethics Book II`. One file may hold several notes. A title heading with no
text under it (`# Iliad`) lets the headings after it give just the chapter
(`## Book 22`). Then:

    make inbox    # show where each note in the folder goes
    make place    # put them on their episode pages and rebuild the pages

`make place` never overwrites. A note whose heading is unclear, or whose
episode already has text, is only listed; `bin/icloud-inbox --place --append`
adds the latter after the text already there. Notes already placed are skipped.

A line `Some definitions:` followed by terms, one per line, each ending in a
colon, becomes a list; the terms still to define are printed so that they can
be filled in (only where the meaning in that book is certain; otherwise the
term stays blank).
`bin/inbox-notes` documents the heading rules.
