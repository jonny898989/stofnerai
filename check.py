import re, pathlib
s = pathlib.Path("site/index.html").read_text(encoding="utf-8")
for t in ["div","section","main","footer","dl","ul","ol","details","p","h1","h2","h3","pre","a"]:
    o = len(re.findall(r"<%s[\s>]" % t, s)); c = len(re.findall(r"</%s>" % t, s))
    if o != c: print("UNGLEICH", t, "auf", o, "zu", c)
for wort in ["In der heutigen", "devastating"]:
    print(wort, "->", s.count(wort))
print("Abschnitte:", s.count("<section"), "| Karten:", s.count('class="karte'), "| bytes:", len(s))
