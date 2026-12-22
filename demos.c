#include <assert.h>
#include <stdarg.h>
#include <stdio.h>
#include <threads.h>

#include <emscripten.h>

EM_JS(void,demos_append,(__externref_t m, char *t),{
  document.getElementById(m + '_result').innerHTML += UTF8ToString(t);
})

EMSCRIPTEN_KEEPALIVE int demos_printf(__externref_t m, char *fmt, va_list as)
{
  va_list as2;
  va_copy(as2, as);
  int needed = 1 + vsnprintf(NULL, 0, fmt, as2);
  va_end(as2);
  static thread_local char *b = NULL;
  static thread_local int b_cap = 0;
  if (needed > b_cap)
  {
    char *b_new = realloc(b, needed);
    if (b_new)
    {
      b = b_new;
      b_cap = needed;
    }
  }
  int code = vsnprintf(b, b_cap, fmt, as2);
  demos_append(m,b);
  return code;
}

EMSCRIPTEN_KEEPALIVE int demos_putchar(__externref_t m, int c)
{
  char t[2] = {c, '\0'};
  demos_append(m,t);
  return c;
}

#define DEMOS_PRINTF
#define DEMOS_PUTCHAR
#define DEMOS_MODULE acr
#include "demos.inc"

#define main static acr_main
#define printf acr_printf
#define putchar acr_putchar
#include "acrostics.c"
#undef main
#undef printf
#undef putchar

EMSCRIPTEN_KEEPALIVE void acr_main_adapter(char *t, char *T, char *w, char *in)
{
  char *argv[] = {"tits", t, T, w, in};
  (void)acr_main(5, argv);
}

#include "numeroes.c"
