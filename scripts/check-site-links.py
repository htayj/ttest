#!/usr/bin/env python3
"""Check links from the generated case pages using one index of HTML anchors."""
from collections import Counter
from functools import lru_cache
from html.parser import HTMLParser
from pathlib import Path
import re
import sys
from urllib.parse import unquote


class Page(HTMLParser):
    def __init__(self):
        super().__init__()
        self.ids = Counter()
        self.references = []
        self.lang = self.charset = self.viewport = self.revision = self.title = False
        self.in_title = False

    def handle_starttag(self, tag, attrs):
        for name, value in attrs:
            if name == 'id':
                self.ids[value or ''] += 1
            elif name in ('href', 'src'):
                self.references.append((value or '', tag == 'a' and name == 'href'))
        if tag == 'title':
            self.in_title = True
        elif tag == 'html':
            self.lang = bool(re.match('[a-z]', dict(attrs).get('lang') or ''))
        elif tag == 'meta':
            meta = dict(attrs)
            content = meta.get('content') or ''
            if meta.get('charset') == 'utf-8':
                self.charset = True
            if meta.get('name') == 'viewport' and content.startswith('width=device-width'):
                self.viewport = True
            if meta.get('name') == 'ttest-revision' and content:
                self.revision = True

    def handle_endtag(self, tag):
        if tag == 'title':
            self.in_title = False

    def handle_data(self, data):
        if self.in_title and data.strip():
            self.title = True

    def problems(self):
        for present, name in ((self.lang, 'lang attribute'), (self.charset, 'charset meta'),
                              (self.viewport, 'viewport meta'), (self.title, '<title>'),
                              (self.revision, 'ttest-revision meta')):
            if not present:
                yield f'has no {name}'
        for anchor, count in self.ids.items():
            if count > 1:
                yield f'has more than one element with id="{anchor}"'


@lru_cache(maxsize=32768)
def resolve_target(parent, path):
    return (parent / path).resolve()


def check(site):
    problems = 0
    anchors = {}
    links = []
    external = 0

    def problem(page, message):
        nonlocal problems
        problems += 1
        print(f'site: {page.relative_to(site)} {message}', file=sys.stderr)

    # Forward links and cycles only need a lookup once every page is indexed.
    for page in sorted(site.rglob('*.html')):
        if page.is_symlink():
            problem(page, 'is a symbolic link')
            continue
        if not page.is_file():
            continue
        parser = Page()
        markup = page.read_text(encoding='utf-8')
        if not markup.startswith('<!doctype html>'):
            problem(page, 'does not start with <!doctype html>')
        parser.feed(markup)
        parser.close()
        for message in parser.problems():
            problem(page, message)
        anchors[page] = set(parser.ids)
        links.extend((page, ref, anchor) for ref, anchor in parser.references)

    for page, ref, anchor in links:
        if ref.startswith(('https://', 'http://')):
            if re.match(r'https?://(\[[^]]+\]|[0-9]+(?:\.[0-9]+){3})(?:[:/?#]|$)', ref):
                problem(page, f'links to a bare IP address: {ref}')
            if anchor:
                external += 1
            continue
        if ref.startswith('mailto:'):
            continue
        if not ref:
            problem(page, 'has an empty href or src')
            continue
        if ref.startswith('/'):
            problem(page, f'has a root-relative reference (the site may not live at the root): {ref}')
            continue
        if ':' in ref:
            problem(page, f'has a reference with an unexpected scheme: {ref}')
            continue
        path, _, fragment = ref.partition('#')
        # HTMLParser has decoded entities. Decode URL escapes once, preserving
        # literal plus signs in case IDs and file names.
        try:
            path = unquote(path, errors='strict')
            fragment = unquote(fragment, errors='strict')
            target = resolve_target(page.parent, path) if path else page
        except (OSError, RuntimeError, ValueError):
            problem(page, f'has an invalid local reference: {ref}')
            continue
        if not target.is_relative_to(site):
            problem(page, f'reaches outside the site: {ref}')
        elif target not in anchors and not target.is_file():
            problem(page, f'links to a missing file: {ref}')
        elif fragment and target.suffix == '.html' and fragment not in anchors.get(target, ()):
            problem(page, f'links to a missing anchor: {ref}')
        if anchor and path and target.suffix != '.html':
            problem(page, f'links to {path}, which is not an HTML page')
    return len(anchors), len(links), external, problems


if __name__ == '__main__':
    print(*check(Path(sys.argv[1]).resolve(strict=True)))
