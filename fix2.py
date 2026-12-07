import pathlib
p = pathlib.Path("site/index.html"); s = p.read_text(encoding="utf-8")
def rep(a, b):
    global s
    assert s.count(a) == 1, a[:70]
    s = s.replace(a, b)

rep("Diese Seite setzt keine Cookies, lädt keine fremden Schriften und spricht mit keinem Analysedienst. Zahlen in den Beispielen sind Schätzungen und stehen als Schätzung da.",
    "Diese Seite setzt keine Cookies, lädt keine fremden Schriften und spricht mit keinem Analysedienst. Wo geschätzt wird, steht es dabei.")

rep("<h2>Vier Nächte, in denen KIs Geld verloren haben</h2>",
    "<h2>Vier Nächte, in denen KI-Systeme taten, was man ihnen sagte</h2>")

rep("<p class=\"lead\">Drei Fälle sind öffentlich dokumentiert, der vierte stammt aus unserer Testumgebung. Das Muster ist jedes Mal dasselbe: Das System hatte ein Recht, das es für seine Aufgabe nicht brauchte.</p>",
    "<p class=\"lead\">Alle vier sind öffentlich berichtet, keiner davon bei uns. Das Muster ist jedes Mal dasselbe: Das System hatte ein Recht, das es für seine Aufgabe nicht brauchte.</p>")
p.write_text(s, encoding="utf-8")
print("ok")
