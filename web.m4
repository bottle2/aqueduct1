define(`XGH_PT_C',)dnl
define(`XGH_PT_D',)dnl
define(`XGH_PT_W',`$1')dnl
define(`XGH_PT_WC',`$1')dnl
_
XGH_H_RESET`'dnl
_
m4wrap(`divert(0)dnl
<!DOCTYPE html>
<html lang="XGH_WEB_LANG___">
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
/* https://css-tricks.com/a-clever-sticky-footer-technique/ */
html, body {
  height: 100%;
}
body > footer {
  position: sticky;
  top: 100vh;
  margin-bottom: 16px;
}
/* https://stackoverflow.com/questions/41173185/sticky-footer-adds-scroll-bar */
body h1:first-of-type {
  margin-top: 0;
  padding-top: 21.44px;
}
body {
  margin-top: 0;
}
</style>
</head>
<body>')dnl
m4wrap(`divert(9)dnl
`'XGH_FOOTER(`<footer>
`'`'<hr />
`'`'<p>Copyright &copy; XGH_CR___TXT</p>
`'</footer>
`'')dnl
`'</body>
`'</html>')dnl
divert(1)dnl
