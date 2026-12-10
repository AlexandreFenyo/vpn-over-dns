"""Writes client-swift/VPNoverDNS/Localizable.xcstrings (source language fr) and InfoPlist.xcstrings from master.py and
translations/*.json. The key of a string is the French text of the Swift source (placeholders as %@ / %lld, % as %%).
Usage: python tools/l10n/gen_xcstrings.py   (from client-flutter)"""
import io
import json
import os
import re

from common import LANGS, M, HERE, load_translations, parse_plural

OUT = os.path.normpath(os.path.join(HERE, '..', '..', '..', 'client-swift', 'VPNoverDNS'))
from common import SPEC, TOK, key_args, render, key_of, swift_brand  # noqa: E402


def unit(v):
    return {'stringUnit': {'state': 'translated', 'value': swift_brand(v)}}


def loc_entry(e, text):
    order = key_args(e)
    pl = parse_plural(text)
    if pl:
        var, branches = pl
        return {'variations': {'plural': {c: unit(render(b, e, order, var)) for c, b in branches.items()}}}
    return unit(render(text, e, order))


def build(sel):
    strings = {}
    for e in M:
        if not sel(e):
            continue
        key = swift_brand(key_of(e))
        locs = {'fr': loc_entry(e, e['fr'])}
        for lang in LANGS:
            locs[lang] = loc_entry(e, TR[lang][e['id']])
        strings[key] = {'extractionState': 'manual', 'localizations': locs}
    return strings


def main():
    global TR
    TR = {lang: load_translations(lang) for lang in LANGS}
    doc = {'sourceLanguage': 'fr', 'strings': build(lambda e: e['sw'] and e['id'] != 'localNetworkUsage'), 'version': '1.0'}
    io.open(os.path.join(OUT, 'Localizable.xcstrings'), 'w', encoding='utf-8', newline='\n').write(json.dumps(doc, ensure_ascii=False, indent=2, sort_keys=True) + '\n')
    info = [e for e in M if e['id'] == 'localNetworkUsage'][0]
    locs = {'fr': unit(info['fr'])}
    for lang in LANGS:
        locs[lang] = unit(TR[lang][info['id']])
    doc2 = {'sourceLanguage': 'fr', 'strings': {'NSLocalNetworkUsageDescription': {'extractionState': 'manual', 'localizations': locs}}, 'version': '1.0'}
    io.open(os.path.join(OUT, 'InfoPlist.xcstrings'), 'w', encoding='utf-8', newline='\n').write(json.dumps(doc2, ensure_ascii=False, indent=2, sort_keys=True) + '\n')
    print('written', len(doc['strings']), 'keys, in', OUT)


if __name__ == '__main__':
    main()
