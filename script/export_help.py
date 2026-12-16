#!/usr/bin/env python3
"""Export bundled help to repository Markdown. JSON and Interface.en.json are authoritative.

Run after editing help or UI labels. --check detects stale documentation without writing.
"""
import argparse
import json
from pathlib import Path
import re

ROOT = Path(__file__).resolve().parents[1]
RESOURCES = ROOT / 'Sources/VapulaCore/Resources'


def render(language):
    book = json.loads((RESOURCES / f'Help-{language}.json').read_text())
    labels = json.loads((RESOURCES / 'Interface.en.json').read_text())
    def resolve(text):
        return re.sub(r'\{\{(.*?)\}\}', lambda match: labels[match[1]] if language == 'en' else match[1], text)
    out = [f'# {book["title"]}', '',
           'Generado desde los recursos integrados. Edita Help-es.json / Help-en.json y ejecuta script/export_help.py.' if language == 'es' else 'Generated from bundled resources. Edit Help-es.json / Help-en.json and run script/export_help.py.', '',
           '[English](en.md)' if language == 'es' else '[Español](es.md)', '']
    for group in book['groups']:
        out += [f'## {group["title"]}', '']
        for topic in (t for t in book['topics'] if t['group'] == group['id']):
            out += [f'- [{topic["title"]}](#{topic["id"]})']
        out += ['']
    for topic in book['topics']:
        out += [f'<a id="{topic["id"]}"></a>', '', f'## {topic["title"]}', '', topic['summary'], '']
        if topic['offersSample']:
            out += ['[CSV de demostración](../../Sources/VapulaCore/Resources/vapula-help-example.csv)' if language == 'es' else '[Demo CSV](../../Sources/VapulaCore/Resources/vapula-help-example.csv)', '']
        for section in topic['sections']:
            out += [f'<a id="{topic["id"]}-{section["id"]}"></a>', '', f'### {section["title"]}', '']
            for paragraph in section['paragraphs']:
                out += [resolve(paragraph), '']
            for n, step in enumerate(section['steps'], 1):
                out += [f'{n}. {resolve(step)}', '']
            for bullet in section['bullets']:
                out += [f'- {resolve(bullet)}', '']
            if section['code']:
                out += ['```csv', section['code'], '```', '']
        if topic['related']:
            out += ['### Temas relacionados' if language == 'es' else '### Related topics', '']
            for link in topic['related']:
                anchor = link['topic'] + ('-' + link['section'] if link['section'] else '')
                out += [f'- [{link["title"]}](#{anchor})', '']
    return '\n'.join(out)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--check', action='store_true')
    parser.add_argument('--bundle', type=Path, help='Check that a staged .app contains the current help resources')
    args = parser.parse_args()
    for language in ['es', 'en']:
        target = ROOT / 'docs/help' / f'{language}.md'
        expected = render(language)
        if args.check:
            if not target.exists() or target.read_text() != expected:
                raise SystemExit(f'Stale help documentation: {target}')
        else:
            target.parent.mkdir(parents=True, exist_ok=True)
            target.write_text(expected)
    if args.bundle:
        bundle = args.bundle / 'Contents/Resources/VAPULA_VapulaCore.bundle'
        resources = bundle / 'Contents/Resources' if (bundle / 'Contents/Resources').is_dir() else bundle
        for name in ['Help-es.json', 'Help-en.json', 'vapula-help-example.csv', 'Interface.en.json']:
            staged = resources / name
            if not staged.is_file() or staged.read_bytes() != (RESOURCES / name).read_bytes():
                raise SystemExit(f'Missing or stale bundled help resource: {staged}')
        print('Staged app contains current ES/EN guides, UI labels, and demo CSV.')
    print('Help Markdown matches bundled ES/EN resources.' if args.check else 'Exported ES/EN help Markdown.')


if __name__ == '__main__':
    main()
