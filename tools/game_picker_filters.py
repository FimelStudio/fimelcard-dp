"""选游种类／人数筛选：运行时重排八切片图标，横纵边缘间距均为4像素。"""
from pathlib import Path
import json
import re
import i18n

# 人数指真人数；人机补位计入可开局人数。分队合作但有对手的归为对抗。
# 命悬一线包含蛛丝合作和红线竞争，因此同时归入两类。
GAME_FILTERS = {
    1: (False, True, [4]), 2: (False, True, list(range(2, 9))),
    3: (True, False, list(range(2, 6))), 4: (False, True, list(range(2, 6))),
    5: (False, True, list(range(3, 9))), 6: (False, True, list(range(3, 9))),
    7: (False, True, list(range(3, 7))), 8: (False, True, list(range(2, 9))),
    9: (False, True, list(range(2, 7))), 10: (False, True, list(range(1, 9))),
    11: (False, True, list(range(2, 9))), 12: (False, True, [1, 2]),
    13: (False, True, [1, 2]), 14: (False, True, [1, 2]),
    15: (False, True, [1, 2, 3, 4]), 16: (False, True, [5, 6, 7, 8]),
    17: (False, True, list(range(2, 7))), 18: (False, True, [1, 2, 3, 4]),
    19: (True, True, list(range(2, 9))), 20: (False, True, [1, 2]),
    21: (False, True, [2, 3, 4]), 22: (False, True, [2, 3, 4]),
    23: (False, True, list(range(2, 7))), 24: (False, True, [2, 3, 4, 5, 6, 7, 8]),
}
OPTIONS = (
    ('kind', 30, [('全部', 'All'), ('合作', 'Cooperative'), ('对抗', 'Competitive')]),
    ('count', 40, [('全部', 'All')] + [(f'{n}人', f'{n}') for n in range(1, 9)]),
)


def js(value):
    return json.dumps(value, ensure_ascii=False, separators=(',', ':'))


def tr(zh, en):
    record = i18n.entry('cardtable', zh, 'menu/picker/filters')
    if not record['en_us']:
        record['en_us'] = en
        i18n._dirty = True
    return {'translate': record['key'], 'fallback': zh}


def put(pack, name, lines):
    path = Path(pack) / f'data/cardtable/function/menu/picker/{name}.mcfunction'
    path.parent.mkdir(parents=True, exist_ok=True)
    originals = list(dict.fromkeys(json.loads(value) for line in lines for value in
        re.findall(r'"fallback":("(?:[^"\\]|\\.)*")', line)))
    if originals:
        lines = ['# 原中文：' + js(originals), *lines]
    i18n.write_text(path, '\n'.join(lines) + '\n', encoding='utf-8', newline='\n')


def option(value, code, zh, en, selected=False):
    result = {**tr(f' [{zh}] ', f' [{en}] '), 'color': 'gold' if selected else 'aqua'}
    if selected:
        result['bold'] = True
    else:
        result['click_event'] = {'action': 'run_command', 'command': f'trigger ct_game_pick set $(f{code + value})'}
    return result


def filter_rows():
    """静态完整目录仍可供注册器读取；真正打开时使用玩家本次筛选状态。"""
    from game_picker_ui import ICON_ROW_WIDTH
    rows = []
    for field, code, options in OPTIONS:
        label = tr('游戏种类：', 'Game type: ') if field == 'kind' else tr('游戏人数：', 'Players: ')
        rows.append({'type': 'minecraft:plain_message', 'width': ICON_ROW_WIDTH,
                     'contents': {**label, 'color': 'white', 'extra': [
                         option(n, code, *labels, selected=n == 0) for n, labels in enumerate(options)]}})
    return rows


def metadata(game, capacity):
    if not 1 <= game < 30:
        raise ValueError('游戏编号30及以后须先扩展筛选提交编码，不能与30～48的筛选值冲突')
    if game not in GAME_FILTERS:
        raise ValueError(f'游戏{game}尚未填写GAME_FILTERS，不能发布不准确的筛选结果')
    coop, versus, counts = GAME_FILTERS[game]
    return {'id': game, 'coop': int(coop), 'versus': int(versus),
            'players': {f'p{n}': 1 for n in [0, *counts] if n <= capacity}}


