"""Build-time localization for Fimel Card. Gameplay never depends on a locale.

Chinese remains the generator source and component fallback. The persistent
catalog assigns stable, game-numbered keys; resource-pack lang files are the
only runtime dictionaries. See docs/多语言接入规范.md.
"""
from __future__ import annotations

import atexit
from dataclasses import dataclass, field
import json
from pathlib import Path
import re

PACK = Path(__file__).resolve().parents[1]
SOURCE = PACK / 'tools/i18n/catalog.json'
RP = PACK.parents[3] / 'resourcepacks/fimelcard-rp'
GAMES = {name: record['id'] for name, record in
         json.loads((PACK / 'tools/game_rules.json').read_text(encoding='utf-8')).items()
         if not record.get('localization_deferred',False)}
CJK = re.compile(r'[\u3400-\u9fff]')
MACRO = re.compile(r'\$\(([A-Za-z0-9_]+)\)')
STRINGS = re.compile(r'''"(?:\\.|[^"\\])*"|'(?:\\.|[^'\\])*' ''', re.X)
KEY_BEFORE = re.compile(r'''(?P<key>(?:[A-Za-z_][\w.:-]*|"[^"\n]+"|'[^'\n]+'))\s*[:=]\s*$''')
STYLE = {'text', 'type', 'extra', 'color', 'font', 'bold', 'italic', 'underlined',
         'strikethrough', 'obfuscated', 'insertion', 'click_event', 'hover_event',
         'clickEvent', 'hoverEvent', 'shadow_color', 'interpret'}
_catalog = None
_lookup = {}
_translations = {}
_by_key = {}
_dirty = False
USED_KEYS = set()
_typed_parameters = None
DISPLAY_FIELDS = ('label', 'line_count', 'count_text', 'name', 'estimate_note')
RULE_CONTEXTS = {'hanabi':'rules/show_dialog','aeroplane_chess':'rules/open',
                 'catan':'rules/panel','splendor':'rules/panel','magical_athlete':'rules/panel'}


def js(value):
    result = json.dumps(value, ensure_ascii=False, separators=(',', ':'))
    return re.sub(r'"__fimel_raw__(\$\([A-Za-z0-9_]+\))"', r'\1', result)


def unquote(token):
    if token.startswith('"'):
        try:
            return json.loads(token)
        except json.JSONDecodeError:
            pass
    return re.sub(r'\\([\\\'"nrtbf])', lambda m: {
        'n': '\n', 'r': '\r', 't': '\t', 'b': '\b', 'f': '\f'
    }.get(m[1], m[1]), token[1:-1])


def catalog():
    global _catalog
    if _catalog is None:
        _catalog = json.loads(SOURCE.read_text(encoding='utf-8')) if SOURCE.exists() else []
        for record in _catalog:
            _by_key[record['key']] = record
            kind = record.get('kind', record['key'].rsplit('.', 1)[-1].rsplit('_', 1)[0])
            _lookup[(record['namespace'], record['context'], kind, record['zh_cn'])] = record
            if record['en_us']:
                _translations.setdefault((record['namespace'], record['zh_cn']), record['en_us'])
    return _catalog


def sort_key(record):
    match = re.match(r'fimel_card\.game\.(\d+)\.',record['key'])
    return int(match[1]) if match else 0, record['key']


def key_scope(namespace,context):
    game = GAMES.get(namespace, 0)
    owner = namespace
    if namespace == 'cardtable':
        match = re.fullmatch(r'settings/(?:show|render)_(\d+)',context)
        if match:
            game = int(match[1])
            owner = next(name for name,number in GAMES.items() if number==game)
            context = 'table/' + context
    prefix = f'fimel_card.game.{game:02d}.{owner}' if game else f'fimel_card.common.{namespace}'
    return prefix,context


