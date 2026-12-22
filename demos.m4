XGH_CR_BENTO(`2026')dnl
XGH_OMEGA(
  `TIT',`Portfolio',
)
XGH_WEB(`dnl
<h2>Selection of programs from college assignments</h2>
<h3><i>Numerões</i> assignment</h3>
<p>Big integer calculator, uses reverse Polish notation.</p>
<p>Only works with integers. Supported operations: + - * =</p>
<textarea id="noes_exp" style="overflow-y: scroll;">5 6 + 3 4 + * =</textarea>
<button id="noes_eval">Evaluate expression</button>
<pre id="noes_result"></pre>
<h2>Assorted toy programs</h2>
<h3>Acrostics</h3>
<p>I created this to exercise GUIs and Unicode in C.
Obviously it went disastrously wrong.
Only ASCII allowed, up to 100 characters at most.</p>
<input type="text" id="acr_input" maxlength="100" size="40" />
<button id="acr_send">Generate poem</button> 
include(`acrostics.m4xs')dnl
PS(`<div>
<input id="acr_`'XGH_TL(`$1')" name="acr_type" type="checkbox"$3 />
<label for="acr_`'XGH_TL(`$1')">$1</label>
</div>',`
')
RS(`<div>
<input id="acr_repeat$1" name="acr_repeat" type="radio"$3 />
<label for="acr_repeat$1">$4</label>
</div>',`
')
include(`acrostics.m4xs')dnl
<p>Result:</p>
<pre id="acr_result"></pre>
{{{ SCRIPT }}}
<script>
document.getElementById("noes_eval").addEventListener("click", () => {
  document.getElementById("noes_result").innerHTML = "";
  const input = Module.stringToNewUTF8(document.getElementById("noes_exp").value);
  Module._noes_main_adapter(input);
  Module._free(input);
});
document.getElementById("acr_send").addEventListener("click", () => {
  const input = document.getElementById("acr_input").value;
  let t = "";
`'include(`acrostics.m4xs')dnl
  PS(`if (document.getElementById("acr_`'XGH_TL(`$1'")).checked)
    t += "XGH_TL(`substr(`$1',`0',`1')')";',`
  ')
  let r;
  RS(`if (document.getElementById("acr_repeat$1").checked)
    r = "$2";',`
  ')
`'include(`acrostics.m4xs')dnl
  document.getElementById("acr_result").innerHTML = "";
  const args = ["-t" + t, "-r" + r, "-Tw", input].map(s => Module.stringToNewUTF8(s));
  Module._acr_main_adapter(...args);
  args.map(b => Module._free(b));
});
</script>
')
