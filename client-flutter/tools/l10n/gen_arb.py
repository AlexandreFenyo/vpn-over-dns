"""Writes lib/l10n/app_<locale>.arb (template app_fr.arb + translations) from master.py and translations/*.json.
Usage: python tools/l10n/gen_arb.py   (from client-flutter)"""
import io
import json
import os
import re

from common import LANGS, M, HERE, load_translations, parse_plural, placeholders

OUT = os.path.normpath(os.path.join(HERE, '..', '..', 'lib', 'l10n'))
os.makedirs(OUT, exist_ok=True)


def arb_text(s):
    s = s.replace("'", '’')  # a straight apostrophe is the ICU escape character
    pl = parse_plural(s)
    if pl:  # gen-l10n wants {n} in the branches, not the ICU '#'
        var, branches = pl
        s = '{%s, plural, %s}' % (var, ' '.join('%s{%s}' % (c, b.replace('#', '{%s}' % var)) for c, b in branches.items()))
    return s


def locale_code(lang):
    return lang.replace('-', '_')


def write(lang, template, as_locale=None):
    tr = {} if template else load_translations(lang)
    d = {'@@locale': 'fr' if template else (as_locale or locale_code(lang))}
    for e in M:
        if not e['flutter']:
            continue
        d[e['id']] = arb_text(e['fr']) if template else arb_text(tr[e['id']])
        if template:
            meta = {}
            if e['note']:
                meta['description'] = e['note']
            names = [n for n in e['args']]
            if names:
                meta['placeholders'] = {n: {'type': 'int' if e['args'][n] == 'd' else 'String'} for n in names}
            if meta:
                d['@' + e['id']] = meta
    name = 'app_fr.arb' if template else 'app_%s.arb' % (as_locale or locale_code(lang))
    io.open(os.path.join(OUT, name), 'w', encoding='utf-8', newline='\n').write(json.dumps(d, ensure_ascii=False, indent=2) + '\n')


write('fr', True)
import os as _o
for lang in ([] if _o.environ.get('ONLY_FR') else LANGS):
    write(lang, False)
if not _o.environ.get('ONLY_FR'):
    write('zh-Hans', False, 'zh')  # base locale required by gen-l10n for zh_Hans / zh_Hant
print('written', len(LANGS) + 1, 'arb files in', OUT)