def build_templates(pack, capacity, meta):
    from game_picker_ui import render_icons, game_number
    dialog = render_icons(meta)
    dialog['body'] = dialog['body'][:2]
    dialog['body'][1]['contents']['extra'][0] = '__kind_row__'
    dialog['body'][1]['contents']['extra'][2] = '__count_row__'
    source = js(dialog).replace('"__kind_row__"', '$(kind_row)').replace('"__count_row__"', '$(count_row)')
    entries = []
    for action in meta['actions']:
        game = game_number(action)
        entry = metadata(game, capacity)
        entry['slices'] = []
        for strip in range(8):
            entry['slices'].append([
                {'text': chr(0xE600 + game * 8 + strip), 'font': 'card:game_icons', 'color': 'white',
                 'shadow_color': 0, 'click_event': {'action': 'run_command', 'command': action['action']['command']},
                 'hover_event': {'action': 'show_text', 'value': action['label']}},
                {'text': chr(0xE800 + game * 8 + strip), 'font': 'card:game_icons'}])
        entries.append(entry)
    put(pack, f'prepare{capacity}', [
        '# 原中文：筛选项与游戏目录；复用原图标八切片，运行时仅拼接可见游戏。',
        '$data modify storage cardtable:picker dialog set value ' + source,
        '$data modify storage cardtable:picker candidates set value ' + js(entries),
        'function cardtable:menu/picker/assemble'])


