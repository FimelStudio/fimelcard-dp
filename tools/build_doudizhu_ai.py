"""Build bounded public-information Dou Dizhu evaluation (no hidden-hand reads)."""
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
BOT = ROOT / 'data/doudizhu/function/bot'


def put(name, lines):
    (BOT / (name + '.mcfunction')).write_text('\n'.join(lines) + '\n', encoding='utf-8')


def build():
    # Own hand only. Shared by play and auction, without changing selections.
    counts = []
    for r in range(3, 18):
        counts += [f'scoreboard players set #have{r} dd_ctx 0',
                   f'execute as @e[tag=dd.hand,scores={{dd_rank={r}}}] run scoreboard players add #have{r} dd_ctx 1']
    put('counts', counts)
    memory = ['# Deck minus own hand minus public discards; never inspect an opponent rank.',
              'scoreboard players set #unseen_single dd_ctx 0',
              'scoreboard players set #unseen_pair dd_ctx 0',
              'scoreboard players set #unseen_bombs dd_ctx 0']
    for r in range(3, 18):
        memory += [f'scoreboard players set #unseen{r} dd_ctx {4 if r < 16 else 1}',
                   f'scoreboard players operation #unseen{r} dd_ctx -= #have{r} dd_ctx',
                   f'execute as @e[tag=dd.card,scores={{dd_owner=-1,dd_rank={r}}}] if score @s dd_id = #bot_table dd_ctx run scoreboard players remove #unseen{r} dd_ctx 1',
                   f'execute if score #unseen{r} dd_ctx matches 1.. run scoreboard players set #unseen_single dd_ctx {r}',
                   f'execute if score #unseen{r} dd_ctx matches 2.. run scoreboard players set #unseen_pair dd_ctx {r}',
                   f'execute if score #unseen{r} dd_ctx matches 4 run scoreboard players add #unseen_bombs dd_ctx 1']
    memory += ['scoreboard players set #unseen_rocket dd_ctx 0',
               'execute if score #unseen16 dd_ctx matches 1 if score #unseen17 dd_ctx matches 1 run scoreboard players set #unseen_rocket dd_ctx 1']
    put('memory', memory)

    # Actors are filtered by table before this function is entered; count cards only.
    put('seat_context', [
        'scoreboard players operation #bot_other dd_ctx = @s dd_seat',
        'scoreboard players set #bot_count dd_ctx 0',
        'execute as @e[tag=dd.card] if score @s dd_id = #bot_table dd_ctx if score @s dd_owner = #bot_other dd_ctx run scoreboard players add #bot_count dd_ctx 1',
        'execute unless score #bot_count dd_ctx matches 1.. run return 0',
        'scoreboard players operation #bot_wrap dd_ctx < @s dd_seat',
        'execute if score @s dd_seat > #bot_seat dd_ctx run scoreboard players operation #bot_next dd_ctx < @s dd_seat',
        'execute unless score #bot_seat dd_ctx = #bot_lord dd_ctx unless score @s dd_seat = #bot_lord dd_ctx run scoreboard players operation #bot_mate dd_ctx = @s dd_seat',
        'execute unless score #bot_seat dd_ctx = #bot_lord dd_ctx unless score @s dd_seat = #bot_lord dd_ctx run scoreboard players operation #bot_mate_count dd_ctx = #bot_count dd_ctx',
        'execute unless score #bot_seat dd_ctx = #bot_lord dd_ctx unless score @s dd_seat = #bot_lord dd_ctx run scoreboard players operation #bot_mate_shape dd_ctx = @s dd_ai_shape',
        'execute if score @s dd_seat = #bot_lord dd_ctx run scoreboard players operation #bot_lord_pass dd_ctx = @s dd_ai_pass',
    ])
    put('tactics_context', [
        'scoreboard players set #bot_next dd_ctx 99',
        'scoreboard players set #bot_wrap dd_ctx 99',
        'scoreboard players set #bot_mate dd_ctx 0',
        'scoreboard players set #bot_mate_count dd_ctx 99',
        'scoreboard players set #bot_mate_shape dd_ctx 0',
        'scoreboard players set #bot_lord_pass dd_ctx 0',
        'execute as @e[tag=dd.actor] if score @s dd_id = #bot_table dd_ctx unless score @s dd_seat = #bot_seat dd_ctx run function doudizhu:bot/seat_context',
        'execute if score #bot_next dd_ctx matches 99 run scoreboard players operation #bot_next dd_ctx = #bot_wrap dd_ctx',
        'scoreboard players set #bot_feed_single dd_ctx 0',
        'execute if score #bot_next dd_ctx = #bot_mate dd_ctx if score #bot_mate_count dd_ctx matches 1 run scoreboard players set #bot_feed_single dd_ctx 1',
        'function doudizhu:bot/memory',
    ])
    # Greedy residual estimate: runs, pairs, triples and available wings. Bounded,
    # disjoint run counters; this is an estimate, not an exact minimum-hand solver.
    shape = ['# Evaluate the hand AFTER each candidate; do not mutate the real hand.',
             'scoreboard players set #shape_groups dd_ctx 0',
             'scoreboard players set #shape_single_run dd_ctx 0',
             'scoreboard players set #shape_pair_run dd_ctx 0',
             'scoreboard players set #shape_triples dd_ctx 0',
             'scoreboard players set #shape_wings dd_ctx 0']
    for r in range(3, 18):
        shape += [f'scoreboard players operation #left{r} dd_ctx = #have{r} dd_ctx',
                  f'scoreboard players operation #left{r} dd_ctx -= #r{r} dd_ctx',
                  f'execute if score #left{r} dd_ctx matches 1.. run scoreboard players add #shape_groups dd_ctx 1',
                  f'execute if score #left{r} dd_ctx matches 3 run scoreboard players add #shape_triples dd_ctx 1',
                  f'execute if score #left{r} dd_ctx matches 1..2 run scoreboard players add #shape_wings dd_ctx 1']
        if r <= 14:
            for kind, match, minimum in [('single', '1', 5), ('pair', '2', 3)]:
                key = f'#shape_{kind}_run'
                shape += [f'execute unless score #left{r} dd_ctx matches {match} run scoreboard players set {key} dd_ctx 0',
                          f'execute if score #left{r} dd_ctx matches {match} run scoreboard players add {key} dd_ctx 1',
                          f'execute if score {key} dd_ctx matches {minimum} run scoreboard players remove #shape_groups dd_ctx {minimum-1}',
                          f'execute if score {key} dd_ctx matches {minimum+1}.. run scoreboard players remove #shape_groups dd_ctx 1',
                          f'execute if score {key} dd_ctx matches {minimum} run scoreboard players remove #shape_wings dd_ctx {minimum}',
                          f'execute if score {key} dd_ctx matches {minimum+1}.. run scoreboard players remove #shape_wings dd_ctx 1']
    shape += ['scoreboard players operation #shape_triples dd_ctx < #shape_wings dd_ctx',
              'scoreboard players operation #shape_groups dd_ctx -= #shape_triples dd_ctx',
              'scoreboard players set #shape_weight dd_ctx 14',
              'scoreboard players operation #shape_groups dd_ctx *= #shape_weight dd_ctx',
              'scoreboard players operation #bot_cost dd_ctx += #shape_groups dd_ctx']
    put('shape', shape)

    tactics = ['# Public upper bounds are certain; pass/shape observations are soft evidence.',
               'scoreboard players set #bot_control dd_ctx 0',
               'execute if score #type dd_ctx matches 1 unless score #high dd_ctx < #unseen_single dd_ctx run scoreboard players set #bot_control dd_ctx 1',
               'execute if score #type dd_ctx matches 2 unless score #high dd_ctx < #unseen_pair dd_ctx run scoreboard players set #bot_control dd_ctx 1',
               '# Prefer a guaranteed re-entry when the residual hand is small.',
               'execute if score #bot_control dd_ctx matches 1 if score #bot_total dd_ctx matches ..6 run scoreboard players remove #bot_cost dd_ctx 34',
               '# Upstream farmer: make the landlord spend control cards. Never split bombs just to top.',
               'execute unless score #bot_seat dd_ctx = #bot_lord dd_ctx if score #bot_next dd_ctx = #bot_lord dd_ctx if score #type dd_ctx matches 1..2 if score #bot_type dd_ctx matches 1..2 if score #high dd_ctx matches 12..15 run scoreboard players remove #bot_cost dd_ctx 30',
               'execute unless score #bot_seat dd_ctx = #bot_lord dd_ctx if score #bot_next dd_ctx = #bot_lord dd_ctx if score #type dd_ctx matches 1..2 if score #bot_type dd_ctx matches 1..2 if score #high dd_ctx matches 14..15 run scoreboard players remove #bot_cost dd_ctx 12',
               '# Following a high single previously declined by landlord is slightly more attractive.',
               'execute unless score #bot_seat dd_ctx = #bot_lord dd_ctx if score #type dd_ctx matches 1 if score #bot_lord_pass dd_ctx matches 11.. unless score #high dd_ctx < #bot_lord_pass dd_ctx run scoreboard players remove #bot_cost dd_ctx 8',
               '# Lead low singles/pairs to the next-seat teammate with one/two cards.',
               'execute if score #bot_type dd_ctx matches 0 if score #bot_next dd_ctx = #bot_mate dd_ctx if score #bot_mate_count dd_ctx matches 1 if score #type dd_ctx matches 1 run scoreboard players remove #bot_cost dd_ctx 140',
               'execute if score #bot_type dd_ctx matches 0 if score #bot_next dd_ctx = #bot_mate dd_ctx if score #bot_mate_count dd_ctx matches 2 if score #bot_mate_shape dd_ctx matches 2 if score #type dd_ctx matches 2 run scoreboard players remove #bot_cost dd_ctx 95',
               '# Matching teammate\'s observed sequence is only a small preference, not proof.',
               'execute if score #bot_type dd_ctx matches 0 if score #bot_next dd_ctx = #bot_mate dd_ctx if score #type dd_ctx matches 6..10 if score #type dd_ctx = #bot_mate_shape dd_ctx run scoreboard players remove #bot_cost dd_ctx 16',
               '# When nobody else has a higher pair, play AA before KK to keep flexible re-entry.',
               'execute if score #type dd_ctx matches 2 if score #bot_control dd_ctx matches 1 if score #bot_total dd_ctx matches 7.. if score #high dd_ctx matches 14..15 run function doudizhu:bot/control_pair',
               'execute if score #bot_type dd_ctx matches 2 if score #type dd_ctx matches 2 if score #high dd_ctx matches 14 if score #left13 dd_ctx matches 2 if score #bot_total dd_ctx matches 7.. run scoreboard players remove #bot_cost dd_ctx 12',
              ]
    put('tactics', tactics)
    put('control_pair', [
        'scoreboard players set #lower_pair dd_ctx 0',
        *[f'execute if score #left{r} dd_ctx matches 2 run scoreboard players set #lower_pair dd_ctx 1' for r in range(11, 14)],
        'execute if score #lower_pair dd_ctx matches 1 run scoreboard players remove #bot_cost dd_ctx 80',
    ])
    put('finish_plan', [
        '# Bounded two-move check: can the complete residual hand be played at once?',
        'execute if score #n dd_ctx = #bot_total dd_ctx run return 0',
        'tag @e[tag=dd.hand,scores={dd_selected=1}] add dd.ai_candidate',
        'scoreboard players set @e[tag=dd.hand] dd_selected 1',
        'scoreboard players set @e[tag=dd.hand,tag=dd.ai_candidate] dd_selected 0',
        'function doudizhu:rules/classify',
        'execute if score #type dd_ctx matches 1.. if score #bot_control dd_ctx matches 1 if score #unseen_bombs dd_ctx matches 0 if score #unseen_rocket dd_ctx matches 0 run scoreboard players remove #bot_cost dd_ctx 220',
        'execute if score #type dd_ctx matches 1.. run scoreboard players remove #bot_cost dd_ctx 22',
        'scoreboard players set @e[tag=dd.hand] dd_selected 0',
        'scoreboard players set @e[tag=dd.hand,tag=dd.ai_candidate] dd_selected 1',
        'tag @e[tag=dd.hand] remove dd.ai_candidate',
        '# Restore every classification scratch score for consider and subsequent candidates.',
        'function doudizhu:rules/classify',
    ])

    strength = ['# Auction uses the 17-card own hand only; no bottom cards or opponents.',
                'function doudizhu:bot/counts',
                'scoreboard players set #bid_strength dd_ctx 0',
                'scoreboard players set #bid_run dd_ctx 0']
    for r in range(3, 18):
        strength += [f'execute if score #have{r} dd_ctx matches 4 run scoreboard players add #bid_strength dd_ctx 9']
        if r <= 14:
            strength += [f'execute unless score #have{r} dd_ctx matches 1.. run scoreboard players set #bid_run dd_ctx 0',
                         f'execute if score #have{r} dd_ctx matches 1.. run scoreboard players add #bid_run dd_ctx 1',
                         'execute if score #bid_run dd_ctx matches 5 run scoreboard players add #bid_strength dd_ctx 4',
                         'execute if score #bid_run dd_ctx matches 6.. run scoreboard players add #bid_strength dd_ctx 1']
        if r <= 11:
            strength += [f'execute if score #have{r} dd_ctx matches 1 run scoreboard players remove #bid_strength dd_ctx 1',
                         f'execute if score #have{r} dd_ctx matches 3 run scoreboard players add #bid_strength dd_ctx 2']
    for r, weight in [(14, 1), (15, 3), (16, 4), (17, 6)]:
        strength += [f'scoreboard players operation #bid_gain dd_ctx = #have{r} dd_ctx',
                     f'scoreboard players set #bid_weight dd_ctx {weight}',
                     'scoreboard players operation #bid_gain dd_ctx *= #bid_weight dd_ctx',
                     'scoreboard players operation #bid_strength dd_ctx += #bid_gain dd_ctx']
    strength += ['execute if score #have16 dd_ctx matches 1 if score #have17 dd_ctx matches 1 run scoreboard players add #bid_strength dd_ctx 5',
                 'scoreboard players set #bid_target dd_ctx 0',
                 'execute if score #bid_strength dd_ctx matches 6.. run scoreboard players set #bid_target dd_ctx 1',
                 'execute if score #bid_strength dd_ctx matches 12.. run scoreboard players set #bid_target dd_ctx 2',
                 'execute if score #bid_strength dd_ctx matches 19.. run scoreboard players set #bid_target dd_ctx 3']
    put('bid_strength', strength)


if __name__ == '__main__':
    build()
