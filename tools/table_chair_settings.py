"""公共椅子设置行；游戏生成器与已维护的手写设置页共用，重复执行不叠加。"""
from i18n import read_text as i18n_read_text
from i18n import write_text as i18n_write_text, write_bytes as i18n_write_bytes
from pathlib import Path
import json
import re

PACK = Path(__file__).resolve().parents[1]
LEGACY = {'fast_card': 'fc_settings', 'liars_holdem': 'lh_settings', 'hanabi': 'hb_settings',
          'abraca': 'ab_settings', 'bullshit': 'bw_settings', 'decrypto': 'dc_settings',
          'critical_point': 'cp_settings', 'wenfei': 'wq_settings', 'skull': 'sk_settings',
          'doudizhu': 'dd_settings', 'avalon': 'av_settings', 'ito': 'it_settings'}


def row(label, command):
    return json.dumps({'type': 'minecraft:plain_message', 'width': 440,
                      'contents': {'text': label, 'color': 'aqua', 'underlined': True,
                                   'click_event': {'action': 'run_command', 'command': command}}},
                     ensure_ascii=False, separators=(',', ':'))


CHAIR_ROW = row('【椅子数量】', 'trigger ct_chair_pick set 1')
SKIN_ROW = row('【牌桌皮肤】', 'trigger ct_skin_pick set 4')


def appearance_row(skin=None, chair=None):
    return {'type': 'minecraft:plain_message', 'width': 440,
            'contents': {'text': '', 'extra': [
                skin if skin is not None else json.loads(SKIN_ROW)['contents'],
                {'text': '      ', 'underlined': False},
                chair if chair is not None else json.loads(CHAIR_ROW)['contents']]}}


APPEARANCE_ROW = json.dumps(appearance_row(), ensure_ascii=False, separators=(',', ':'))


def row_end(text, begin):
    """Find one JSON/SNBT entry without crossing quoted or nested brackets."""
    depth, quoted, escape = 0, None, False
    for index in range(begin, len(text)):
        char = text[index]
        if quoted:
            if escape: escape = False
            elif char == '\\': escape = True
            elif char == quoted: quoted = None
        elif char in ('"', "'"): quoted = char
        elif char in '{[': depth += 1
        elif char in '}]':
            depth -= 1
            if depth == 0: return index + 1
    raise ValueError('Unclosed settings body entry')


def augment_dialog(text):
    """Keep both public actions on one row, preserving translations and macros."""
    lines = text.splitlines()
    # Sanguosha appends its body entries in separate commands.
    for index in range(len(lines)-1):
        first, second = lines[index:index+2]
        delimiter = 'dialog.body append value '
        if first is not None and second is not None and delimiter in first and delimiter in second and 'ct_skin_pick' in first and 'ct_chair_pick' in second:
            skin = json.loads(first.split(delimiter, 1)[1])['contents']
            chair = json.loads(second.split(delimiter, 1)[1])['contents']
            lines[index] = first.split(delimiter, 1)[0] + delimiter + json.dumps(appearance_row(skin, chair), ensure_ascii=False, separators=(',', ':'))
            lines[index+1] = None
    result = []
    for line in lines:
        if line is None: continue
        is_dialog = 'dialog show' in line or ('data modify storage' in line and 'dialog set value' in line)
        if is_dialog:
            line = re.sub(r'("width"\s*:\s*)(?:400|460|480)\b', r'\g<1>440', line)
        if not is_dialog:
            result.append(line)
            continue
        match = re.search(r'(?:"body"|body)\s*:\s*\[', line)
        if not match:
            result.append(line)
            continue
        begin = match.end()
        # Empty bodies are populated by later append commands.
        if line[begin:].lstrip().startswith(']'):
            if 'dialog.body append value ' not in text:
                line = line[:begin] + APPEARANCE_ROW + line[begin:]
            result.append(line)
            continue
        if 'ct_skin_pick' not in line and 'ct_chair_pick' not in line:
            result.append(line[:begin] + APPEARANCE_ROW + ',' + line[begin:])
            continue
        end = row_end(line, begin)
        first = line[begin:end]
        if 'ct_skin_pick' in first and 'ct_chair_pick' in first:
            result.append(line)
            continue
        if 'ct_skin_pick' not in first and 'ct_chair_pick' not in first:
            line = line[:begin] + APPEARANCE_ROW + ',' + line[begin:]
        else:
            component = json.loads(first)['contents']
            skin = component if 'ct_skin_pick' in first else None
            chair = component if 'ct_chair_pick' in first else None
            tail = end
            next_start = end + len(line[end:]) - len(line[end:].lstrip(' ,'))
            if next_start < len(line) and line[next_start] == '{':
                next_end = row_end(line, next_start)
                second = line[next_start:next_end]
                if skin is not None and 'ct_chair_pick' in second:
                    chair = json.loads(second)['contents']; tail = next_end
                elif chair is not None and 'ct_skin_pick' in second:
                    skin = json.loads(second)['contents']; tail = next_end
            combined = json.dumps(appearance_row(skin, chair), ensure_ascii=False, separators=(',', ':'))
            line = line[:begin] + combined + line[tail:]
        result.append(line)
    return '\n'.join(result)


def normalize_settings_file(path, text):
    """公共写入适配：早期游戏改走统一界面，旧保存编码不能重新启用。"""
    path = Path(path)
    parts = path.parts
    try:
        index = parts.index('data')
    except ValueError:
        return text
    if index + 4 >= len(parts) or parts[index + 2:index + 4] != ('function', 'settings'):
        return text
    namespace = parts[index + 1]
    if namespace not in LEGACY:
        return augment_dialog(text)
    if path.stem == 'save':
        return ('# 旧设置窗口编码已停用，新界面使用公共一次性会话。\n'
                f'scoreboard players reset @s {LEGACY[namespace]}\n'
                'tellraw @s {text:"[牌桌] 设置界面已更新，请重新打开游戏设置。",color:"yellow"}\nreturn 0\n')
    if path.stem == 'open' or ('dialog show' in text or 'dialog set value' in text):
        return '# 公共单页文本设置；保留本游戏的实际控制器参数。\nfunction cardtable:settings/open\n'
    return text


def patch_existing():
    changed = []
    for path in sorted((PACK / 'data').glob('*/function/settings/*.mcfunction')):
        old = i18n_read_text(path, encoding='utf-8')
        new = normalize_settings_file(path, old).rstrip() + '\n'
        if old != new:
            i18n_write_bytes(path, new.encode('utf-8'))
            changed.append(str(path.relative_to(PACK)))
    return changed


if __name__ == '__main__':
    print('\n'.join(patch_existing()))