def flush():
    global _dirty
    if _dirty:
        SOURCE.parent.mkdir(parents=True, exist_ok=True)
        SOURCE.write_text(json.dumps(sorted(catalog(), key=sort_key), ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
        _dirty = False


atexit.register(flush)


def entry(namespace, original, context, kind='text'):
    global _dirty
    records = catalog()
    found = _lookup.get((namespace, context, kind, original))
    if not found and kind in component_fields(namespace):
        # Display fields that used to store scalar keys keep those published
        # keys when regenerated as structured components.
        found = _lookup.get((namespace, context, 'value', original))
    if found:
        USED_KEYS.add(found['key'])
        return found
    prefix,scope_context=key_scope(namespace,context)
    scope = re.sub(r'[^a-z0-9_.]+', '_', scope_context.lower().replace('/', '.')).strip('._')
    base = f'{prefix}.{scope}.{kind}'
    taken = {record['key'] for record in records}
    number = 1
    while f'{base}_{number:03d}' in taken:
        number += 1
    record = {'key': f'{base}_{number:03d}', 'namespace': namespace,
              'context': context, 'kind': kind, 'zh_cn': original,
              'en_us': _translations.get((namespace, original), original if not CJK.search(original) else '')}
    records.append(record)
    _by_key[record['key']] = record
    _lookup[(namespace, context, kind, original)] = record
    _dirty = True
    USED_KEYS.add(record['key'])
    return record


def component_fields(namespace):
    fields = {'label', 'line_count', 'count_text'}
    if namespace in ('skull','hanabi','love_letter'):
        fields.add('name')
    if namespace == 'weiqi':
        fields.add('estimate_note')
    if namespace == 'sanguosha':
        fields.update(('name','description','public_label'))
    return fields


INPUT_PATTERNS = (
    ('key.sneak', r'(?:左\s*)?Shift(?![A-Za-z])|潜行|(?:left[- ]+)?shift(?![A-Za-z])|\bsneak(?:ing)?\b|\bcrouch(?:ing)?\b'),
    ('key.attack', r'左键|(?:鼠标)?左击|left[- ]click(?:ing|ed)?|left mouse(?: button)?'),
    ('key.use', r'右键|(?:鼠标)?右击|right[- ]click(?:ing|ed)?|right mouse(?: button)?'),
    ('key.drop', r'(?<![A-Za-z0-9_])Q(?![A-Za-z0-9_&])'),
    ('key.swapOffhand', r'(?<![A-Za-z0-9_])F(?![A-Za-z0-9_])'),
)


def input_mentions(value):
    """Identify controls, excluding the Queen rank and fixed debug shortcuts."""
    ranks = [(m.start(), m.end()) for m in re.finditer(
        r'(?:黑桃|红桃|红心|梅花|方块|[♠♥♣♦])Q|(?:单张|对子|三张|炸弹)\s+Q\b|(?:10|[AJQK])(?:[、，, /]+(?:10|[AJQK]))+', value)]
    found = []
    for binding, pattern in INPUT_PATTERNS:
        for match in re.finditer(pattern, value, flags=re.I if binding not in ('key.drop','key.swapOffhand') else 0):
            if any(start <= match.start() < end for start,end in ranks):
                continue
            if binding in ('key.drop','key.swapOffhand') and value.strip() == match[0]:
                continue  # A single rank/letter without an instruction is not a control.
            if any(start < match.end() and match.start() < end for start,end,_ in found):
                continue
            found.append((match.start(),match.end(),binding))
    return sorted(found)


def binding_positions(original):
    positions = {}
    offset = len(list(MACRO.finditer(original)))
    for _,_,binding in input_mentions(original):
        if binding not in positions:
            positions[binding] = offset + len(positions) + 1
    return positions


def replace_inputs(value, positions, english=False):
    # Add an action verb in English: a remapped control may be a keyboard key.
    for start,end,binding in reversed(input_mentions(value)):
        if binding not in positions:
            continue
        token = f'%{positions[binding]}$s'
        original = value[start:end]
        if english and binding in ('key.attack','key.use'):
            verb = 'pressing' if original.lower().endswith('ing') else 'press'
            if original[0].isupper():
                verb = verb.capitalize()
            token = verb + ' ' + token
        value = value[:start] + token + value[end:]
    if english and 'key.sneak' in positions:
        sneak = re.escape(f'%{positions["key.sneak"]}$s')
        value = re.sub('(' + sneak + r')[- ]+(?:press|Press) (%\d+\$s)',
                       r'hold \1 and press \2', value)
    return value


def template(original, namespace=None):
    """Preserve macro values as independently translated component arguments."""
    arguments = []
    def replace(match):
        value = match.group(0)
        if match[1] in component_fields(namespace):
            arguments.append('__fimel_raw__' + value)
        else:
            arguments.append({'translate': value, 'fallback': value})
        return f'%{len(arguments)}$s'
    value = MACRO.sub(replace, original.replace('%', '%%'))
    bindings = binding_positions(original)
    value = replace_inputs(value, bindings)
    arguments.extend({'keybind': binding} for binding in bindings)
    return value, arguments


def language_template(record, locale):
    """Argument indices belong to the Chinese source, even after reordering."""
    if locale=='ja_jp':
        from japanese_localization import template as japanese_template
        return japanese_template(record)
    if record.get('namespace')=='sanguosha' and record.get('kind')=='layout':return record[locale]
    # Hand-authored semantic control keys already use Minecraft's indexed
    # placeholders. Their runtime components provide the arguments directly.
    if not MACRO.search(record['zh_cn']) and re.search(r'%\d+\$s',record['zh_cn']):return record[locale]
    positions = {}
    for index, match in enumerate(MACRO.finditer(record['zh_cn']), 1):
        positions.setdefault(match[0], index)
    def replace(match):
        if match[0] not in positions:
            raise ValueError(f"Unknown translation argument {match[0]} in {record['key']}")
        return f'%{positions[match[0]]}$s'
    value = MACRO.sub(replace, record[locale].replace('%', '%%'))
    return replace_inputs(value, binding_positions(record['zh_cn']), locale == 'en_us')


def semantic_arguments(record):
    """Indexed source text supplies its argument components at the call site."""
    return not MACRO.search(record['zh_cn']) and bool(re.search(r'(?<!%)%\d+\$s',record['zh_cn']))


def polish_english(records):
    """Apply reviewed terminology, card naming and English fragment spacing."""
    overrides = json.loads((SOURCE.parent / 'english_overrides.json').read_text(encoding='utf-8'))
    glossary = json.loads((SOURCE.parent / 'glossary.json').read_text(encoding='utf-8'))
    rules = json.loads((SOURCE.parent / 'rules_english.json').read_text(encoding='utf-8'))
    reviewed_rules = {}
    for record in records:
        if record['namespace']=='sanguosha':continue  # Reviewed classic rules and fixed-width bilingual rows.
        if record['context'] != RULE_CONTEXTS.get(record['namespace'],'rules/show'):
            continue
        reviewed = rules.get(record['namespace'],{}).get(record['key'].rsplit('.',1)[-1])
        if reviewed is not None:
            reviewed_rules[(record['namespace'],record['zh_cn'])] = reviewed
    racer_terms = {
        'imitation cat': 'Copy Cat', 'dice merchant': 'Dicemonger', 'balls': 'Egg',
        'flip flops': 'Flip Flop', 'slime monster': 'Gunk', 'follower': 'Lackey',
        'jumping toad': 'Leaptoad', 'long legs': 'Legs', 'giant baby': 'Huge Baby',
        'behind the scenes strategist': 'Mastermind', 'big mouth monster': 'M.O.U.T.H.',
        'cengcengguai': 'Scoocher', 'captain': 'Skipper', 'stranger': 'Stickler',
        'sucker fish': 'Suckerfish', 'light bulb': 'Third Wheel', 'twins': 'Twin',
    }
    suits = {'黑桃': 'Spades', '红桃': 'Hearts', '红心': 'Hearts', '梅花': 'Clubs', '方块': 'Diamonds'}
    ranks = {'A': 'Ace', 'J': 'Jack', 'Q': 'Queen', 'K': 'King'}
    ordinal_contexts = {(r['namespace'],r['context']) for r in records if re.search(r'第\s*$',r['zh_cn'])}
    for record in records:
        original = record['zh_cn']
        namespace = record['namespace']
        if namespace=='sanguosha':continue  # Its own generator owns exact wording and padded row widths.
        english = record['en_us']
        values = {**overrides['common'], **overrides.get(namespace, {})}
        if original in values:
            english = values[original]
        elif original in glossary['common']:
            english = glossary['common'][original]
        english = reviewed_rules.get((namespace,original),english)
        if original.startswith('任一参与者离线，整桌暂停；全部原参与者重新上线后继续。'):
            english = ('If anyone disconnects, the whole table pauses until all original players return. '
                       'While waiting, use End Game at the table to vote to abort. Players returning after '
                       'the match has ended have old items and state cleared. Leaving your chair is not '
                       'quitting. Reloading retains the match; use the relevant action item to reopen '
                       'a window. The rules window itself does not pause play.')
        admin = re.search(r'/function ([a-z_]+):admin/abort',original)
        if admin and original.startswith('有命令权限的管理员'):
            english = (f'An administrator with command permission may run /function {admin[1]}:admin/abort '
                       'within eight blocks of a table in the same dimension to abort the nearest match '
                       'of this game while keeping the table. Players use the table menu and action items.')
        if original in glossary.get(namespace,{}):
            english = glossary[namespace][original]
        card = re.fullmatch(r'(黑桃|红桃|红心|梅花|方块)(A|[2-9]|10|J|Q|K)', original)
        if card:
            english = f'{ranks.get(card[2], card[2])} of {suits[card[1]]}'
        if namespace in ('chess','xiangqi'):
            chess_pieces={'王':'King','国王':'King','后':'Queen','王后':'Queen','皇后':'Queen','车':'Rook','象':'Bishop','马':'Knight','兵':'Pawn'}
            xiangqi_pieces={'帅':'General','将':'General','士':'Advisor','仕':'Advisor','象':'Elephant','相':'Elephant','马':'Horse','车':'Chariot','炮':'Cannon','砲':'Cannon','兵':'Soldier','卒':'Soldier'}
            pieces=chess_pieces if namespace=='chess' else xiangqi_pieces
            piece=re.fullmatch(r'(白|黑|红)?(国王|王后|皇后|[王后车象马兵帅将士仕相炮砲卒])',original)
            if piece and piece[2] in pieces:
                english=({'白':'White ','黑':'Black ','红':'Red '}.get(piece[1],''))+pieces[piece[2]]
            if namespace=='chess':
                if '车' in original:english=re.sub(r'\bcar\b','rook',english,flags=re.I)
                if '马' in original:english=re.sub(r'\bhorse\b','knight',english,flags=re.I)
                if '象' in original:english=re.sub(r'\belephant\b','bishop',english,flags=re.I)
        if namespace=='hanabi':
            english=re.sub(r'\b(?:tips?|prompts?)\b',lambda m:'clues' if m[0].lower().endswith('s') else 'clue',english,flags=re.I)
            english=re.sub(r'\b(?:hint|clue|prompt) tokens?\b',lambda m:'information tokens' if m[0].endswith('s') else 'information token',english,flags=re.I)
            english=re.sub(r'\bmistake tokens?\b',lambda m:'fuse tokens' if m[0].endswith('s') else 'fuse token',english,flags=re.I)
        if namespace in ('gomoku','weiqi'):
            english=re.sub(r'\bchess pieces\b','stones',english,flags=re.I)
            english=re.sub(r'\bchess piece\b','stone',english,flags=re.I)
            english=re.sub(r'\bchessboard\b','board',english,flags=re.I)
        if original == '关闭' and record.get('kind') == 'label' and 'settings/' in record['context']:
            english = 'Off'
        if namespace == 'magical_athlete':
            for old, new in racer_terms.items():
                english = re.sub(r'\b' + re.escape(old) + r'\b', lambda _: new, english, flags=re.I)
            english = re.sub(r'\bthis field\b', 'this race', english, flags=re.I)
            english = re.sub(r'\bmajor move(?:ment)?\b', 'main move', english, flags=re.I)
            english = re.sub(r'\bmain movement\b', 'main move', english, flags=re.I)
        if namespace == 'catan':
            english = re.sub(r'\binvention\b', 'Year of Plenty', english, flags=re.I)
        if namespace == 'bullshit':
            for old,new in {
                'smart person':'Questioner','smart people':'Questioners','smart player':'Questioner',
                'great wisdom':'Questioner','big reveal':'Questioner','Dasheng':'Questioner',
                'honest people':'Truth Tellers','honest person':'Truth Teller',
                'fools':'Bluffers','blind person':'Bluffer','cheater':'Bluffer',
            }.items():
                english=re.sub(r'\b'+re.escape(old)+r'\b',new,english,flags=re.I)
        if namespace == 'skull':
            english = re.sub(r'\bdeduct(?:ing)? cards\b', 'place discs face down', english, flags=re.I)
            english = re.sub(r'\bcall number\b', 'bid', english, flags=re.I)
        if not any(part in record['context'] for part in ('deck/', 'words/', 'themes/', 'question/')):
            if '张' in original:
                english = re.sub(r'\bsheets\b', 'cards', english, flags=re.I)
            english = re.sub(r'\bdata package\b', 'datapack', english, flags=re.I)
        if re.search(r'第\s*$',original) and 'No.' in english and 'match_over' not in record['context']:
            english = english.replace('No.', 'Round ')
        if (namespace,record['context']) in ordinal_contexts and re.match(r'^\s*[轮局](?:\s|[，。：·：]|开始|结束|行动)',original):
            english = re.sub(r'^\s*(?:round|game|hand|inning)s?\b\s*', '', english, flags=re.I)
        if original.strip() == '第$(place)名':
            english = 'Place $(place)' + ('\u3000' if original.endswith('\u3000') else '')
        if original == '\n第$(place)名：':
            english = '\nPlace $(place): '
        english = english.replace('press Q to throw out', 'press Q to drop')
        english = english.replace('press Q to throw ', 'press Q to drop ')
        english = re.sub(r'\bhand cards\b', 'cards', english, flags=re.I)
        english = re.sub(r'\bhand card\b', 'card', english, flags=re.I)
        if re.search(r'\d[^。\n]{0,16}(?:个字符|字符|字)', original):
            english = re.sub(r'\bwords\b', 'characters', english, flags=re.I)
        english = english.translate(str.maketrans({'：':': ', '，':', ', '（':' (', '）':')', '／':'/'}))
        english = re.sub(r'\[\s+([^\]\n]+?)\s+\]', r'[\1]', english)
        if original.endswith(('：', ':')):
            english = english.rstrip().rstrip(':：') + ': '
        if record.get('space_before') and english and english[0].isalnum() and not english[0].isspace():
            english = ' ' + english
        if record.get('space_after') and english and english[-1].isalnum():
            english += ' '
        record['en_us'] = english


def component(namespace, original, context, kind='text'):
    record = entry(namespace, original, context, kind)
    fallback, arguments = template(original, namespace)
    result = {'translate': record['key'], 'fallback': fallback}
    if arguments:
        result['with'] = arguments
    return result


@dataclass
class ObjectSpan:
    start: int
    end: int = 0
    parent: 'ObjectSpan | None' = None
    keys: set = field(default_factory=set)
    translated: bool = False
    function_args: bool = False


def spans(line):
    """Lex SNBT without parsing or changing selectors, IDs, numbers or commands."""
    objects = []
    strings = []
    stack = []
    pos = 0
    def record_key(index):
        if not stack:
            return
        start = max(0, index - 256)
        found = KEY_BEFORE.search(line[start:index + 1])
        if found and line[:start + found.start('key')].rstrip().endswith(('{', ',')):
            key = found['key'].strip('\'"')
            stack[-1].keys.add(key)
            if key == 'translate':
                stack[-1].translated = True
    for match in STRINGS.finditer(line):
        for index in range(pos, match.start()):
            char = line[index]
            if char == '{':
                parent = stack[-1] if stack else None
                obj = ObjectSpan(index, parent=parent)
                # Only inspect command text after the previous quoted token.
                # A /function example inside a dialog paragraph is not a call:
                # its non-whitespace tail can otherwise swallow later JSON.
                obj.function_args = bool(re.search(r'\bfunction\s+\S+\s*$', line[pos:index]))
                objects.append(obj)
                stack.append(obj)
            elif char == '}' and stack:
                stack.pop().end = index + 1
            elif char == ':':
                record_key(index)
        parent = stack[-1] if stack else None
        prefix_start = max(0, match.start() - 256)
        before = KEY_BEFORE.search(line[prefix_start:match.start()])
        key = before['key'].strip('\'"') if before else None
        if key and parent:
            parent.keys.add(key)
            if key == 'translate':
                parent.translated = True
        strings.append((match, parent, key, prefix_start + before.start('key') if before else None))
        pos = match.end()
    for index in range(pos, len(line)):
        if line[index] == '}' and stack:
            stack.pop().end = index + 1
        elif line[index] == ':':
            record_key(index)
    return objects, strings


def localize_line(namespace, context, line):
    if not line.strip() or line.lstrip().startswith('#'):
        return line, []
    has_dynamic_component = MACRO.search(line) and any(marker in line for marker in (
        'text', 'minecraft:item_name', 'minecraft:custom_name', 'title', 'contents'))
    if not CJK.search(line) and not has_dynamic_component:
        fields = '|'.join(re.escape(name) for name in component_fields(namespace))
        if not re.search(r'\b(?:' + fields + r''')["']?\s*[:=]|\b(?:''' + fields + r') (?:set|append)', line):
            return line, []
    # Developer logs retain their source strings and macro arguments.
    if re.search(r'\bfunction [a-z0-9_]+:log(?:\s|$)', line):
        return line, []
    item_context = context == 'items' or any(marker in line for marker in (
        'minecraft:item_name', 'minecraft:custom_name', 'minecraft:lore'))
    if item_context:
        context = 'items'
    _, strings = spans(line)
    replacements = []
    originals = []
    for match, parent, key, key_start in strings:
        value = unquote(match.group())
        # Item identity must stay identical across generators and card copies:
        # translated components participate in stacking and item predicates.
        if item_context and key == 'translate' and value.startswith('fimel_card.'):
            catalog()
            original = _by_key.get(value)
            if original:
                if semantic_arguments(original):continue  # Keep explicitly supplied arguments and control keys.
                if original['namespace']=='sanguosha' and original.get('kind')=='layout':
                    continue  # Bilingual lore rows already have stable per-card-type keys.
                canonical = entry(namespace, original['zh_cn'], 'items', 'text')
                if canonical['key'] != value:
                    replacements.append((match.start(), match.end(), js(canonical['key'])))
            continue
        if key in ('translate', 'fallback') or (parent and parent.translated):
            continue
        if key == 'name' and parent and 'objective' in parent.keys:
            continue  # Score holders are identifiers, never display labels.
        # Names/labels passed to macros deliberately remain string-valued.
        # Their rendering components use translate, so integers, player names,
        # custom glyphs and untranslated literals still render unchanged.
        is_component = key == 'text' and parent and not parent.function_args and parent.keys <= STYLE
        if is_component:
            catalog()
            existing = _by_key.get(value)
            if existing:
                # Repair literal keys emitted by an older generator while
                # retaining their stable key, fallback, arguments and style.
                fallback, arguments = template(existing['zh_cn'], namespace)
                translated = {'translate': value, 'fallback': fallback}
                if arguments:
                    translated['with'] = arguments
                replacements.append((key_start, match.end(), js(translated)[1:-1]))
                originals.append(existing['zh_cn'])
                continue
            if not CJK.search(value) and not MACRO.search(value):
                continue
            if MACRO.fullmatch(value):
                if MACRO.fullmatch(value)[1] in component_fields(namespace):
                    replacement = js(component(namespace, value, context))[1:-1]
                else:
                    replacement = js({'translate': value, 'fallback': value})[1:-1]
                originals.append(value)
            else:
                replacement = js(component(namespace, value, context))[1:-1]
                originals.append(value)
            if CJK.search(value) and parent:
                record = entry(namespace, value, context)
                before = line[:parent.start].rstrip()
                after = line[parent.end:].lstrip()
                # English requires word boundaries around separately styled
                # selectors/scores where Chinese does not require spaces.
                if re.search(r'\},\s*$', before):
                    record['space_before'] = True
                if re.match(r',\s*\{', after):
                    record['space_after'] = True
                global _dirty
                _dirty = True
            replacements.append((key_start, match.end(), replacement))
            continue
        # Command and JSON strings need recursive processing, never a scalar key.
        if any(marker in value for marker in ('{text:', '"text"', '{translate:', '"translate"', '"fallback"')) and CJK.search(value):
            nested, notes = localize_line(namespace, 'items' if item_context else context, value)
            if nested != value:
                replacements.append((match.start(), match.end(), js(nested)))
                originals.extend(notes)
            continue
        assignment = re.search(r'\bdata modify (?:storage|entity|block) .+? ([^\s]+) (?:set|append) value\s*$', line[:match.start()])
        target_field = assignment[1].rsplit('.', 1)[-1] if assignment else None
        is_typed = key in component_fields(namespace) or target_field in component_fields(namespace)
        direct_component = key in ('minecraft:item_name', 'minecraft:custom_name', 'CustomName') or (
            key in ('title', 'contents') and parent and not parent.function_args and 'type' in parent.keys)
        if direct_component and MACRO.search(value):
            replacements.append((match.start(), match.end(), js(component(namespace, value, context))))
            originals.append(value)
            continue
        if not CJK.search(value) and not is_typed:
            continue
        if is_typed:
            # Labels are UI-only structured components, including dynamic labels.
            # All of their macro consumers insert the component as a with argument.
            catalog()
            record = _by_key.get(value)
            if record:
                fallback, arguments = template(record['zh_cn'], namespace)
                replacement = {'translate': value, 'fallback': fallback}
                if arguments:
                    replacement['with'] = arguments
            else:
                replacement = component(namespace, value, context, key or target_field) if CJK.search(value) or MACRO.search(value) else {'text': value}
            replacements.append((match.start(), match.end(), js(replacement)))
            originals.append(record['zh_cn'] if record else value)
            continue
        if key in ('minecraft:item_name', 'minecraft:custom_name', 'CustomName'):
            replacements.append((match.start(), match.end(), js(component(namespace, value, context, 'text' if item_context else 'name'))))
        elif key in ('title', 'label', 'contents') and parent and not parent.function_args and (
                'type' in parent.keys or 'action' in parent.keys or key == 'contents'):
            replacements.append((match.start(), match.end(), js(component(namespace, value, context, key))))
        else:
            # Display data and function arguments keep their existing NBT types.
            # Chinese strings used as internal identifiers must be explicitly
            # excluded here rather than changing gameplay data types.
            replacements.append((match.start(), match.end(), js(entry(namespace, value, context, key or 'value')['key'])))
        originals.append(value)
    for start, end, value in sorted(replacements, reverse=True):
        line = line[:start] + value + line[end:]
    return refresh_bindings(namespace, context, line), originals


def refresh_bindings(namespace, context, line):
    """Upgrade existing components as well as newly generated input hints."""
    catalog()
    objects, strings = spans(line)
    replacements = []
    for obj in sorted(objects,key=lambda item:item.end-item.start,reverse=True):
        if not obj.end or not obj.translated or any(a<=obj.start and obj.end<=b for a,b,_ in replacements):
            continue
        own = [item for item in strings if item[1] is obj]
        key = next((unquote(m[0]) for m,_,k,_ in own if k=='translate'),None)
        record = _by_key.get(key)
        if record and semantic_arguments(record):continue
        if record and record['namespace']=='sanguosha' and record.get('kind')=='layout':continue
        if not record or record['context']=='i18n/component':
            if key and MACRO.fullmatch(key) and MACRO.fullmatch(key)[1] in component_fields(namespace):
                # Upgrade an old scalar macro consumer to accept the component.
                record = entry(namespace,key,context)
                key = record['key']
            elif record and MACRO.fullmatch(record['zh_cn']):
                record = entry(namespace,record['zh_cn'],context)
                key = record['key']
            else:
                continue
        fallback, arguments = template(record['zh_cn'], namespace)
        members = [js('translate')+':'+js(key),js('fallback')+':'+js(fallback)]
        if arguments:
            members.append(js('with')+':'+js(arguments))
        for member in _members(line[obj.start:obj.end]):
            member_key = re.match(r'''\s*["']?([A-Za-z_]+)["']?\s*:''',member)
            if not member_key or member_key[1] not in ('translate','fallback','with'):
                # An outer translated HUD row may contain independently
                # translated extra/hover components with their own keybinds.
                # Refresh these before replacing the enclosing object.
                members.append(refresh_bindings(namespace,context,member) if '{' in member else member)
        replacements.append((obj.start,obj.end,'{'+','.join(members)+'}'))
    for start,end,value in sorted(replacements,reverse=True):
        line = line[:start]+value+line[end:]
    return line


def localize_text_leaf(namespace, context, line):
    """Literal .text writes need a component merge, not a translated scalar."""
    match = re.match(r'(?P<prefix>\$?(?:execute .*? run )?)data modify (?P<target>storage (?:fimel_title:io .+|ito:hud answer\.extra\[1\]))\.text set value (?P<value>"(?:\\.|[^"\\])*"|\'(?:\\.|[^\'\\])*\')$', line)
    if not match and namespace=='sanguosha':
        match=re.match(r'(?P<prefix>\$?(?:execute .*? run )?)data modify (?P<target>storage sanguosha:\S+ .+)\.text set value (?P<value>"(?:\\.|[^"\\])*"|\'(?:\\.|[^\'\\])*\')$',line)
    if not match:
        return None
    value = unquote(match['value'])
    catalog()
    if value in _by_key:
        value = _by_key[value]['zh_cn']
    if not CJK.search(value):
        return None
    result = js(component(namespace, value, context))
    return (f"{match['prefix']}data remove {match['target']}.text\n"
            f"{match['prefix']}data modify {match['target']} merge value {result}", [value])


NBT_SCALARS = {
    ('hanabi', 'reward/full_hint/select_card'): {'full_hint_revealed_name'},
    ('ito', 'themes/check'): {'data.ito.theme.text'},
    ('weiqi', 'game/result_text'): {'data.weiqi.result'},
    ('wenfei', 'round/place_at'): {'question.text'},
    ('wenfei', 'round/resolve'): {'result.correct.text'},
    ('wenfei', 'ui/answer'): {'secret'},
    ('wenfei', 'ui/rating'): {'current'},
}
NBT_COMPONENT = re.compile(r'''\{[^{}\n]*?["']?nbt["']?\s*:\s*(["'])(.*?)\1[^{}\n]*\}''')


def bridge_scalars(namespace, context, line):
    """Resolve the few scalar NBT labels into components at the output boundary.

    Numbers and player-authored answers retain their original representation.
    These call sites read controller or scratch storage, never an as-player loop.
    """
    if '# i18n:resolved' in line:
        return line
    paths = NBT_SCALARS.get((namespace, context), set())
    before = []
    for match in reversed(list(NBT_COMPONENT.finditer(line))):
        path = match[2]
        if namespace == 'skull' and path in ('revealed.name', 'removed.name'):
            if re.search(r'''interpret["']?\s*:\s*true''', match[0]):
                continue
            node = match[0][:-1] + ',interpret:true}'
            line = line[:match.start()] + node + line[match.end():]
            continue
        if path not in paths:
            continue
        if namespace == 'wenfei' and context == 'round/place_at' and path == 'question.text':
            path = 'question'
        node = match[0]
        origin = re.search(r'''["']?(storage|entity)["']?\s*:\s*(["'])(.*?)\2''', node)
        if not origin:
            raise ValueError(f'Missing NBT source in {node}')
        slot = str(len(before))
        before.extend([
            'data modify storage cardtable:i18n value set value ""',
            f'data modify storage cardtable:i18n value set from {origin[1]} {origin[3]} {path}',
            'function cardtable:i18n/coerce',
            f'data modify storage cardtable:i18n nbt.v{slot} set from storage cardtable:i18n component',
        ])
        style = re.findall(r'''["']?(color|bold|italic)["']?\s*:\s*("[^"\n]*"|'[^'\n]*'|true|false)''', node)
        replacement = f'{{nbt:"nbt.v{slot}",storage:"cardtable:i18n",interpret:true'
        replacement += ''.join(',' + key + ':' + value for key, value in style) + '}'
        line = line[:match.start()] + replacement + line[match.end():]
    if before:
        return '# i18n:resolved\n' + '\n'.join(before + [line])
    return line


def normalize_copies(namespace, context, line):
    if namespace=='sanguosha':
        match=re.match(r'(?P<prefix>\$?(?:execute .*? run )?)data modify (?P<target>(?:storage|entity) .+)\.text set from (?P<source>.+)$',line)
        if match:
            prefix=match['prefix'];target=match['target']
            source,owner,path=target.split(' ',2)
            return (f'{prefix}data modify storage cardtable:i18n value set from {match["source"]}\n'
                    f'{prefix}function sanguosha:i18n/coerce\n'
                    f'{prefix}function cardtable:i18n/clear_content '+js({'source':source,'target':owner,'path':path})+'\n'
                    f'{prefix}data modify {target} merge from storage cardtable:i18n component')
    # Guandan's earlier pass copied a component as a whole; bring that form
    # through the same style-preserving coercion as the original text-leaf copy.
    if namespace == 'guandan' and context == 'game/public_wild_label':
        line = line.replace('data.guandan.action.text set from', 'data.guandan.action.text.text set from')
    localized_copies={
        ('decrypto','words/save'):None,
        ('guandan','game/commit'):None,
        ('guandan','game/public_wild_label'):None,
        ('guandan','hint/status'):None,
        ('guandan','hud/public_row'):None,
        ('guandan','ui/stack_fragment'):'hover_event.value.text',
        ('ito','form/open'):None,
        ('ito','hud/build'):None,
        ('ito','ui/button'):None,
        ('liars_holdem','showdown/append_card'):'chat_card.text',
    }
    identity=(namespace,context)
    if identity in localized_copies:
        restriction=localized_copies[identity]
        match=re.match(r'(?P<prefix>\$?(?:execute .*? run )?)data modify (?P<target>(?:storage|entity) .+)\.text set from (?P<source>.+)$',line)
        if match and (restriction is None or restriction in line):
            prefix=match['prefix'];target=match['target']
            return (f'{prefix}data modify storage cardtable:i18n value set from {match["source"]}\n'
                    f'{prefix}function cardtable:i18n/coerce\n'
                    f'{prefix}data remove {target}.text\n'
                    f'{prefix}data modify {target} merge from storage cardtable:i18n component')
    # A localized question is a scalar key in the question bank, but becomes a
    # component when it is inserted into a dialog or a scored placement line.
    if namespace == 'wenfei' and context in ('form/build', 'round/place_at'):
        match = re.match(r'(.*?data modify )(storage wenfei:\S+ )(.+)\.text set from (entity .+)$', line)
        if match and ('correct.text' in line or 'current.text' in line):
            prefix = match[1].split('data modify ')[0]
            target = match[2] + match[3]
            return (f'{prefix}data remove {target}.text\n'
                    f'{prefix}data modify {target}.translate set from {match[4]}')
    # Topic labels are copied from string-valued question metadata. Other label
    # copies already carry components (player names and Guandan card patterns).
    if namespace == 'ito' and context == 'ui/topics' and re.search(r'\blabel set from ', line):
        match = re.match(r'(.*?data modify )(storage ito:ui label) set from (.+)', line)
        if match:
            prefix = match[1].split('data modify ')[0]
            return (f'{prefix}data modify {match[2]} set value {{translate:""}}\n'
                    f'{prefix}data modify {match[2]}.translate set from {match[3]}')
    return line


def typed_parameters():
    global _typed_parameters
    if _typed_parameters is None:
        _typed_parameters = {}
        for path in (PACK / 'data').rglob('*.mcfunction'):
            parts = path.relative_to(PACK / 'data').parts
            namespace = parts[0]
            if namespace not in GAMES and namespace != 'cardtable':
                continue
            source = path.read_text(encoding='utf-8-sig')
            fields = set()
            for field in component_fields(namespace):
                variable = '$(' + field + ')'
                if variable not in source:
                    continue
                if re.search(r'''(?:["']?(?:text|translate)["']?\s*:|minecraft:(?:item_name|custom_name)\s*=)\s*["'][^\n]*?''' + re.escape(variable), source) or re.search(r'"with"\s*:\s*\[[^\n]*?' + re.escape(variable), source):
                    fields.add(field)
            if fields:
                _typed_parameters[namespace + ':' + '/'.join(parts[2:])[:-11]] = fields
    return _typed_parameters


def normalize_macro_call(line):
    """Coerce display-only parameters atomically, including pre-i18n saves."""
    existing = re.search(r'function cardtable:i18n/call (\{.*\})$', line)
    if existing:
        args = json.loads(existing[1])
        fields = typed_parameters().get(args['fn'])
        for field in DISPLAY_FIELDS:
            if fields is not None:
                args[field] = int(field in fields)
            else:
                args.setdefault(field,0)
        if args['fn'].startswith('sanguosha:'):
            args.update({field:int(field in (fields or set())) for field in ('description','public_label')})
        return line[:existing.start()] + 'function cardtable:i18n/call ' + js(args)
    match = re.search(r'\bfunction ([a-z0-9_]+:[a-z0-9_/]+) with (storage|entity) (\S+)(?: (\S+))?\s*$', line)
    if not match or match[1].startswith('cardtable:i18n/'):
        return line
    fields = typed_parameters().get(match[1])
    if not fields:
        return line
    path = match[4] or ''
    arguments = {'fn': match[1], 'source': match[2], 'target': match[3], 'path': path,
                 'prefix': path + '.' if path else ''}
    arguments.update({field: int(field in fields) for field in DISPLAY_FIELDS})
    if match[1].startswith('sanguosha:'):
        arguments.update({field:int(field in fields) for field in ('description','public_label')})
    return line[:match.start()] + 'function cardtable:i18n/call ' + js(arguments)


def atomic_component_merges(line):
    """Set text components atomically, preserving all non-display metadata."""
    match = re.match(r'^(?P<prefix>.*?)data merge (?P<source>storage|entity) (?P<target>\S+) (?P<body>\{.*\})\s*$', line)
    if not match or 'store ' in match['prefix']:
        return line
    content = {'text', 'translate', 'selector', 'score', 'nbt', 'keybind', 'object'}
    allowed = STYLE | content | {'translate','fallback','with','entity','block','storage','separator'}
    components = []
    def extract(body, path=''):
        remaining = []
        for member in _members(body):
            field = re.match(r'''\s*("(?:\\.|[^"\\])*"|'(?:\\.|[^'\\])*'|[\w.:-]+)\s*:\s*(.*)$''', member)
            value = field[2].strip() if field else ''
            if field and value.startswith('{') and value.endswith('}'):
                keys = {m.group(1).strip('\'"') for child in _members(value)
                        if (m := re.match(r'''\s*("(?:\\.|[^"\\])*"|'(?:\\.|[^'\\])*'|[\w.:-]+)\s*:''',child))}
                child_path = path + field[1]
                if keys & content and keys <= allowed:
                    components.append((child_path, value))
                    continue
                rest = extract(value, child_path + '.')
                remaining.append(field[1] + ':' + rest)
            else:
                remaining.append(member)
        return '{' + ','.join(remaining) + '}'
    remaining = extract(match['body'])
    if not components:
        return line
    prefix = match['prefix']
    destination = match['source'] + ' ' + match['target']
    result = []
    if remaining != '{}':
        result.append(prefix + 'data merge ' + destination + ' ' + remaining)
    result.extend(prefix + 'data modify ' + destination + ' ' + key + ' set value ' + value for key, value in components)
    return '\n'.join(result)


def reset_component_content(line):
    """A text-leaf replacement keeps style/siblings, but no old content type.

    Removing only .text leaves an earlier translate/with/nbt in the compound.
    In particular a later literal player answer can remain hidden by translate.
    """
    match = re.match(r'^(?P<prefix>\$?(?:execute .*? run )?)data remove (?P<source>storage|entity) (?P<target>\S+) (?P<path>\S+)\.text$', line)
    if not match:
        return line
    args = {key: match[key] for key in ('source', 'target', 'path')}
    return match['prefix'] + 'function cardtable:i18n/clear_content ' + js(args)


def guard_font_writes(line):
    """NBT list wildcards create a new compound when their list is empty."""
    match = re.search(r'data modify storage fimel_title:io (\S*extra\[(?:\]|\{.*?\}\]))\.font set value ', line)
    if not match:
        return line
    path = match[1]
    guard = 'if data storage fimel_title:io ' + path
    if guard in line[:match.start()]:
        return line
    return line[:match.start()] + 'execute ' + guard + ' run ' + line[match.start():]


def localize_output(path, text):
    path = Path(path).resolve()
    if path.suffix == '.json' and path.name in ('sounds.json', 'zh_cn.json', 'en_us.json'):
        alias_file = SOURCE.parent / 'sound_aliases.json'
        if alias_file.exists() and 'assets' in path.parts:
            aliases = json.loads(alias_file.read_text(encoding='utf-8'))
            for original, replacement in aliases.items():
                text = text.replace('"' + original + '"', '"' + replacement + '"')
            if path.parent.name == 'lang':
                data = json.loads(text)
                def order(key):
                    match = re.match(r'fimel_card\.game\.(\d+)\.', key)
                    return int(match[1]) if match else 0, key
                text = json.dumps(dict(sorted(data.items(), key=lambda item: order(item[0]))), ensure_ascii=False, indent=2) + '\n'
            return text
    try:
        parts = path.relative_to(PACK / 'data').parts
    except ValueError:
        return text
    if path.suffix != '.mcfunction' or path.stem.startswith('test_') or any(part in ('debug', '_debug_', 'test', 'tests') for part in parts):
        return text
    namespace = parts[0]
    if namespace not in GAMES and namespace != 'cardtable':
        return text
    context = '/'.join(parts[2:])[:-len('.mcfunction')]
    if namespace=='sanguosha' and context.startswith('i18n/'):return text  # Legacy display-value matching is protocol data.
    output = []
    logical = []
    pending = ''
    for physical in text.splitlines():
        part = physical.lstrip() if pending else physical
        if part.rstrip().endswith('\\'):
            pending += part.rstrip()[:-1]
        else:
            logical.append(pending + part)
            pending = ''
    if pending:
        logical.append(pending)
    for line in logical:
        if line.startswith('# 原中文：'):
            catalog()
            try:
                notes=json.loads(line[len('# 原中文：'):])
            except (ValueError,TypeError):
                notes=None
            if isinstance(notes,list):
                line='# 原中文：'+js([_by_key[v]['zh_cn'] if isinstance(v,str) and v in _by_key else v for v in notes])
            if output and output[-1].startswith('# 原中文：'):
                output[-1] = line
            else:
                output.append(line)
            continue
        # Repair score holders from the initial localization pass. This also
        # protects generators that serialize scoreboard names as components.
        line = re.sub(r'''(["']?score["']?\s*:\s*\{\s*["']?name["']?\s*:\s*)\{"text":("(?:\\.|[^"\\])*")\}''',r'\1\2',line)
        leaf = localize_text_leaf(namespace, context, line)
        localized, originals = leaf if leaf else localize_line(namespace, context, line)
        localized = normalize_copies(namespace, context, localized)
        localized = bridge_scalars(namespace, context, localized)
        localized = "\n".join(atomic_component_merges(part) for part in localized.splitlines())
        localized = '\n'.join(reset_component_content(part) for part in localized.splitlines())
        localized = '\n'.join(guard_font_writes(part) for part in localized.splitlines())
        localized = '\n'.join(normalize_macro_call(part) for part in localized.splitlines())
        localized = '\n'.join(part[1:] if part.startswith('$') and not MACRO.search(part) else part
                              for part in localized.splitlines())
        if originals:
            while output and output[-1].startswith('# 原中文：'):
                output.pop()
            output.append('# 原中文：' + js(list(dict.fromkeys(originals))))
        output.append(localized)
    return '\n'.join(output) + ('\n' if text.endswith('\n') else '')


def _members(value):
    """Split an SNBT object at top-level commas, preserving original spelling."""
    result=[];start=1;depth=0;quote=None;escaped=False
    for index,char in enumerate(value[1:-1],1):
        if quote:
            if escaped:escaped=False
            elif char=='\\':escaped=True
            elif char==quote:quote=None
        elif char in ('"',"'"):quote=char
        elif char in '{[':depth+=1
        elif char in '}]':depth-=1
        elif char==',' and depth==0:
            result.append(value[start:index]);start=index+1
    result.append(value[start:-1])
    return result


def source_line(namespace,line):
    """Restore Chinese source for legacy postprocessors that edit existing files."""
    reset=re.search(r'function cardtable:i18n/clear_content (\{.*\})$',line)
    if reset:
        args=json.loads(reset[1])
        line=line[:reset.start()]+'data remove '+args['source']+' '+args['target']+' '+args['path']+'.text'
    call=re.search(r'function cardtable:i18n/call (\{.*\})$',line)
    if call:
        args=json.loads(call[1])
        line=line[:call.start()]+'function '+args['fn']+' with '+args['source']+' '+args['target']+(' '+args['path'] if args['path'] else '')
    objects,strings=spans(line)
    catalog()
    replacements=[]
    semantic_spans=[]
    for obj in sorted(objects,key=lambda item:item.end-item.start,reverse=True):
        if not obj.end or not obj.translated or any(a<=obj.start and obj.end<=b for a,b,_ in replacements):continue
        own=[item for item in strings if item[1] is obj]
        key=next((unquote(m[0]) for m,_,k,_ in own if k=='translate'),None)
        record=_by_key.get(key)
        if record and semantic_arguments(record):
            semantic_spans.append((obj.start,obj.end));continue
        if not record and (not key or not MACRO.fullmatch(key)):continue
        original=record['zh_cn'] if record else key
        fallback=next((unquote(m[0]) for m,_,k,_ in own if k=='fallback'),None)
        if record and fallback is not None:
            expected,_=template(record['zh_cn'],namespace)
            # Exact generated fallbacks round-trip to the untouched source,
            # including mixed spellings such as Shift and 潜行 in one hint.
            if fallback != expected:
                variables=[m[0] for m in MACRO.finditer(record['zh_cn'])]
                bindings=binding_positions(record['zh_cn'])
                for binding in bindings:
                    start,end,_=next(m for m in input_mentions(record['zh_cn']) if m[2]==binding)
                    variables.append(record['zh_cn'][start:end])
                original=re.sub(r'(?<!%)%(\d+)\$s',lambda m:variables[int(m[1])-1],fallback).replace('%%','%')
        rest=[]
        for member in _members(line[obj.start:obj.end]):
            member_key=re.match(r'''\s*["']?([A-Za-z_]+)["']?\s*:''',member)
            if not member_key or member_key[1] not in ('translate','fallback','with'):rest.append(member)
        before=KEY_BEFORE.search(line[max(0,obj.start-256):obj.start])
        field_name=before['key'].strip('\'"') if before else None
        assignment=re.search(r'\bdata modify .+ ([^\s]+) set value\s*$',line[:obj.start])
        target_field=assignment[1].rsplit('.',1)[-1] if assignment else None
        ui_member=obj.parent and bool({'action','actions','exit_action','type'} & obj.parent.keys) and not obj.parent.function_args
        scalar=not rest and ((field_name in component_fields(namespace) and not ui_member) or target_field in component_fields(namespace))
        replacement=js(original) if scalar else '{text:'+js(original)+(','+','.join(rest) if rest else '')+'}'
        replacements.append((obj.start,obj.end,replacement))
    for match,_,key,_ in strings:
        if any(a<=match.start() and match.end()<=b for a,b in semantic_spans):continue
        if any(a<=match.start() and match.end()<=b for a,b,_ in replacements):continue
        value=unquote(match[0])
        if value in _by_key:
            replacements.append((match.start(),match.end(),js(_by_key[value]['zh_cn'])))
        elif ('"translate"' in value or '{translate:' in value) and CJK.search(value):
            nested=source_line(namespace,value)
            if nested!=value:replacements.append((match.start(),match.end(),js(nested)))
    for start,end,value in sorted(replacements,reverse=True):line=line[:start]+value+line[end:]
    return line


def read_text(path,encoding=None,errors=None):
    """Generators read source Chinese; players receive the localized build output."""
    path=Path(path)
    text=path.read_text(encoding=encoding,errors=errors)
    try:parts=path.resolve().relative_to(PACK/'data').parts
    except ValueError:return text
    if path.suffix!='.mcfunction' or parts[0] not in {*GAMES,'cardtable'}:return text
    lines=[source_line(parts[0],line) if not line.lstrip().startswith('#') else line
           for line in text.splitlines() if not line.startswith('# 原中文：')]
    return '\n'.join(lines)+ ('\n' if text.endswith('\n') else '')


def write_text(path, text, encoding=None, errors=None, newline=None):
    with Path(path).open('w', encoding=encoding, errors=errors, newline=newline) as output:
        return output.write(localize_output(path, text))


def write_bytes(path, data):
    path = Path(path)
    if path.suffix in ('.mcfunction', '.json'):
        data = localize_output(path, data.decode('utf-8')).encode('utf-8')
    return path.write_bytes(data)
