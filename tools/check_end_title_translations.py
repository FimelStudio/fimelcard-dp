"""Verify end title keys and camp labels in both distributed resource packs."""
import json
import re
from pathlib import Path
import i18n


def audit():
    calls = [(path, line) for path in (i18n.PACK/'data').rglob('*.mcfunction')
             for line in path.read_text(encoding='utf8').splitlines()
             if 'function cardtable:game/result/title ' in line]
    keys = {key for _, line in calls for key in re.findall(r'fimel_card\.[a-z0-9_.]+', line)}
    dictionaries = {}
    for name in ('fimelcard-rp', 'Fimel桌游馆'):
        dictionaries[name] = {locale: json.loads((i18n.RP.parent/name/f'assets/card/lang/{locale}.json').read_text(encoding='utf8'))
                              for locale in ('zh_cn', 'en_us')}
    for name, languages in dictionaries.items():
        for locale, words in languages.items():
            for key in keys:
                assert key in words, (name, locale, key)
                assert words[key] == dictionaries['fimelcard-rp'][locale][key], (name, locale, key)
    for path, line in calls:
        objects, strings = i18n.spans(line)
        for obj in objects:
            values = {key: i18n.unquote(match[0]) for match, parent, key, _ in strings
                      if parent is obj and key in ('translate', 'fallback')}
            if 'translate' in values:
                assert dictionaries['fimelcard-rp']['zh_cn'][values['translate']] == values['fallback'], (path, values)
    return {'calls':len(calls), 'games':len({p.relative_to(i18n.PACK/'data').parts[0] for p,_ in calls}),
            'keys':len(keys), 'packs':2, 'locales':2, 'issues':[]}


if __name__ == '__main__':
    print(json.dumps(audit()))
