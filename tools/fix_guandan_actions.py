"""筛选人机候选、限制每刻搜索量，并保持过牌清理和按钮颜色。"""
from i18n import read_text as i18n_read_text
from collections import Counter
import json
from pathlib import Path

PACK = Path(__file__).resolve().parents[1]


def candidates():
    for rank in range(2, 17):
        for size in range(1, 11 if rank <= 14 else 3):
            yield ([rank] * size, size if size <= 3 else 8)
    for ranks, copies, kind in [([14, 2, 3, 4, 5], 1, 7),
                                ([14, 2, 3], 2, 5), ([14, 2], 3, 6)]:
        yield ([rank for rank in ranks for _ in range(copies)], kind)
    for copies, length, kind in [(1, 5, 7), (2, 3, 5), (3, 2, 6)]:
        for first in range(2, 16 - length):
            yield ([rank for rank in range(first, first + length) for _ in range(copies)], kind)
    yield ([15, 15, 16, 16], 10)
    for triple in range(2, 15):
        for pair in range(2, 17):
            if triple != pair:
                yield ([triple] * 3 + [pair] * 2, 4)


def queue():
    lines = ['# 仅保留手牌可能凑齐、且可能跟上上一手的组合；正式提交仍重新验牌。']
    for kind in range(1, 11):
        # 五张连牌也可能是同花顺，必须和其他炸弹一样保留跨牌型应牌资格。
        lines += [f'scoreboard players set #bot_kind{kind} gd_ctx {int(kind >= 7)}']
        if kind < 7:
            lines += [f'execute if score @s gd_lastkind matches 0 run scoreboard players set #bot_kind{kind} gd_ctx 1',
                      f'execute if score @s gd_lastkind matches {kind} run scoreboard players set #bot_kind{kind} gd_ctx 1']
    lines += ['execute if score @s gd_lastkind matches 9 run scoreboard players set #bot_kind7 gd_ctx 1']
    for ranks, kind in candidates():
        conditions = ' '.join(f'if score #bot_r{rank} gd_ctx matches {count}..' for rank, count in sorted(Counter(ranks).items()))
        payload = json.dumps({'ranks': ranks}, separators=(',', ':'))
        lines.append(f'execute if score #bot_kind{kind} gd_ctx matches 1 {conditions} run data modify entity @s data.guandan.bot.todo append value {payload}')
    return '\n'.join(lines) + '\n'


def begin():
    lines = ['scoreboard players operation @s gd_botepoch = @s gd_epoch',
             'scoreboard players set @s gd_botclock 0',
             'scoreboard players set @s gd_best -1000000',
             'scoreboard players set @e[tag=gd.cards] gd_botpick 0',
             'function guandan:cards/context',
             'function guandan:cards/reset_counts',
             'execute as @e[tag=gd.cards] if score @s gd_owner = #actor gd_ctx run function guandan:cards/count']
    for rank in range(2, 17):
        lines.append(f'scoreboard players operation #bot_r{rank} gd_ctx = #r{rank} gd_ctx')
        if rank <= 14:
            lines.append(f'scoreboard players operation #bot_r{rank} gd_ctx += #wild gd_ctx')
    lines += ['data modify entity @s data.guandan.bot.todo set value []',
              'function guandan:bot/queue',
              'scoreboard players set #bot_team gd_ctx -1',
              'scoreboard players set #last_team gd_ctx -2',
              'execute as @e[tag=gd.board] if score @s gd_seat = #actor gd_ctx run scoreboard players operation #bot_team gd_ctx = @s gd_team',
              'scoreboard players operation #bot_lastseat gd_ctx = @s gd_lastseat',
              'execute as @e[tag=gd.board] if score @s gd_seat = #bot_lastseat gd_ctx run scoreboard players operation #last_team gd_ctx = @s gd_team',
              'execute store result entity @s data.guandan.bot.partner int 1 run scoreboard players get #last_team gd_ctx']
    return '\n'.join(lines) + '\n'


