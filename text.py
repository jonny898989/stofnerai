import pathlib, re, html
s = pathlib.Path("site/index.html").read_text(encoding="utf-8")
s = s[:s.index("<body>")]
b = pathlib.Path("site/index.html").read_text(encoding="utf-8").split("<body>")[1]
b = re.sub(r"<style.*?</style>", "", b, flags=re.S)
b = re.sub(r"<pre.*?</pre>", "[PRE]", b, flags=re.S)
b = re.sub(r"<br\s*/?>", "\n", b)
b = re.sub(r"</(p|h1|h2|h3|li|dd|dt|summary|div|section|details|footer)>", "\n", b)
t = html.unescape(re.sub(r"<[^>]+>", "", b))
t = re.sub(r"\n{2,}", "\n", t)
print(t.strip())