def build_runtime(pack):
    from game_picker_ui import ICON_ROW_WIDTH,ICON_COLUMNS,icon_font,grid_padding
    root = Path(pack) / 'data/cardtable/function'
    put(pack, 'load', [
        '# 筛选属于每位玩家的临时窗口状态，重载后失效。',
        'scoreboard objectives add ct_pick_kind dummy',
        'scoreboard objectives add ct_pick_count dummy',
        'scoreboard players reset * ct_pick_kind',
        'scoreboard players reset * ct_pick_count'])
    # 保留原有注册器依赖的open中pN字段和桌型分支；只替换最终显示入口。
    path = root / 'menu/picker/open.mcfunction'
    text = path.read_text(encoding='utf-8')
    close_enable = 'scoreboard players enable @a[tag=ct.switch_actor,limit=1] ct_ui_close'
    if close_enable not in text:
        text = 'scoreboard players set @a[tag=ct.switch_actor,limit=1] ct_ui_close 0\n' + close_enable + '\n' + text
    text = text.replace('menu/picker/show8 with', 'menu/picker/prepare8 with').replace('menu/picker/show4 with', 'menu/picker/prepare4 with')
    anchor = 'execute if score @s ct_capacity matches 8 run return'
    line = 'function cardtable:menu/picker/filters with storage cardtable:picker\n'
    if line not in text:
        index = text.index(anchor)
        text = text[:index] + line + text[index:]
    i18n.write_text(path, text, encoding='utf-8', newline='\n')
    path = root / 'menu/next_game.mcfunction'
    i18n.write_text(path, '\n'.join([
        '# 每次主动打开目录，两项默认全部；筛选刷新直接调用picker/open以保留选项。',
        'scoreboard players set @a[tag=ct.switch_actor,limit=1] ct_pick_kind 0',
        'scoreboard players set @a[tag=ct.switch_actor,limit=1] ct_pick_count 0',
        'function cardtable:menu/picker/open', '']), encoding='utf-8', newline='\n')
    lines = [
        'scoreboard players operation #filter_kind ct_ctx = @a[tag=ct.switch_actor,limit=1] ct_pick_kind',
        'scoreboard players operation #filter_count ct_ctx = @a[tag=ct.switch_actor,limit=1] ct_pick_count',
        'execute store result storage cardtable:picker filter_count int 1 run scoreboard players get #filter_count ct_ctx',
    ]
    for field, code, options in OPTIONS:
        label = tr('游戏种类：', 'Game type: ') if field == 'kind' else tr('游戏人数：', 'Players: ')
        lines.append(f'data modify storage cardtable:picker {field}_row set value ' + js({**label, 'color': 'white', 'extra': []}))
        for value, labels in enumerate(options):
            # 每次重绘都更换nonce，旧窗口点击不能再次生效。
            lines += [
                'scoreboard players operation #pick_button ct_ctx = #pick_nonce ct_ctx',
                f'scoreboard players add #pick_button ct_ctx {code + value}',
                f'execute store result storage cardtable:picker f{code + value} int 1 run scoreboard players get #pick_button ct_ctx',
                f'function cardtable:menu/picker/option_{field}_{value} with storage cardtable:picker',
            ]
            choice = option(value, code, *labels)
            put(pack, f'option_{field}_{value}', [
                '$data modify storage cardtable:picker option set value ' + js(choice),
                f'execute if score #filter_{field} ct_ctx matches {value} run data remove storage cardtable:picker option.click_event',
                f'execute if score #filter_{field} ct_ctx matches {value} run data modify storage cardtable:picker option.color set value "gold"',
                f'execute if score #filter_{field} ct_ctx matches {value} run data modify storage cardtable:picker option.bold set value true',
                f'data modify storage cardtable:picker {field}_row.extra append from storage cardtable:picker option',
            ])
    put(pack, 'filters', lines)
    put(pack, 'eligible', [
        'scoreboard players set #pick_allowed ct_ctx 1',
        'execute if score #filter_kind ct_ctx matches 1 unless data storage cardtable:picker candidate{coop:1} run scoreboard players set #pick_allowed ct_ctx 0',
        'execute if score #filter_kind ct_ctx matches 2 unless data storage cardtable:picker candidate{versus:1} run scoreboard players set #pick_allowed ct_ctx 0',
        '$execute unless data storage cardtable:picker candidate.players.p$(filter_count) run scoreboard players set #pick_allowed ct_ctx 0',
    ])
    put(pack, 'assemble', [
        'scoreboard players set #pick_visible ct_ctx 0',
        'scoreboard players set #pick_row ct_ctx 0',
        'function cardtable:menu/picker/reset_row',
        'function cardtable:menu/picker/next',
        'execute if score #pick_col ct_ctx matches 1.. run function cardtable:menu/picker/flush_row',
        'function cardtable:menu/picker/pad_grid',
        'execute if score #pick_visible ct_ctx matches 0 run data modify storage cardtable:picker dialog.body append value ' + js({
            'type': 'minecraft:plain_message', 'width': ICON_ROW_WIDTH,
            'contents': {**tr('没有符合筛选条件的游戏。可切回“全部”；四人桌无法容纳5～8人。',
                              'No matching games. Try All; a four-seat table cannot seat 5–8 players.'), 'color': 'gray'}}),
        'function cardtable:menu/picker/show_filtered with storage cardtable:picker',
        '# 大模板仅用于本次同步执行；避免每次重绘把上次窗口递归传入宏参数。',
        'data remove storage cardtable:picker dialog',
        'data remove storage cardtable:picker candidates',
        'data remove storage cardtable:picker candidate',
    ])
    put(pack, 'next', [
        'execute unless data storage cardtable:picker candidates[0] run return 0',
        'data modify storage cardtable:picker candidate set from storage cardtable:picker candidates[0]',
        'function cardtable:menu/picker/eligible with storage cardtable:picker',
        'execute if score #pick_allowed ct_ctx matches 1 run function cardtable:menu/picker/append_icon',
        'data remove storage cardtable:picker candidates[0]',
        'function cardtable:menu/picker/next',
    ])
    put(pack, 'reset_row', [
        'scoreboard players set #pick_col ct_ctx 0',
        'data modify storage cardtable:picker lines set value ' + js([{'text': '', 'extra': []} for _ in range(8)]),
    ])
    put(pack, 'append_icon', [
        f'data modify storage cardtable:picker lines[{n}].extra append from storage cardtable:picker candidate.slices[{n}][]'
        for n in range(8)] + [
        'scoreboard players add #pick_visible ct_ctx 1',
        'scoreboard players add #pick_col ct_ctx 1',
        'execute if score #pick_col ct_ctx matches 6 run function cardtable:menu/picker/flush_row',
    ])
    lines = ['data modify storage cardtable:picker row set value ' + js({
        'type': 'minecraft:plain_message', 'width': ICON_ROW_WIDTH, 'contents': {'text': '', 'extra': []}})]
    for n in range(8):
        lines.append(f'data modify storage cardtable:picker row.contents.extra append from storage cardtable:picker lines[{n}].extra[]')
        if n < 7:
            lines.append('data modify storage cardtable:picker row.contents.extra append value ' + js({'text': '\n'}))
    maximum=max(len(json.loads((Path(pack)/f'docs/game-icons/picker{cap}-original.json').read_text(encoding='utf8'))['actions']) for cap in (4,8))
    rows=(maximum+ICON_COLUMNS-1)//ICON_COLUMNS
    for row in range(rows):
        put(pack,f'row_font_{row}',[
            'data modify storage cardtable:picker row.contents.extra[{font:"card:game_icons"}].font set value '+js(icon_font(row))])
    put(pack,'row_font',['$function cardtable:menu/picker/row_font_$(row_index)'])
    put(pack, 'flush_row', lines + [
        'execute store result storage cardtable:picker row_index int 1 run scoreboard players get #pick_row ct_ctx',
        'function cardtable:menu/picker/row_font with storage cardtable:picker',
        'execute if score #pick_row ct_ctx matches 0 run data modify storage cardtable:picker dialog.body append value '+js({
            'type':'minecraft:plain_message','width':ICON_ROW_WIDTH,'contents':{'text':'','extra':[]}}),
        'execute if score #pick_row ct_ctx matches 1.. run data modify storage cardtable:picker dialog.body[-1].contents.extra append value {text:"\\n"}',
        'data modify storage cardtable:picker dialog.body[-1].contents.extra append from storage cardtable:picker row.contents.extra[]',
        'scoreboard players add #pick_row ct_ctx 1',
        'function cardtable:menu/picker/reset_row',
    ])
    put(pack,'pad_grid',[
        f'execute if score #pick_row ct_ctx matches {row} run data modify storage cardtable:picker dialog.body[-1].contents.extra append value '+js(part)
        for row in range(1,rows+1) for part in grid_padding(row)])
    put(pack, 'show_filtered', ['$dialog show @a[tag=ct.switch_actor,limit=1] $(dialog)'])
    lines = [
        'data modify storage cardtable:picker candidate set value {}',
        'scoreboard players operation #filter_kind ct_ctx = @s ct_pick_kind',
        'scoreboard players operation #filter_count ct_ctx = @s ct_pick_count',
        'execute store result storage cardtable:picker filter_count int 1 run scoreboard players get #filter_count ct_ctx',
    ]
    for game in GAME_FILTERS:
        for capacity in (4, 8):
            lines.append(f'execute if score #pick_choice ct_ctx matches {game} if score @e[tag=ct.switch_controller,limit=1] ct_capacity matches {capacity} run data modify storage cardtable:picker candidate set value ' + js(metadata(game, capacity)))
    put(pack, 'validate', lines + ['function cardtable:menu/picker/eligible with storage cardtable:picker'])
    put(pack, 'apply_filter', [
        'execute if score #pick_choice ct_ctx matches 30..32 run scoreboard players operation @s ct_pick_kind = #pick_choice ct_ctx',
        'execute if score #pick_choice ct_ctx matches 30..32 run scoreboard players remove @s ct_pick_kind 30',
        'execute if score #pick_choice ct_ctx matches 40..48 run scoreboard players operation @s ct_pick_count = #pick_choice ct_ctx',
        'execute if score #pick_choice ct_ctx matches 40..48 run scoreboard players remove @s ct_pick_count 40',
        'tag @s add ct.switch_actor',
        'execute as @e[tag=ct.switch_controller,limit=1] at @s run function cardtable:menu/picker/open',
        'tag @s remove ct.switch_actor',
        'tag @e[tag=ct.switch_controller] remove ct.switch_controller',
    ])
    path = root / 'menu/picker/handle.mcfunction'
    text = path.read_text(encoding='utf-8')
    old = 'execute unless score #pick_choice ct_ctx matches 1..24 run return run function cardtable:menu/picker/invalid'
    if old in text:
        text = text.replace(old, '\n'.join([
            'scoreboard players set #pick_valid ct_ctx 0',
            'execute if score #pick_choice ct_ctx matches 1..24 run scoreboard players set #pick_valid ct_ctx 1',
            'execute if score #pick_choice ct_ctx matches 30..32 run scoreboard players set #pick_valid ct_ctx 1',
            'execute if score #pick_choice ct_ctx matches 40..48 run scoreboard players set #pick_valid ct_ctx 1',
            'execute unless score #pick_valid ct_ctx matches 1 run return run function cardtable:menu/picker/invalid',
        ]))
    anchor = 'scoreboard players reset @s ct_pick_table'
    if 'function cardtable:menu/picker/apply_filter' not in text:
        text = text.replace(anchor, '\n'.join([
            'execute if score #pick_choice ct_ctx matches 30..48 run return run function cardtable:menu/picker/apply_filter',
            'function cardtable:menu/picker/validate',
            'execute unless score #pick_allowed ct_ctx matches 1 run return run function cardtable:menu/picker/invalid',
            anchor,
        ]), 1)
    i18n.write_text(path, text, encoding='utf-8', newline='\n')
    # 独立load钩子可升级既有牌桌，无需改公共版本号；离座和无效提交清理私人筛选。
    path = root / 'load.mcfunction'
    text = path.read_text(encoding='utf-8')
    if 'function cardtable:menu/picker/load' not in text:
        text = text.replace('scoreboard players reset * ct_pick_base', 'scoreboard players reset * ct_pick_base\nfunction cardtable:menu/picker/load', 1)
    i18n.write_text(path, text, encoding='utf-8', newline='\n')
    for name in ('menu/picker/invalid', 'seat/remove_player'):
        path = root / f'{name}.mcfunction'
        text = path.read_text(encoding='utf-8')
        if 'scoreboard players reset @s ct_pick_kind' not in text:
            text += 'scoreboard players reset @s ct_pick_kind\nscoreboard players reset @s ct_pick_count\n'
        i18n.write_text(path, text, encoding='utf-8', newline='\n')
    i18n.flush()
