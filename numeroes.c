#include <emscripten.h>

static char *noes_input;
static size_t noes_input_so_far;

#define DEMOS_MODULE noes
#define DEMOS_GETCHAR
#define DEMOS_UNGETC
#define DEMOS_PRINTF
#include "demos.inc"

#define _mem_h_
#define m_aloca(N) malloc(N)
#define m_libera(P) free(P)

#define getchar noes_getchar
#define ungetc  noes_ungetc
#define printf  noes_printf

#define pilha_cria    noes_pilha_cria
#define pilha_push    noes_pilha_push
#define pilha_vazia   noes_pilha_vazia
#define pilha_pop     noes_pilha_pop
#define pilha_esvazia noes_pilha_esvazia

#define main noes_main

#define num_ok noes_num_ok

#include "lab1t1-numeroes/main.c"
#include "lab1t1-numeroes/numerao.c"
#include "lab1t1-numeroes/pilha.c"

EMSCRIPTEN_KEEPALIVE int noes_main_adapter(char *input)
{
  noes_input = input;
  noes_input_so_far = 0;
  tamanho_trecho = 1;
  trecho_lido = NULL;
  operacao = NULL;
  operandos = NULL;
  return noes_main();
}
