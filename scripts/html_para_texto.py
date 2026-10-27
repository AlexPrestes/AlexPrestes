"""Extrai o texto visível de uma página HTML salva (vaga ou perfil do LinkedIn).

Uso: python3 -I scripts/html_para_texto.py ARQUIVO.html [ARQUIVO2.html ...]
"""

import sys
from html.parser import HTMLParser


class _Texto(HTMLParser):
    def __init__(self):
        super().__init__()
        self.linhas = []
        self._ignorar = 0

    def handle_starttag(self, tag, attrs):
        if tag in ("script", "style", "svg"):
            self._ignorar += 1

    def handle_endtag(self, tag):
        if tag in ("script", "style", "svg") and self._ignorar:
            self._ignorar -= 1

    def handle_data(self, data):
        if not self._ignorar and data.strip():
            self.linhas.append(data.strip())


for caminho in sys.argv[1:]:
    parser = _Texto()
    with open(caminho, encoding="utf-8") as f:
        parser.feed(f.read())
    print(f"===== {caminho}")
    print("\n".join(parser.linhas))
