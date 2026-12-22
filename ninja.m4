define(`XGH_CC',`clang -ferror-limit=1 -fcolor-diagnostics')dnl
dnl # define(`XGH_CC',`gcc -fmax-errors=1')dnl
rule regen
  command=m4 $in > $out
  generator=1
rule m4
  depfile=$out.d
  deps=gcc
  command= m4 -di $in 2>&1 > $out $
         | awk '$$0~/m4debug: input read.*/{print $$5;next}$$0!~/m4debug: input.*/{print>"/dev/stderr"}' $
         | sort | uniq | xargs echo "$out:" > $out.d

rule m42
  command=set -o pipefail; m4 $arg $in | sed "s/@aq@/'/g" > $out

rule ragel
  depfile=$out.d
  deps=gcc
  command= ragel -G2 $in && sed -n 's/^#line .* \(.*\)$$/\1/p' $out $
         | grep -v $out | sort | uniq | xargs echo '$out:' > $out.d

rule ragelsvg
  command= ragel -pV $in | dot -Tsvg > $out

#rule cc
#  depfile=$out.d
#  deps=gcc
#  command=cc -MM -MG -MF $out.d $cflags -cc
rule cc2
  depfile=$out.d
  deps=gcc
  command=XGH_CC -MMD -MF $out.d -fdiagnostics-color=always $cflags -o $out $in
rule cce
  command=tcc $cflags -run $in > $out

build build.ninja: regen ninja.m4
build json_xgh.c: ragel json_xgh.rl
build json_xgh: cc2 json_xgh.c
  cflags=-DIS_JSON_XGH_MAIN
#build acme_xgh.rh: m4 profile.m4 acme_xgh.m4
#build acme_xgh.h: ragel acme_xgh.rh
#build vrum: cc2 vrum.c | acme_xgh.h

build uri_xgh.c: ragel uri_xgh.rl
build uri_xgh: cc2 uri_xgh.c

# Website

rule arb
  command=$cmd1 $in $cmd2 $out $cmd3

dnl # define(`PAGE_XS',`define(`X',`$1')`'X(home,index)`'undefine(`X')')dnl

# TODO warnings

define(`XGH_PAGE_',)dnl
define(`XGH_PAGE_XS2',`XGH_PAGE_$1(shift($@))')dnl
define(`XGH_PAGE_XS',`XGH_PAGE_XS2(
  `CW', `movies',
  `CW', `vehicle-building-games',
   `W', `not_found',
  `CW', `programming',
   `W', `bookmarks',
  `CW', `dead',
  `CW', `music',
   `WS',`demos',`acrostics.m4xs',
)')dnl


define(`XGH_DEFINE1',`define(`XGH_PAGE_$1',`$2`'XGH_PAGE_$'`2(shift(shift($'`@)))')')dnl
define(`XGH_DEFINE2',`define(`XGH_PAGE_$1',`$2`'XGH_PAGE_$'`3(shift(shift(shift($'`@))))')')dnl

XGH_DEFINE1(`W',`build web/$1.html: m42 base.m4 web.m4 $1.m4
')dnl
XGH_DEFINE1(`CW',`build web/$1.html: m42 base.m4 collect.m4 $1.m4 web.m4 $1.m4
')dnl
XGH_DEFINE2(`WS',`build $1.html: m42 base.m4 web.m4 $1.m4 | $2
')dnl

XGH_PAGE_XS

build web/meme2.jpg: arb web/meme.jpg
  cmd1=magick
  cmd2=-resize 1200x627 -quality 100 -background "rgb(244,242,238)" -gravity center -extent 1200x627

# TODO add my favorite coffee meme

XGH_DEFINE1(`W', ` $1.m4')dnl
XGH_DEFINE1(`CW',` $1.m4')dnl
XGH_DEFINE2(`WS',` $1.m4')dnl

build web/index.html: arb base.m4 dump.m4 home.m4 XGH_PAGE_XS | uri_xgh web.m4
  cmd1=m4
  cmd2=| ./uri_xgh | m4 base.m4 web.m4 - home.m4 | sed "s/@aq@/'/g" >

rule cc3
  command=XGH_CC -Wpedantic -Wall -Wextra -Wshadow -g3 -Og -fsanitize=address,undefined,bounds $in -o $out

build acrostics.rl: m42 acrostics.m4 | acrostics.m4xs
build acrostics.c: ragel acrostics.rl
build acrostics: cc3 acrostics.c
# build acrostics.svg: ragelsvg acrostics.rl

rule emscr
  command = emcc --shell-file=$shell $
                 -mreference-types $
  	         -sWASM=0 $
                 -sEXPORTED_FUNCTIONS=_free $
                 -sEXPORTED_RUNTIME_METHODS=stringToNewUTF8,UTF8ToString $
                 -Wpedantic -Wall -Wextra $
                 -Oz -flto $
                 -fcolor-diagnostics $
                 $in -o $out

rule emscr2
  command = emcc $cflags $
                 -mreference-types $
                 -Wpedantic -Wall -Wextra $
                 -Oz -flto $
                 -fcolor-diagnostics $
                 $in -o $out

build web/portfolio.html | web/demos.js: emscr demos.c | numeroes.c demos.html acrostics.c demos.inc
  shell=demos.html

# lazy ass shit shit shit shit shit shit shit fuck
#build numeroes.o: emscr2 numeroes.c | demos.inc
#  gay=cd lab1t1-numeroes; pwd;
#  sex=../
  
# vim: syntax=ninja
