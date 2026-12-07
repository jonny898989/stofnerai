import pathlib, re
from html.parser import HTMLParser

VOID = {"meta","link","br","img","hr","input","source","area","base","col","embed","track","wbr"}
s = pathlib.Path("site/index.html").read_text(encoding="utf-8")

class P(HTMLParser):
    def __init__(self):
        super().__init__(convert_charrefs=True)
        self.stack = []; self.fehler = []
    def handle_starttag(self, tag, attrs):
        if tag not in VOID: self.stack.append((tag, self.getpos()))
    def handle_endtag(self, tag):
        if tag in VOID: return
        if not self.stack:
            self.fehler.append(f"Ende ohne Start: {tag} @{self.getpos()}"); return
        t, pos = self.stack.pop()
        if t != tag:
            self.fehler.append(f"falsch geschlossen: <{t}> von {pos} durch </{tag}> @{self.getpos()}")

p = P(); p.feed(s)
for f in p.fehler: print("FEHLER", f)
print("offen am Ende:", [(t, pos) for t, pos in p.stack])

# CSS-Klassen: benutzt vs. definiert
css = s[:s.index("</style>")]
benutzt = set(re.findall(r'class="([^"]+)"', s))
definiert = set(re.findall(r'\.([a-zA-Z][\w-]*)', css))
alle = {k for cls in benutzt for k in cls.split()}
print("Klassen ohne CSS:", sorted(alle - definiert))
print("Zeichen:", len(s))
