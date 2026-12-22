#define DEMOS_CAT2(A,B) A##B
#define DEMOS_CAT(A,B) DEMOS_CAT2(A,B)
#define DEMOS_STRFY2(A) #A
#define DEMOS_STRFY(A) DEMOS_STRFY2(A)
#define DEMOS_SEX DEMOS_CAT(DEMOS_MODULE,_suckcock)
#define DEMOS_FUCK(...) EM_JS(__VA_ARGS__)

#if defined(DEMOS_GETCHAR) | defined(DEMOS_UNGETC)
#define DEMOS_WANT_INPUT
#include <stdio.h>
#define DEMOS_INPUT        DEMOS_CAT(DEMOS_MODULE,_input)
#define DEMOS_INPUT_SO_FAR DEMOS_CAT(DEMOS_MODULE,_input_so_far)
#endif

DEMOS_FUCK(__externref_t,DEMOS_SEX,(void),{
  return DEMOS_STRFY(DEMOS_MODULE);
})

#ifdef DEMOS_PRINTF
#undef DEMOS_PRINTF
#include <stdarg.h>
EMSCRIPTEN_KEEPALIVE int DEMOS_CAT(DEMOS_MODULE,_printf)(char *fmt, ...)
{
  va_list as; 
  va_start(as, fmt);
  int code = demos_printf(DEMOS_SEX(), fmt, as);
  va_end(as);
  return code;
}
#endif

#ifdef DEMOS_PUTCHAR
#undef DEMOS_PUTCHAR
EMSCRIPTEN_KEEPALIVE int DEMOS_CAT(DEMOS_MODULE,_putchar)(int c)
{
  return demos_putchar(DEMOS_SEX(),c);
}
#endif

#ifdef DEMOS_GETCHAR
#undef DEMOS_GETCHAR
EMSCRIPTEN_KEEPALIVE int DEMOS_CAT(DEMOS_MODULE,_getchar)(void)
{
  if ('\0' == DEMOS_INPUT[DEMOS_INPUT_SO_FAR])
    return EOF;
  else
    return DEMOS_INPUT[DEMOS_INPUT_SO_FAR++];
}
#endif

#ifdef DEMOS_UNGETC
#undef DEMOS_UNGETC
#include <assert.h>
EMSCRIPTEN_KEEPALIVE int DEMOS_CAT(DEMOS_MODULE,_ungetc)(int c, FILE *s)
{
  assert(stdin == s);
  if (EOF == c || !DEMOS_INPUT_SO_FAR)
    return EOF;
  else
  {
    DEMOS_INPUT[--DEMOS_INPUT_SO_FAR] = (unsigned char)c;
    return c;
  }
}
#endif

#ifdef DEMOS_WANT_INPUT
# undef DEMOS_WANT_INPUT
# undef DEMOS_INPUT
# undef DEMOS_INPUT_SO_FAR
#endif

#undef DEMOS_FUCK
#undef DEMOS_SEX
#undef DEMOS_STRFY
#undef DEMOS_CAT
#undef DEMOS_CAT2
#undef DEMOS_MODULE
