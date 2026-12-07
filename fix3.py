import pathlib
p = pathlib.Path("site/index.html"); s = p.read_text(encoding="utf-8")
for a, b in [("Es gibt keinen Prüfsiegel", "Es gibt kein Prüfsiegel"),
             ("Liegt ein Kopie der Datenbank vor", "Liegt eine Kopie der Datenbank vor"),
             ("sagt das vorher, dann gibt es es auch.", "sagt das vorher, dann gibt es das auch.")]:
    assert s.count(a) == 1, a
    s = s.replace(a, b)
p.write_text(s, encoding="utf-8")
print("ok")