TICK = '''function guandan:system/context
scoreboard players add @s gd_botclock 1
execute if score @s gd_state matches 2 if score @s gd_botclock matches 20.. run return run function guandan:bot/tribute
execute unless score @s gd_state matches 3 run return 0
execute if score @s gd_anim matches 1.. run return 0
scoreboard players operation #actor gd_ctx = @s gd_turn
scoreboard players set #isbot gd_ctx 0
execute as @e[tag=gd.board,tag=gd.bot,scores={gd_rank=0}] if score @s gd_seat = #actor gd_ctx run scoreboard players set #isbot gd_ctx 1
execute unless score #isbot gd_ctx matches 1 run return 0
# 真人的5秒过牌缓存不阻挡人机；兼容更新前留下的缓存。
scoreboard players set @s gd_auto 0
execute unless score @s gd_botepoch = @s gd_epoch run function guandan:bot/begin
execute unless score @s gd_botclock matches 12.. run return 0
''' + ('execute if data entity @s data.guandan.bot.todo[0] run function guandan:bot/step\n' * 6) + '''execute if score @s gd_botclock matches 60.. run data modify entity @s data.guandan.bot.todo set value []
execute unless data entity @s data.guandan.bot.todo[0] run function guandan:bot/finish
'''

FINISH = '''# 没找到候选或候选重新验证失败时，跟牌不出、领出最小单张，保证回合继续。
execute if score @s gd_best matches -1000000 run return run function guandan:clock/timeout
execute as @e[tag=gd.cards] if score @s gd_owner = #actor gd_ctx run scoreboard players operation @s gd_sel = @s gd_botpick
scoreboard players operation #choice gd_ctx = @s gd_bestchoice
function guandan:game/submit
execute unless score #ok gd_ctx matches 1 run function guandan:clock/timeout
'''


def normalize_actions(game, name, text):
    if game == 'doudizhu' and name == 'dialog/play_buttons':
        text = text.replace('"text":"不出"}', '"text":"不出","color":"red"}')
    if game != 'guandan':
        return text
    if name == 'ui/play_buttons':
        text = text.replace('label:"提示",color:"aqua"', 'label:"提示",color:"white"')
        text = text.replace('label:"不出",color:"yellow"', 'label:"不出",color:"red"')
    if name == 'ui/open':
        text = text.replace('label:"取消所选",color:"gray"', 'label:"清空所选",color:"white"')
    if name in ('bot/begin', 'bot/tick', 'bot/finish', 'bot/queue'):
        marker = '# table-pause: end\n'
        guard = text[:text.index(marker) + len(marker)] if marker in text else ''
        text = guard + {'bot/begin': begin, 'bot/tick': lambda: TICK,
                        'bot/finish': lambda: FINISH, 'bot/queue': queue}[name]()
    if name == 'game/pass' and '# 过牌清除本人的选牌' not in text:
        anchor = 'scoreboard players add @s gd_passes 1'
        text = text.replace(anchor, '''# 过牌清除本人的选牌，不影响其他玩家尚未提交的选择。
execute as @e[tag=gd.cards] if score @s gd_owner = #actor gd_ctx run scoreboard players set @s gd_sel 0
execute as @e[tag=gd.cards] if score @s gd_owner = #actor gd_ctx run tag @s remove gd.selected
''' + anchor)
    if name == 'autopass/check' and '#probe_bot' not in text:
        anchor = 'scoreboard players operation #actor gd_ctx = @s gd_turn\n'
        text = text.replace(anchor, anchor + '''# 人机自行决定出牌或不出，不使用真人自动过牌计时。
scoreboard players set #probe_bot gd_ctx 0
execute as @e[tag=gd.board,tag=gd.bot] if score @s gd_seat = #actor gd_ctx run scoreboard players set #probe_bot gd_ctx 1
execute if score #probe_bot gd_ctx matches 1 run return 0
''')
    return text


def build():
    from build_table_pause_guards import write_guarded
    paths = [('doudizhu', 'dialog/play_buttons')]
    paths += [('guandan', name) for name in ('ui/play_buttons', 'ui/open', 'game/pass',
              'autopass/check', 'bot/begin', 'bot/tick', 'bot/finish', 'bot/queue')]
    for game, name in paths:
        path = PACK / f'data/{game}/function/{name}.mcfunction'
        text = i18n_read_text(path, encoding='utf8') if path.exists() else ''
        write_guarded(path, normalize_actions(game, name, text), encoding='utf8')


if __name__ == '__main__':
    build()
