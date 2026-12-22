define(`_',`ifelse(`$#',`0',`dnl#')')dnl
define(`XGH_NL',`
')dnl
_
define(`XGH_PT_C',`m4exit(`13')')dnl
define(`XGH_PT_D',`m4exit(`31')')dnl
define(`XGH_PT_W',`m4exit(`33')')dnl
define(`XGH_PT_WC',`m4exit(`34')')dnl
define(`XGH_WEB_TITLE',`m4exit(`32')')dnl
_
define(`XGH_WEB_LANG___',`en')dnl
define(`XGH_LANG_PT',`define(`XGH_WEB_LANG___',`pt-BR')XGH_C0XX($@)')dnl
_
define(`XGH_AMP',`&amp;')dnl
define(`XGH_GT',`&gt;')dnl
define(`XGH_LT',`&lt;')dnl
define(`XGH_C_EN',`&ndash;')dnl
_
define(`XGH_WEB',`$1')dnl
_
define(`XGH_CAT',`$1$2')dnl
_
define(`XGH_C0XX',`ifdef(`XGH__DECO',`XGH_CAT(defn(`XGH__DECO'),$1)(shift($@))')')dnl
define(`XGH_C1XX',`ifdef(`XGH__DECO',`XGH_CAT(defn(`XGH__DECO'),$2)(shift(shift($@)))')')dnl
define(`XGH_C2XX',`ifdef(`XGH__DECO',`XGH_CAT(defn(`XGH__DECO'),$3)(shift(shift(shift($@))))')')dnl
_
define(`XGH_',`m4exit(`67')')dnl
define(`XGH_OMEGA',
 `pushdef(`XGH__DECO',`XGH_')dnl
`'pushdef(`XGH_',`popdef(`XGH__DECO')popdef(`XGH_')')dnl
`'XGH_$1(shift($@))
')dnl
_
define(`XGH_P',`<p>XGH_NL`'$1`'XGH_NL</p>XGH_C1XX($@)')dnl
define(`XGH_A',`<a href="$1">$2</a>XGH_PT_D(`$1')')dnl
define(`XGH_A2',`XGH_A(`$2',`$1')')dnl
define(`XGH_HR',`<hr />')dnl
define(`XGH_IMG',`<img width="300px" src="./$1.$2" alt="$3">')dnl
define(`XGH_IT',`<i>$1</i>')dnl
define(`XGH_CI',`<code>$1</code>')dnl
_
define(`XGH_TOC',`<nav><ol>XGH_NL`'undivert(3)</ol></nav>`'XGH_C0XX($@)')dnl
_
define(`XGH_CR___TXT',`m4exit(`77')')dnl
define(`XGH_CR_BENTO',`define(`XGH_CR___TXT',`$1 Bento Borges Schirmer')')dnl
define(`XGH_FOOTER',`$1')dnl
define(`XGH_NO_FOOTER',`define(`XGH_FOOTER',)')dnl
_
define(`XGH_H',`<h$1>$2</h$1>')dnl
define(`XGH_H2',`XGH_PT_WC(`XGH_H_UPD(`$1')')`'<h$1 id="$2">XGH_H___CNT $3</h$1>`'XGH_PT_C(`divert(3)XGH_LIA(``#'$2',`XGH_H___CNT $3')`'divert(-1)')`'XGH_PT_D(``#'$2')')dnl
define(`XGH_H3',`<h$1 id="$2">$3</h$1>')dnl
define(`XGH_H4',`<h$1>$2</h$1>`'XGH_C2XX($@)')dnl
define(`XGH_TIT',`define(`XGH_WEB_TITLE',`$1')XGH_H(`1',`$1')XGH_C1XX($@)')dnl
_
define(`XGH_UL',`<ul>XGH_NL`'$1`'</ul>')dnl
define(`XGH_OL',`<ol>XGH_NL`'$1`'</ol>')dnl
_
define(`XGH_HUL',`XGH_H(`$1',`$2')`'XGH_NL`'XGH_UL(`$3')')dnl
define(`XGH_HUL2',`XGH_H2(`$1',`$2',`$3')`'XGH_NL`'XGH_UL(`$4')')dnl
define(`XGH_HUL3',`XGH_H3(`$1',`$2',`$3')`'XGH_NL`'XGH_UL(`$4')')dnl
_
define(`XGH_LI',`<li>XGH_NL`'$1`'XGH_NL</li>')dnl
define(`XGH_LIA',`XGH_LI(`XGH_A(`$1',`$2')')')dnl
define(`XGH_LIAL',`XGH_LIA(`$1',`$1')')dnl
define(`XGH_LIAR',`XGH_LIA(`./$1.html',`$2')')dnl
_
define(`XGH_MOVI',`<li>XGH_MOV($@)</li>')dnl
define(`XGH_MOVIX',`<li>$1`'XGH_MOV(shift(shift($@)))`'$2</li>')dnl
define(`XGH_MOV',
 `XGH_PT_W(`<a href="https://www.wikidata.org/wiki/XGH_MOV___$1___WIKIDATA">XGH_MOV___$1___TITLE (XGH_MOV___$1___YEAR)</a>')`'dnl
`'XGH_PT_D(`ifelse(`$#',`4',`https://www.wikidata.org/wiki/$2')')`'dnl
`'XGH_PT_C(`ifelse(`$#',`4',
   `define(`XGH_MOV___$1___WIKIDATA',`$2')dnl
`'`'define(`XGH_MOV___$1___YEAR',`$3')dnl
`'`'define(`XGH_MOV___$1___TITLE',`$4')dnl
`'')')
')dnl
_
define(`XGH_HAUTHOR',`<h$1>XGH_AUTHOR(shift($@))</h$1>')dnl
define(`XGH_AUTHOR_N',`XGH_PT_C(`define(`XGH_AUTHOR___$2',`$3')')`'XGH_AUTHOR___$2`'XGH_CONT2(`AUTHOR2',$@)')dnl
define(`XGH_AUTHOR_P',`$2`'XGH_CONT1(`AUTHOR2',$@)')dnl
define(`XGH_AUTHOR_R',`XGH_AUTHOR___$2`'XGH_CONT1(`AUTHOR2',$@)')dnl
_
define(`XGH_MUSIC',`XGH_MUSIC__$#($@)')dnl
define(`XGH_MUSIC__1',`$1')dnl
define(`XGH_MUSIC__2',`$1 ($2)')dnl
define(`XGH_MUSIC__3',`$1 ($2)')dnl
define(`XGH_MUSIC_NA',`<li>XGH_MUSIC($@)</li>')dnl
define(`XGH_MOOD_UL2',`ifelse(`$#',`1',`ifelse(`$1',,,`XGH_MUSIC_NA$1')',`XGH_MUSIC_NA$1`'XGH_MOOD_UL2(shift($@))')')dnl
define(`XGH_MOOD_UL',`<p>XGH_MOOD___$1:</p>ifelse(`$#',`1',,`<ul>XGH_MOOD_UL2(shift($@))</ul>')')dnl
define(`XGH_MOOD_UL1',`XGH_MOOD_UL(`$1',`(shift($@))')')dnl
define(`XGH_AUTHOR_S',`define(`XGH___AUTHOR',`XGH_AUTHOR($@)')')dnl
define(`XGH_MOODH',`<h$1>XGH_MOOD___$2</h$1>')dnl
define(`XGH_MUSIC_LI',`<li>XGH___AUTHOR XGH_C_EN XGH_MUSIC($@)</li>')dnl
_
_ Disorganized BS below IDC
_
define(`XGH_GAME',`<li>$1`'$2`'XGH_GAME___PART3`'define(`XGH_GAME___PART3')</li>')dnl
define(`XGH_GAME2',`<li>$1`'ifelse(`1',`$#',,`XGH_GAME2_(shift($@))')`'XGH_GAME___PART3`'define(`XGH_GAME___PART3')</li>')dnl
define(`XGH_GAME2_',`ifelse(`0',`$#',,`1',`$#',`XGH_GAME_LOC$1',`XGH_GAME_LOC$1`'XGH_GAME2_(shift($@))')')dnl
define(`XGH_GAME_LOC',` [$1]')dnl
define(`XGH_GAME___PART3')dnl
define(`XGH___ALPHABET',`abcdefghijklmnopqrstuvwxyz')dnl
define(`XGH___ALPHABET_U',`ABCDEFGHIJKLMNOPQRSTUVWXYZ')dnl
define(`XGH_TU',`translit(`$1',XGH___ALPHABET,XGH___ALPHABET_U)')dnl
define(`XGH_TL',`translit(`$1',XGH___ALPHABET_U,XGH___ALPHABET)')dnl
define(`XGH___FN_I',`0')dnl
define(`XGH_FN_INC',`dnl
`'define(`XGH___FN_L',substr(XGH___ALPHABET,XGH___FN_I,`1'))dnl
`'define(`XGH___FN_I',incr(XGH___FN_I))dnl
')dnl
define(`XGH_GAME_NOTE',`define(`XGH_GAME___PART3',` ($1)')dnl')dnl
define(`XGH_GAME_NOTEF',`dnl
`'XGH_PT_W(`XGH_FN_INC')`'dnl
`'XGH_PT_D(``#'fn_`'XGH___FN_L`'_rev')dnl
`'XGH_PT_D(``#'fn_`'XGH___FN_L')dnl
`'XGH_PT_W(`divert(7)<p><sup><a id="fn_`'XGH___FN_L" href="`#'fn_`'XGH___FN_L`'_rev">XGH___FN_L</a></sup> $2</p>
divert(1)')dnl
`'define(`XGH_GAME___PART3',` (`$1' <sup><a id="fn_`'XGH___FN_L`'_rev" href="`#'fn_`'XGH___FN_L">XGH___FN_L</a></sup>)')dnl')dnl
define(`XGH_GAME_LOC1',` [XGH_A(`$2',`XGH_GAME___LOC_$1')]')dnl
define(`XGH_GAME_LOC1A',` [XGH_A(`$2',`XGH_GAME___LOC_$1') (archive)]')dnl
define(`XGH_GAME_LOC1M',` [XGH_A(`$2',`XGH_GAME___LOC_$1') (mention)]')dnl
define(`XGH_GAME_ATTR___Z',`')dnl
define(`XGH_GAME_ATTR___A',`<sup> (archive)</sup>')dnl
define(`XGH_GAME_ATTR___M',`<sup> (mention)</sup>')dnl
define(`XGH_GAME_LOCC',` [XGH_A(`$4',`XGH_GAME___LOC_$1<sup>$3</sup>')XGH_GAME_ATTR___$2`'XGH_GAME_LOCC2(shift(shift(shift(shift($@)))))]')dnl
define(`XGH_GAME_ATTR___2Z',`')dnl
define(`XGH_GAME_ATTR___2A',` (archive)')dnl
define(`XGH_GAME_ATTR___2M',` (mention)')dnl
define(`XGH_GAME_LOCC2',`ifelse(1,$#,,` <sup>XGH_A(`$3',`$2')`'XGH_GAME_ATTR___2$1</sup>XGH_GAME_LOCC2(shift(shift(shift($@))))')')dnl
define(`XGH_GAME_LOCi',`define(`XGH_GAME_LOC___i',`1') [XGH_A(`$3',`XGH_GAME___LOC_$1<sup>1</sup>')XGH_GAME_ATTR___$2`'XGH_GAME_LOCi2(shift(shift(shift($@))))]')dnl
define(`XGH_GAME_LOCi2',`ifelse(1,$#,,`define(`XGH_GAME_LOC___i',incr(XGH_GAME_LOC___i)) <sup>XGH_A(`$2',`XGH_GAME_LOC___i')XGH_GAME_ATTR___2$1</sup>XGH_GAME_LOCi2(shift(shift($@)))')')dnl
_
define(`XGH_L2_',`m4exit(69)')dnl
define(`XGH_L2_I',`<li>$1</li>XGH_NL`'XGH_C1XX($@)')dnl
_ TODO deduplicate code
define(`XGH_L2_U',
 `<li>$1
`'pushdef(`XGH__DECO',`XGH_L2_')dnl
`'pushdef(`XGH_L2_',`</ul></li>popdef(`XGH__DECO')popdef(`XGH_L2_')XGH_C0XX($'`@)')dnl
`'<ul>
`'XGH_L2_$2(shift(shift($@)))
')dnl
define(`XGH_L2_L',`XGH_LIAL($1)`'XGH_NL`'XGH_C1XX($@)')dnl
define(`XGH_L2_A',`XGH_LIA($1,$2)`'XGH_NL`'XGH_C2XX($@)')dnl
define(`XGH_L2_S',`pushdef(`XGH__STACK',`$1')`'XGH_C1XX($@)')dnl
define(`XGH_A3',`XGH_A2(`$1',defn(`XGH__STACK'))`'popdef(`XGH__STACK')')dnl
define(`XGH_UL2',
 `pushdef(`XGH__DECO',`XGH_L2_')dnl
`'pushdef(`XGH_L2_',`</ul>popdef(`XGH__DECO')popdef(`XGH_L2_')XGH_C0XX($'`@)')dnl
`'<ul>
`'XGH_L2_$1(shift($@))
')dnl
_
define(`XGH_HUL4',
 `XGH_H2(`$1',`$2',`$3')
`'XGH_UL2(shift(shift(shift($@))))
')dnl
define(`XGH_HUL5',
 `XGH_H3(`$1',`$2',`$3')
`'XGH_UL2(shift(shift(shift($@))))
')dnl
_
define(`XGH_RFC_U',`https://datatracker.ietf.org/doc/html/rfc$1')dnl
_
_ Below disorganized. And above as well. The older stuff.
_
define(`XGH_CONT1',`XGH_$1(`$2',shift(shift(shift($@))))')dnl
define(`XGH_CONT2',`XGH_$1(`$2',shift(shift(shift(shift($@)))))')dnl
define(`XGH_AUTHOR_')dnl
define(`XGH_AUTHOR2',`XGH_CAT(`XGH_AUTHOR_',substr(`$1',`0',`1'))(substr(`$1',`1'),shift($@))')dnl
define(`XGH_AUTHOR',`ifelse(
  `$#',`1',`XGH_AUTHOR2(`R',$@)',
  `$#',`2',`XGH_AUTHOR2(`N',$@)',
           `XGH_AUTHOR2($@)')')dnl
define(`XGH_H_RESET',`define(`XGH_H___TOP',`1')define(`XGH_H___CNT',)')dnl
define(`XGH_H_UPD',
  `ifelse(
    XGH_H___TOP,`$1',
      `define(`XGH_H___CURR2',XGH_H___CURR)_(
      )popdef(`XGH_H___CURR')_(
      )pushdef(`XGH_H___CURR',incr(XGH_H___CURR2))_(
      )popdef(`XGH_H___CNT')_(
      )pushdef(`XGH_H___CNT',XGH_H___CNT`'XGH_H___CURR`.')_(
    )',
    eval(`$1 <' XGH_H___TOP),`1',
      `define(`XGH_H___TOP',decr(XGH_H___TOP))_(
      )popdef(`XGH_H___CURR')_(
      )popdef(`XGH_H___CNT')_(
      )XGH_H_UPD(`$1')_(
    )',
    eval(`$1 ==' XGH_H___TOP `+ 1'),`1',
      `define(`XGH_H___TOP',incr(XGH_H___TOP))_(
      )pushdef(`XGH_H___CURR',`1')_(
      )pushdef(`XGH_H___CNT',XGH_H___CNT`'`1.')_(
    )',
      `errprint(`must increase heading level one at a time')_(
      )m4exit(`1')_(
  )')'dnl
)dnl
