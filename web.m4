define(`XGH_PT_C',)dnl
define(`XGH_PT_D',)dnl
define(`XGH_PT_W',`$1')dnl
define(`XGH_PT_WC',`$1')dnl
_
dnl#define(`XGH_COPYRIGHT',
dnl#  `ifelse(
dnl#    `$#',`0',
dnl#      `errprint(`error: copyright years not defined using XGH_COPYRIGHT_YEARS')m4exit(1)',
dnl#      `define(`XGH_COPYRIGHT_YEARS',`$*')'dnl
dnl#`')'dnl
dnl#)dnl
dnl#We don't get to have a sticky footer for now because web
define(`XGH_FOOTER',)dnl
define(`XGH_NO_FOOTER',`define(`XGH_FOOTER',)')dnl
XGH_H_RESET`'dnl
m4wrap(`divert(0)dnl
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1" />
<!--<meta property="og:image" content="./meme2.jpg" />-->
<!--<meta property="og:site_name" content="Home of the greatest m4 enthusiast" />-->
<!--<link rel="icon" type="image/svg+xml" href="./logo.svg">-->
<title>XGH_WEB_TITLE - aqueduct1</title>
<style>
nav ol {
  list-style-type: none;
}
</style>
</head>
<body>')dnl
m4wrap(`divert(9)dnl
`'XGH_FOOTER(`<footer>
`'`'<hr />
`'`'<p>Copyright &copy; XGH_COPYRIGHT_YEARS Bento Borges Schirmer</p>
`'`'<p>
`'`'  I have never used generative AI in any of my production or
`'`'  contributions, for instance: code, texts, slideshow presentations,
`'`'  class scripts, presentation scripts, diagrams, charts and figures.
`'`'  Furthermore generative AI is not part of my daily life, e.g. to
`'`'  summarize, explain, learn, sketch, get ideas or correct.
`'`'</p>
`'</footer>
`'')dnl
`'</body>
`'</html>')dnl
divert(1)dnl
