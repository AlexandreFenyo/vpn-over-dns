"""Checks master.py and translations/*.json: every id in every language, same placeholders, valid plurals.
Usage: python tools/l10n/check.py [lang ...]"""
import re
import sys

from common import LANGS, M, load_translations, parse_plural, placeholders, appearance_order

PLURAL_CATS = {'zero', 'one', 'two', 'few', 'many', 'other'}
bad = 0


def err(*a):
    global bad
    bad += 1
    print('ERROR', *a)


for e in M:
    ph = placeholders(e['fr'])
    if set(e['args']) != ph:
        err('master args mismatch', e['id'], set(e['args']), ph)
    if "'" in e['fr']:
        err('apostrophe in master', e['id'])
    if '%' in e['fr'] and e['sw']:
        pass

langs = sys.argv[1:] or LANGS
for lang in langs:
    t = load_translations(lang)
    n_missing = 0
    for e in M:
        v = t.get(e['id'])
        if v is None or not v.strip():
            n_missing += 1
            continue
        if placeholders(v) != placeholders(e['fr']):
            err(lang, e['id'], 'placeholders', sorted(placeholders(v)), 'expected', sorted(placeholders(e['fr'])))
        if parse_plural(e['fr']):
            p = parse_plural(v)
            if not p:
                err(lang, e['id'], 'plural expected')
            else:
                cats = set(p[1])
                if 'other' not in cats or not cats <= PLURAL_CATS:
                    err(lang, e['id'], 'plural categories', cats)
                if p[0] != parse_plural(e['fr'])[0]:
                    err(lang, e['id'], 'plural variable')
        elif '{n, plural' in v or ', plural,' in v:
            err(lang, e['id'], 'unexpected plural')
        if v.count('{') != v.count('}'):
            err(lang, e['id'], 'braces')
        if '%' in v and '%' not in e['fr']:
            err(lang, e['id'], 'unexpected %')
        if e['fr'] == v and len(e['fr']) > 14 and lang not in ('fr-CA',):
            err(lang, e['id'], 'identical to French', v[:40])
        if e['fr'].startswith(' ') != v.startswith(' ') or e['fr'].endswith(' ') != v.endswith(' '):
            err(lang, e['id'], 'leading/trailing space differs', repr(v[:20]), repr(v[-8:]))
        if '\n' in e['fr'] and '\n' not in v:
            err(lang, e['id'], 'newline lost')
    extra = set(t) - {e['id'] for e in M}
    if extra:
        err(lang, 'unknown ids', sorted(extra)[:5])
    print(lang, 'missing', n_missing, 'of', len(M))
print('errors:', bad)
sys.exit(1 if bad else 0)
