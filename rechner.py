import pathlib

p = pathlib.Path("site/index.html")
s = p.read_text(encoding="utf-8")

CSS_ANKER = "/* Kontakt */"
CSS = """/* Rechner */
.rechner{background:var(--bg2);border:1px solid var(--line);border-left:3px solid var(--ak);padding:26px;border-radius:3px;margin-top:22px}
.rechner h3{margin:0 0 6px;font-size:17px}
.rechner p.r-hilfe{color:var(--dim);font-size:13px;margin:0 0 18px}
.regler{margin:0 0 16px}
.regler label{display:flex;justify-content:space-between;font:700 11px/1 var(--mono);letter-spacing:.12em;text-transform:uppercase;color:var(--muted);margin-bottom:8px}
.regler label b{color:var(--ak);font-size:13px;letter-spacing:.02em}
.regler input[type=range]{width:100%;accent-color:var(--ak);height:22px}
.r-ergebnis{display:flex;flex-wrap:wrap;gap:20px;align-items:flex-end;border-top:1px solid var(--line);padding-top:18px;margin-top:6px}
.r-zahl b{display:block;font:800 30px/1 var(--mono);color:var(--ink);letter-spacing:-.02em}
.r-zahl span{font:600 10px/1.5 var(--mono);letter-spacing:.12em;text-transform:uppercase;color:var(--dim)}
.r-spalt{margin-left:auto;font-size:12.5px;color:var(--muted);max-width:290px}
.r-spalt b{color:var(--ak)}

/* Kontakt */"""
assert s.count(CSS_ANKER) == 1
s = s.replace(CSS_ANKER, CSS, 1)

HTML = """<section id="risiko">
  <div class="wrap">
    <p class="eyebrow">Vorher rechnen</p>
    <h2>Was kostet ein Tag, an dem der Shop steht?</h2>
    <p class="lead">Die meisten rechnen gegen den Preis des Checks. Rechnen Sie gegen das, was ein Ausfall kostet, dann wird die Zahl klein.</p>

    <div class="rechner">
      <h3>Ihr Tag, Ihre Zahlen</h3>
      <p class="r-hilfe">Schätzen genügt. Es geht nicht um Buchhaltung, sondern um die Größenordnung.</p>

      <div class="regler">
        <label for="r-umsatz">Umsatz pro Tag <b id="r-umsatz-z">1.000 €</b></label>
        <input id="r-umsatz" type="range" min="100" max="20000" step="100" value="1000" aria-describedby="r-umsatz-z">
      </div>

      <div class="regler">
        <label for="r-tage">Tage bis es auffällt <b id="r-tage-z">3 Tage</b></label>
        <input id="r-tage" type="range" min="1" max="14" step="1" value="3" aria-describedby="r-tage-z">
      </div>

      <div class="r-ergebnis">
        <div class="r-zahl"><b id="r-summe">3.000 €</b><span>Umsatz, der liegen bleibt</span></div>
        <div class="r-zahl"><b id="r-rueck">81 €</b><span>erwartbare Rückbuchungen</span></div>
        <p class="r-spalt">Dazu kommt, was kein Regler zeigt: <b>Vertrauen</b> ist nach einem Kartendiebstahl der teuerste Posten, und es erholt sich langsamer als der Umsatz.</p>
      </div>
    </div>
  </div>
</section>

"""
assert s.count('<section id="pakete">') == 1
s = s.replace('<section id="pakete">', HTML + '<section id="pakete">', 1)

ANKER = '<script>\nconst FAELLE = ['
JS = """<script>
/* Rechner. Rueckbuchungen grob 0,09 % der Kartenumsaetze je Tag, x 30 genommen
   (Rueckbuchungen kommen bis 55 Tage spaeter). Bewusst grobe Hausnummer. */
(function(){
  var U = document.getElementById("r-umsatz"), T = document.getElementById("r-tage");
  if (!U || !T) return;
  function eur(n){ return n.toLocaleString("de-DE", {maximumFractionDigits: 0}) + " \\u20AC"; }
  function rechne(){
    var u = +U.value, t = +T.value;
    document.getElementById("r-umsatz-z").textContent = eur(u);
    document.getElementById("r-tage-z").textContent = t + (t === 1 ? " Tag" : " Tage");
    document.getElementById("r-summe").textContent = eur(u * t);
    document.getElementById("r-rueck").textContent = eur(Math.round(u * t * 0.0009 * 30));
    T.setAttribute("aria-valuetext", t + " Tage");
  }
  U.addEventListener("input", rechne);
  T.addEventListener("input", rechne);
  rechne();
})();

const FAELLE = ["""
assert s.count(ANKER) == 1
s = s.replace(ANKER, JS + "\n", 1)

p.write_text(s, encoding="utf-8")
print("Rechner eingebaut")
