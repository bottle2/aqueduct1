changecom(`//m4e',`//m4s')dnl
include(`acrostics.m4xs')dnl
define(`N',`
')dnl
define(`AU',`ABCDEFGHIJKLMNOPQRSTUVWXYZ')dnl
define(`AL',`abcdefghijklmnopqrstuvwxyz')dnl
define(`U',`translit(`$1',AL,AU)')dnl
define(`L',`translit(`$1',AU,AL)')dnl
//m4e
#include <assert.h>
#include <ctype.h>
#include <stdbool.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>

#define ACR_IN_MAX 100

#define ACR_RAND(N) (int)((double)rand() / ((double)RAND_MAX + 1) * N)
// Source: https://c-faq.com/lib/randrange.html
// Returns value in range [0, N).

#define ACR_AS_STR(IT) #IT
#define ACR_AS_STR_COMMA(IT) #IT,
#define ACR_AS_CHECK(IT) static_assert((sizeof #IT) > 2, "fuck: " #IT);

#define ACR_WORD_XS(X) \
  X(beautiful)   X(amicable)       X(tender)      X(peaceful)       \
  X(pretty)      X(nice)           X(good)        X(goofy)          \
  X(fantastic)   X(excellent)      X(intelligent) X(zealous)        \
  X(smart)       X(amazing)        X(expert)      X(incredible)     \
  X(invincible)  X(indestructible) X(inevitable)  X(happy)          \
  X(wondrous)    X(wonderful)      X(marvelous)   X(unstoppable)    \
  X(calm)        X(cool)           X(epic)        X(positive)       \
  X(strong)      X(powerful)       X(critical)    X(cunning)        \
  X(agile)       X(adventurous)    X(moving)      X(enthusiastic)   \
  X(eternal)     X(unforgettable)  X(joyful)      X(playful)        \
  X(modest)      X(kind)           X(respectful)  X(funny)          \
  X(organized)   X(stylish)        X(steadfast)                     \
  X(elegant)     X(unique)         X(special)                       \
  X(great)       X(vigorous)       X(stunning)    X(sympathetic)    \
  X(tenacious)   X(perspicacious)  X(keen)        X(pleasant)       \
  X(gentle)      X(reasonable)     X(cute)        X(adorable)       \
  X(responsible) X(patient)                                         \
  X(deep)        X(enigmatic)      X(confident)   X(exuberant)      \
  X(wise)        X(foresighted)    X(robust)      X(unbreakable)    \
  X(heroic)      X(memorable)      X(iconic)      X(model)          \
  X(handsome)    X(chill)          X(gorgeous)    X(focused)        \
  X(lively)      X(energetic)      X(passionate)  X(young)          \
  X(proud)       X(majestic)

ACR_WORD_XS(ACR_AS_CHECK)

//m4s
enum acr { PS(`ACR_`'U(`$1') = $2`'',`, ') };
enum acr_repeat { RS(`ACR_REPEAT`'U(`$1')`'',`, ') };
//m4e

struct acr_pick
{
  char *word;
  int offset;
};

struct acr_choices
{
  int n;
  struct acr_pick *picks;
};

static char * const acr_words[] = { ACR_WORD_XS(ACR_AS_STR_COMMA) };

enum {
  ACR_N_WORD   = sizeof acr_words / sizeof *acr_words,
  ACR_N_LETTER = sizeof ACR_WORD_XS(ACR_AS_STR) - 1,
};

static void acr_usage(void)
{
  fprintf(
    stderr,
    "usage: acrostics [-t "
    //m4s
    "PS(`L(`substr(`$1',0,1)')`'',`|')"
    "] [-r "
    "RS(`$2`'',`|')"
    "] [-T p|w] text [ignored...]\n"
    //m4e
  );
  exit(EXIT_FAILURE);
}

int main(int argc, char *argv[])
{
  enum acr t = 0;
  enum acr_repeat r = ACR_REPEAT_NEVER;
  bool is_web = false;
  int argi;
  int cs;
  char *eof = NULL;

  %% machine cmd;
  %% action yield { fbreak; }
  %% nul = 0 @yield;

  //m4s
  %%{
    PS(`action set_`'L(`$1') { t |= $2; }',`N  ')
    RS(`action set_repeat$1 { r = ACR_REPEAT`'U(`$1'); }',`N  ')

    type = "t" nul? ( PS(`"L(`substr(`$1',0,1)')" %set_`'L(`$1')`'',`
                    | ')
                    )+;
    repeat = "r" nul? ( RS(`"$2" %set_repeat$1`'',`
                      | ')
                      );
  }%%
  //m4e

  %%{
    action set_web { is_web = true; }
    action set_plain { is_web = false; }

    action error { acr_usage(); }
    action end { goto joever; }

    out = 'T' nul? ( 'p' %set_plain | 'w' %set_web);

    flag = zlen;
    option = flag+ | (flag* (type | out | repeat));

    main2 = ('-' option nul)* >2
          . ('--' nul)?       >2
          . any?              >1 >end;

    main := main2 $!error;

    write data noerror nofinal noentry;
    write init;
  }%%

  for (argi = 1; argi < argc; argi++)
  {
    char *p = argv[argi];

    %% write exec noend;
  }

  joever:;

  if (argi == argc || cs < %%{ write first_final; }%% )
    acr_usage();

  if (!t)
    t = ACR_MESOSTIC;

  if (ACR_REPEAT_NEVER == r && (ACR_ACROSTIC == t || ACR_TELESTIC == t))
    r = ACR_REPEAT_OTHER; // less expensive

  static bool once = false;
  if (!once)
  {
    srand(time(NULL));
    once = true;
  }

  static struct acr_pick picks_bak[ACR_N_LETTER];

  struct acr_choices choices[26] = {0};

  for (int iter = 1; iter <= 4; iter++)
  {
    if (2 == iter || 4 == iter)
      for (int i = 0, j = 0; i < 26; j += choices[i].n, i++)
        choices[i].picks = picks_bak + j;
    else
      for (int i = 0; i < ACR_N_WORD; i++)
      {
        char *const w = acr_words[i];

        for (int j = !(t & ACR_ACROSTIC); w[j]; j++)
        {
          if (!isalpha(w[j]))
            continue;
          if (!w[j+1] && (t & ACR_TELESTIC))
            ;
          else if (t & ACR_MESOSTIC)
            ;
          else if (!j && (t & ACR_ACROSTIC))
            ;
          else
            continue;

          int li = tolower(w[j]) - 'a';
          if (1 == iter)
            choices[li].n++;
          else if (3 == iter)
          {
            struct acr_pick curr = {w,j};
            choices[li].picks[0] = curr;
            choices[li].picks++;
          }
        }
      }
  }

  // ilp input letter position
  static int ilps[ACR_IN_MAX];
  int n_ilp = 0;

  // get index of each letter
  for (int i = 0; argv[argi][i] && i < ACR_IN_MAX; i++)
    if (isalpha(argv[argi][i]))
      ilps[n_ilp++] = i;

  // shuffle
  for (int i = 0; i < n_ilp - 1; i++)
  {
    int j = i + ACR_RAND(n_ilp - i);
    int tmp = ilps[i];
    ilps[i] = ilps[j];
    ilps[j] = tmp;
  }

  int left_width = 0;

  static struct acr_pick pickeds[ACR_IN_MAX];
  memset(pickeds, 0, sizeof (pickeds));

  for (int i = 0; i < n_ilp; i++)
  {
    int c = argv[argi][ilps[i]];
    assert(isalpha(c));
    struct acr_choices *fuck = choices + (tolower(c) - 'a');
    if (!fuck->n)
      continue;
    int w = ACR_RAND(fuck->n);
    int offset = (pickeds[ilps[i]] = fuck->picks[w]).offset;
    if (offset > left_width)
      left_width = offset;

    if (ACR_REPEAT_OTHER == r)
      fuck->picks[w] = fuck->picks[--fuck->n];
    else if (ACR_REPEAT_NEVER == r)
    {
      int f = w;
      while (f > 0 && fuck->picks[w].word == fuck->picks[f - 1].word)
        f--;
      int l = w;
      while (l < fuck->n - 1 && fuck->picks[w].word == fuck->picks[l + 1].word)
        l++;
      memmove(
        fuck->picks + f,
        fuck->picks + l + 1,
        (fuck->n - l - 1) * sizeof (*fuck->picks)
      );
      fuck->n -= l - f + 1;
    }
  }

  char *before = !is_web ? "" : "<b>";
  char *after  = !is_web ? "" : "</b>";

  for (int i = 0, c; (c = argv[argi][i]); i++)
    if (isalpha(c) && pickeds[i].word)
    {
      struct acr_pick *p = pickeds + i;
      printf(
        "%*.*s%s%c%s%s\n",
        left_width,
        p->offset,
        p->word,
        before,
        c,
        after,
        p->word + p->offset + 1
      );
    }
    else if (isspace(c))
      putchar('\n');
    else if (isgraph(c))
      printf("%*s%s%c%s\n", left_width, "", before, c, after);

  return 0;
}
//m4s
