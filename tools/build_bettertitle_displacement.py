"""Build opt-in BetterTitle Y advances, paired with the 26.2 text shader."""
from __future__ import annotations

import json
from boardgame_assets import RP

# Leave ordinary GUI coordinates out of the encoded range. Keeping the gap
# small avoids reducing float precision in the existing displacement scheme.
HUD_MARKER = 60000


def marked_advance(raw):
    return raw + (HUD_MARKER if raw >= 0 else -HUD_MARKER)


def raw_advance(marked):
    return marked - (HUD_MARKER if marked >= 0 else -HUD_MARKER)


def build():
    shader = (RP/'assets/minecraft/shaders/core/text.vsh').read_text(encoding='utf8')
    assert f'const float HUD_MARKER = {HUD_MARKER}.0;' in shader
    advances = {chr(int(str(value), 16)): marked_advance((value-2500)*15000)
                for value in range(1000, 4001)}
    for suffix, sign in (('', 1), ('_neg', -1)):
        path = RP/f'assets/title/font/y_displace{suffix}.json'
        data = {'providers': [{'type': 'space', 'advances': {key: sign*value for key, value in advances.items()}}]}
        path.write_text(json.dumps(data, ensure_ascii=True, separators=(',', ':'))+'\n', encoding='utf8')
    print('BetterTitle: 3001 paired Y advances marked; ordinary GUI text uses vanilla positions.')


if __name__ == '__main__':
    build()
