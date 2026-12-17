"""Build bounded public-information Dou Dizhu evaluation (no hidden-hand reads)."""
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
BOT = ROOT / 'data/doudizhu/function/bot'


def put(name, lines):
    (BOT / (name + '.mcfunction')).write_text('\n'.join(lines) + '\n', encoding='utf-8')


def build():
    # Public uninterrupted lead streak, retained on reload and reset on each deal.
    for name,anchor,line in [
        ('load','scoreboard objectives add dd_ai_pass dummy','scoreboard objectives add dd_ai_chain dummy'),
        ('system/install','scoreboard objectives add dd_ai_pass dummy','scoreboard objectives add dd_ai_chain dummy'),
        ('deal/start','execute as @e[tag=dd.actors] run scoreboard players set @s dd_ai_pass 0','execute as @e[tag=dd.actors] run scoreboard players set @s dd_ai_chain 0'),
        ('player/clear_state','scoreboard players reset @s dd_action','scoreboard players reset @s dd_ai_chain')]:
        p=ROOT/'data/doudizhu/function'/(name+'.mcfunction');s=p.read_text(encoding='utf-8')
        if line not in s:s=s.replace(anchor,anchor+'\n'+line)
        p.write_text(s,encoding='utf-8')
    p=ROOT/'data/cardtable/function/uninstall/finish.mcfunction';s=p.read_text(encoding='utf-8')
    if 'scoreboard objectives remove dd_ai_chain' not in s:s=s.replace('scoreboard objectives remove dd_ai_pass','scoreboard objectives remove dd_ai_pass\nscoreboard objectives remove dd_ai_chain')
    p.write_text(s,encoding='utf-8')
    put('observe_play',[
        '# Same-format leads after both opponents pass are public tempo evidence.',
        'scoreboard players set #observe_chain dd_ctx 0',
        'execute if score #type dd_ctx = @s dd_ai_shape if score @e[tag=dd.current,limit=1] dd_type matches 0 if score @s dd_seat = @e[tag=dd.current,limit=1] dd_last run scoreboard players set #observe_chain dd_ctx 1',
        'execute unless score #observe_chain dd_ctx matches 1 run scoreboard players set @s dd_ai_chain 0',
        'scoreboard players add @s dd_ai_chain 1',
        'execute if score @s dd_ai_chain matches 5.. run scoreboard players set @s dd_ai_chain 4',
        'scoreboard players operation @s dd_ai_shape = #type dd_ctx',
        '# Later plays invalidate earlier soft pass-strength evidence.',
        'scoreboard players set @s dd_ai_pass 0'])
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
        'execute if score @s dd_seat = #bot_lord dd_ctx run scoreboard players operation #bot_lord_shape dd_ctx = @s dd_ai_shape',
        'execute if score @s dd_seat = #bot_lord dd_ctx run scoreboard players operation #bot_lord_chain dd_ctx = @s dd_ai_chain',
        'execute if score @s dd_seat = @e[tag=dd.current,limit=1] dd_last run scoreboard players operation #bot_last_count dd_ctx = #bot_count dd_ctx',
        'execute if score @s dd_seat = @e[tag=dd.current,limit=1] dd_last run scoreboard players operation #bot_last_chain dd_ctx = @s dd_ai_chain',
    ])
    put('tactics_context', [
        'scoreboard players set #bot_next dd_ctx 99',
        'scoreboard players set #bot_wrap dd_ctx 99',
        'scoreboard players set #bot_mate dd_ctx 0',
        'scoreboard players set #bot_mate_count dd_ctx 99',
        'scoreboard players set #bot_mate_shape dd_ctx 0',
        'scoreboard players set #bot_lord_pass dd_ctx 0',
        'scoreboard players set #bot_lord_shape dd_ctx 0',
        'scoreboard players set #bot_lord_chain dd_ctx 0',
        'scoreboard players set #bot_last_count dd_ctx 99',
        'scoreboard players set #bot_last_chain dd_ctx 0',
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

    # Compare covering against passing, using public upper bounds rather than
    # claiming the landlord owns all unseen cards. Pass evidence is only a cost.
    risk = ['scoreboard players set #cover_risk dd_ctx 0']
    for r in range(3, 18):
        risk += [f'scoreboard players set #cover_rank dd_ctx {r}',
                 f'execute if score #cover_rank dd_ctx > #cover_threshold dd_ctx if score #bot_type dd_ctx matches 1 run scoreboard players operation #cover_risk dd_ctx += #unseen{r} dd_ctx',
                 f'execute if score #cover_rank dd_ctx > #cover_threshold dd_ctx if score #bot_type dd_ctx matches 2 if score #unseen{r} dd_ctx matches 2.. run scoreboard players add #cover_risk dd_ctx 1']
    risk += ['execute if score #bot_enemy_min dd_ctx < #bot_len dd_ctx run scoreboard players set #cover_risk dd_ctx 0']
    put('cover_risk', risk)
    # Count potential runs even when some ranks have extra copies. This catches
    # breaking a straight hidden inside pairs, or breaking a consecutive airplane.
    patterns = ['scoreboard players set #cover_patterns dd_ctx 0']
    for kind, copies, minimum, weight in [('straight', 1, 5, 8), ('pairs', 2, 3, 12), ('plane', 3, 2, 16)]:
        patterns += [f'scoreboard players set #cover_{kind} dd_ctx 0']
        for r in range(3, 15):
            patterns += [f'execute unless score #left{r} dd_ctx matches {copies}.. run scoreboard players set #cover_{kind} dd_ctx 0',
                         f'execute if score #left{r} dd_ctx matches {copies}.. run scoreboard players add #cover_{kind} dd_ctx 1',
                         f'execute if score #cover_{kind} dd_ctx matches {minimum}.. run scoreboard players add #cover_patterns dd_ctx {weight}']
    put('cover_patterns', patterns)
    put('cover_context', [
        'scoreboard players operation #cover_threshold dd_ctx = #bot_high dd_ctx',
        'function doudizhu:bot/cover_risk',
        'scoreboard players operation #cover_before dd_ctx = #cover_risk dd_ctx',
        'execute unless score #cover_before dd_ctx matches 1.. run return 0',
        'scoreboard players set #bot_cover dd_ctx 1',
        'scoreboard players set #bot_friend dd_ctx 0',
        '# Baseline shape of keeping the entire hand. Actual selections are untouched.',
        *[f'scoreboard players set #r{r} dd_ctx 0' for r in range(3, 18)],
        'scoreboard players set #bot_cost dd_ctx 0',
        'function doudizhu:bot/shape',
        'scoreboard players operation #cover_shape dd_ctx = #shape_groups dd_ctx',
        'function doudizhu:bot/cover_patterns',
        'scoreboard players operation #cover_patterns_before dd_ctx = #cover_patterns dd_ctx',
    ])
    cover = [
        'scoreboard players set #bot_cover_ok dd_ctx 0',
        'execute if score #n dd_ctx = #bot_total dd_ctx run scoreboard players set #bot_cover_ok dd_ctx 1',
        'execute if score #bot_cover_ok dd_ctx matches 1 run return 0',
        'execute if score #bot_enemy_min dd_ctx matches ..2 if score #type dd_ctx matches 13..14 run scoreboard players set #bot_cover_ok dd_ctx 1',
        'execute unless score #type dd_ctx = #bot_type dd_ctx run return 0',
        'scoreboard players operation #cover_threshold dd_ctx = #high dd_ctx',
        'function doudizhu:bot/cover_risk',
        '# Benefit is the reduction in public reply possibilities. Remaining',
        '# replies are already priced by plan_pressure, not subtracted again here.',
        'scoreboard players operation #cover_score dd_ctx = #cover_before dd_ctx',
        'scoreboard players operation #cover_score dd_ctx -= #cover_risk dd_ctx',
        '# Imminent matching-size finish needs reliable blocking, not just pressure.',
        'execute if score #bot_enemy_min dd_ctx = #bot_len dd_ctx run scoreboard players operation #cover_score dd_ctx -= #cover_risk dd_ctx',
        'scoreboard players set #cover_weight dd_ctx 2',
        'execute if score #type dd_ctx matches 2 run scoreboard players set #cover_weight dd_ctx 8',
        'scoreboard players operation #cover_score dd_ctx *= #cover_weight dd_ctx',
        'execute if score #cover_risk dd_ctx matches 0 run scoreboard players add #cover_score dd_ctx 20',
        'scoreboard players set #cover_limit dd_ctx 36',
        'scoreboard players operation #cover_score dd_ctx < #cover_limit dd_ctx',
        '# Compare residual structure to passing; charge actual pair/triple/bomb splits.',
        'scoreboard players operation #cover_score dd_ctx += #cover_shape dd_ctx',
        'scoreboard players operation #cover_score dd_ctx -= #shape_groups dd_ctx',
        'function doudizhu:bot/cover_patterns',
        'scoreboard players operation #cover_score dd_ctx += #cover_patterns dd_ctx',
        'scoreboard players operation #cover_score dd_ctx -= #cover_patterns_before dd_ctx',
        'scoreboard players remove #cover_score dd_ctx 15',
        'execute if score #high dd_ctx matches 14.. run scoreboard players remove #cover_score dd_ctx 12',
        'execute if score #high dd_ctx matches 15.. run scoreboard players remove #cover_score dd_ctx 10',
        'execute if score #high dd_ctx matches 16.. run scoreboard players remove #cover_score dd_ctx 30',
    ]
    for r in range(3, 16):
        for count, cost in [(2, 18), (3, 28), (4, 48)]:
            cover += [f'execute if score #r{r} dd_ctx matches 1.. if score #r{r} dd_ctx < #have{r} dd_ctx if score #have{r} dd_ctx matches {count} run scoreboard players remove #cover_score dd_ctx {cost}']
    cover += [
        'execute if score #have16 dd_ctx matches 1 if score #have17 dd_ctx matches 1 unless score #r16 dd_ctx = #r17 dd_ctx run scoreboard players remove #cover_score dd_ctx 180',
        '# Landlord passing a lower/equal single reduces urgency, but proves no absence.',
        'execute if score #type dd_ctx matches 1 if score #bot_lord_pass dd_ctx matches 1.. unless score #bot_lord_pass dd_ctx > #bot_high dd_ctx run scoreboard players remove #cover_score dd_ctx 40',
        'execute if score #bot_enemy_min dd_ctx matches ..5 run scoreboard players add #cover_score dd_ctx 20',
        'execute if score #bot_enemy_min dd_ctx matches ..2 run scoreboard players add #cover_score dd_ctx 70',
        'execute if score #bot_mate_count dd_ctx matches ..2 unless score #bot_enemy_min dd_ctx = #bot_len dd_ctx run scoreboard players remove #cover_score dd_ctx 40',
        'execute if score #cover_score dd_ctx matches 1.. run scoreboard players set #bot_cover_ok dd_ctx 1',
        'scoreboard players operation #bot_cost dd_ctx -= #cover_score dd_ctx',
    ]
    put('cover_evaluate', cover)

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
    from build_doudizhu_planner import build as build_planner
    build_planner()
    from build_doudizhu_policy import build as build_policy
    build_policy()
    from build_doudizhu_routes import build as build_routes
    build_routes()


if __name__ == '__main__':
    build()
