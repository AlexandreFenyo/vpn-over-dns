"""Shared helpers of the localization tools: master list, translations, ICU placeholder handling."""
import io
import json
import os
import re
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
from master import M  # noqa: E402

# the 48 target languages (French is the source); codes as used by Apple (and the Captured! catalog)
LANGS = ['ar', 'bn', 'ca', 'cs', 'da', 'de', 'el', 'en', 'en-AU', 'en-CA', 'en-GB', 'es', 'es-MX', 'fi', 'fr-CA',
         'gu', 'he', 'hi', 'hr', 'hu', 'id', 'it', 'ja', 'kn', 'ko', 'ml', 'mr', 'ms', 'nb', 'nl', 'or', 'pa', 'pl',
         'pt', 'ro', 'ru', 'sk', 'sl', 'sv', 'ta', 'te', 'th', 'tr', 'uk', 'ur', 'vi', 'zh-Hans', 'zh-Hant']
RTL = ['ar', 'he', 'ur']
TRANS_DIR = os.path.join(HERE, 'translations')


def load_translations(lang):
    """translations/<lang>.json, plus translations/<lang>.part*.json when a language was written in several files."""
    import glob
    out = {}
    files = sorted(glob.glob(os.path.join(TRANS_DIR, lang + '.json')) + glob.glob(os.path.join(TRANS_DIR, lang + '.part*.json')))
    for p in files:
        out.update(json.load(io.open(p, encoding='utf-8')))
    return out


def parse_plural(msg):
    """'{n, plural, one{# x} other{# xs}}' -> ('n', {'one': '# x', 'other': '# xs'}) or None."""
    m = re.match(r'^\{(\w+),\s*plural,\s*', msg)
    if not m or not msg.endswith('}'):
        return None
    var = m.group(1)
    body = msg[m.end():-1]
    out = {}
    i = 0
    while i < len(body):
        while i < len(body) and body[i].isspace():
            i += 1
        if i >= len(body):
            break
        m2 = re.match(r'(=\d+|\w+)\s*\{', body[i:])
        if not m2:
            return None
        cat = m2.group(1)
        i += m2.end()
        depth, start = 1, i
        while i < len(body) and depth:
            if body[i] == '{':
                depth += 1
            elif body[i] == '}':
                depth -= 1
            i += 1
        if depth:
            return None
        out[cat] = body[start:i - 1]
    return var, out


def placeholders(msg):
    """Set of placeholder names used in an ICU message."""
    pl = parse_plural(msg)
    if pl:
        var, branches = pl
        names = {var}
        for b in branches.values():
            names |= set(re.findall(r'\{(\w+)\}', b))
        return names
    return set(re.findall(r'\{(\w+)\}', msg))


def appearance_order(text, names):
    seen = []
    for m in re.finditer(r'\{(\w+)\}|#', text):
        n = m.group(1)
        if n and n not in seen:
            seen.append(n)
    return seen


SPEC = {'s': '%@', 'd': '%lld'}
TOK = re.compile(r'\{(\w+)\}|#')
TOK_PLAIN = re.compile(r'\{(\w+)\}')


def key_args(e):
    """Placeholder names in the order of the Swift key (every occurrence counts)."""
    pl = parse_plural(e['fr'])
    text = pl[1]['other'] if pl else e['fr']
    var = pl[0] if pl else None
    out = []
    for m in (TOK if pl else TOK_PLAIN).finditer(text):
        out.append(m.group(1) or var)
    return out


def render(text, e, order, plural_var=None):
    """ICU text -> format string with positional specifiers (referring to the first occurrence in the key)."""
    def sub(m):
        n = m.group(1) or plural_var
        return '%%%d$%s' % (order.index(n) + 1, SPEC[e['args'][n]][1:])
    out, pos = [], 0
    for m in (TOK if plural_var else TOK_PLAIN).finditer(text):
        out.append(text[pos:m.start()].replace('%', '%%'))
        out.append(sub(m))
        pos = m.end()
    out.append(text[pos:].replace('%', '%%'))
    return ''.join(out)


def key_of(e):
    pl = parse_plural(e['fr'])
    text = pl[1]['other'] if pl else e['fr']
    var = pl[0] if pl else None
    out, pos = [], 0
    for m in (TOK if pl else TOK_PLAIN).finditer(text):
        out.append(text[pos:m.start()].replace('%', '%%'))
        out.append(SPEC[e['args'][m.group(1) or var]])
        pos = m.end()
    out.append(text[pos:].replace('%', '%%'))
    return ''.join(out)




def swift_brand(s):
    """The iOS/macOS SwiftUI app is named SSH-over-DNS (App Store guideline 5.4: no \"VPN\"); the Flutter app keeps VPN-over-DNS."""
    return s.replace('VPN-over-DNS', 'SSH-over-DNS')
