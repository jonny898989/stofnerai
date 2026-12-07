import sys, re, pathlib
from html.parser import HTMLParser

VOID = {"meta","link","br","img","hr","input","source","area","base","col","embed","track","wbr"}
path = sys.argv[1]
s = pathlib.Path(path).read_text(encoding="utf-8")

class P(HTMLParser):
    def __init__(self):
        super().__init__(convert_charrefs=True); self.stack=[]; self.err=[]
    def handle_starttag(self, tag, attrs):
        if tag not in VOID: self.stack.append((tag, self.getpos()))
    def handle_endtag(self, tag):
        if tag in VOID: return
        if not self.stack: self.err.append(("zu viel", tag, self.getpos())); return
        if self.stack[-1][0] == tag: self.stack.pop()
        else: self.err.append(("erwartet %s, kam %s" % (self.stack[-1][0], tag), tag, self.getpos()))

p = P(); p.feed(s)
print("OFFEN:", [(t,pos) for t,pos in p.stack])
print("FEHLER:", p.err[:6])
print("sections:", s.count("<section"), "| bytes:", len(s))
for k in ("id=\"p-titel\"", "id=\"tt\"", "LAGE", "AAAA", "[["):
    print(k, "->", s.count(k))
