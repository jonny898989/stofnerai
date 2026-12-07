import pathlib
p = pathlib.Path("site/index.html")
s = p.read_text(encoding="utf-8")
start = s.index('<section id="datenschutz"')
start = s.rindex('</section>', 0, start)          # die schließende Klammer des Impressums
end = s.index('</section>', s.index('<h1>Datenschutz</h1>')) + len('</section>')
broken = s[start:end]
assert broken.count('<h1>Datenschutz</h1>') == 1
assert broken.count('id="datenschutz"') == 1
s = s[:start] + '</section>' + s[end:]
p.write_text(s, encoding="utf-8")
print("entfernt:", len(broken))
print("datenschutz-Sektionen:", s.count('id="datenschutz"'))
