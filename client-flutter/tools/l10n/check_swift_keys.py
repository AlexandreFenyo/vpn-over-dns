"""Static check: every Swift key of master.py (sw=True) must appear as a string literal in the Swift sources, and string
literals with French text must be master keys. Interpolations are compared without their type.
Usage: python tools/l10n/check_swift_keys.py   (from client-flutter)"""
import glob
import io
import os
import re

from common import HERE, M, key_of, swift_brand

SRC = os.path.normpath(os.path.join(HERE, '..', '..', '..', 'client-swift', 'VPNoverDNS'))
BS = '\\'


def norm_key(k):
    return re.sub(r'%(@|lld)', '%?', k)


def literals(text):
    """String literals of a Swift source (with nested interpolations), as (raw content)."""
    out = []
    i, n = 0, len(text)
    while i < n:
        c = text[i]
        if c == '/' and text.startswith('//', i):
            j = text.find('\n', i)
            i = n if j < 0 else j
            continue
        if c == '"':
            if text.startswith('"""', i):
                j = text.find('"""', i + 3)
                out.append(text[i + 3:j])
                i = j + 3
                continue
            j, buf = i + 1, ''
            while j < n and text[j] != '"':
                if text[j] == BS and text.startswith(BS + '(', j):
                    depth, k = 1, j + 2
                    while k < n and depth:
                        if text[k] == '(':
                            depth += 1
                        elif text[k] == ')':
                            depth -= 1
                        elif text[k] == '"':  # nested literal
                            k2 = k + 1
                            while text[k2] != '"':
                                k2 += 2 if text[k2] == BS else 1
                            k = k2
                        k += 1
                    buf += '%?'
                    j = k
                    continue
                if text[j] == BS:
                    buf += text[j:j + 2]
                    j += 2
                    continue
                buf += text[j]
                j += 1
            out.append(buf)
            i = j + 1
            continue
        i += 1
    return out


def swift_literals():
    lits = {}
    for f in glob.glob(os.path.join(SRC, '**', '*.swift'), recursive=True):
        if 'DebugHooks' in f or 'Generated' in f:
            continue
        for v in literals(io.open(f, encoding='utf-8').read()):
            v = v.replace(BS + 'n', '\n').replace(BS + '"', '"')
            lits.setdefault(v, set()).add(os.path.basename(f))
    return lits


lits = swift_literals()
keys = {norm_key(swift_brand(key_of(e))): e['id'] for e in M if e['sw']}
litsn = {k.replace('%', '%%') if '%?' not in k else k: v for k, v in lits.items()}
missing = [(i, k) for k, i in keys.items() if k not in lits and k not in litsn and k.replace('%%', '%') not in lits]
print('master keys not found in Swift sources:', len(missing))
for i, k in missing:
    print('  ', i, '|', k[:110])
known = set(keys) | {k.replace('%%', '%') for k in keys}
extra = [(k, sorted(v)) for k, v in lits.items() if re.search(r'[éèêàùçôîûœ’«»]', k) and k not in known]
print('Swift literals with French text that are not master keys:', len(extra))
for k, v in extra:
    print('  ', v, '|', k[:110])
