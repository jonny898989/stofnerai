import pathlib, re
p = pathlib.Path("site/index.html"); s = p.read_text(encoding="utf-8")
a = '<meta name="description" content="Angriffstest für Onlineshops und Kassen: vier Tage, fester Preis, Bericht mit Prioritäten. Ohne Framework, ohne Ausschreibung, ohne Agentur.">'
b = '<meta name="description" content="Angriffstest für Onlineshops, Kassen und die KI dahinter: vier Tage, fester Preis, Bericht mit Prioritäten. Prompt Injection, Gutscheinlogik, Kundenkonto, Verwaltung.">'
assert s.count(a) == 1
s = s.replace(a, b)
a2 = "<title>Sicherheitsprüfung für Webshops — vier Tage, fester Preis</title>"
assert s.count(a2) == 1
s = s.replace(a2, "<title>Angriffstest für Shop und KI — vier Tage, fester Preis</title>")
p.write_text(s, encoding="utf-8")
print([u for u in set(re.findall(r'(?:src|href)="([^"#][^"]*)"', s)) if not u.startswith("mailto")])
