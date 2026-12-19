"""One policy layer for strategic costs; legal probes bypass every policy.

No per-card shedding reward, special AA/KK bonus or pre-search bomb/pass gate.
The continuation planner evaluates actual replies against retaining the hand.
"""
from pathlib import Path

ROOT=Path(__file__).resolve().parents[1]
BOT=ROOT/'data/doudizhu/function/bot'


def put(name, lines):
    (BOT/(name+'.mcfunction')).write_text('\n'.join(lines)+'\n',encoding='utf-8')


def build():
    evaluate=['# Only resource/structural costs. Progress is valued by continuation plans.',
              'scoreboard players operation #bot_cost dd_ctx = #high dd_ctx',
              'scoreboard players set #bot_damage dd_ctx 0']
    for r in range(3,18):
        for count,cost in [(2,18),(3,28),(4,48)]:
            evaluate += [f'execute if score #r{r} dd_ctx matches 1.. if score #r{r} dd_ctx < #have{r} dd_ctx if score #have{r} dd_ctx matches {count} run scoreboard players add #bot_damage dd_ctx {cost}']
    evaluate += [
        'execute if score #have16 dd_ctx matches 1 if score #have17 dd_ctx matches 1 unless score #r16 dd_ctx = #r17 dd_ctx run scoreboard players add #bot_damage dd_ctx 180',
        'scoreboard players operation #bot_cost dd_ctx += #bot_damage dd_ctx',
        'execute if score #type dd_ctx matches 11..13 run scoreboard players add #bot_cost dd_ctx 64',
        'execute if score #type dd_ctx matches 14 run scoreboard players add #bot_cost dd_ctx 96',
        'execute if score #type dd_ctx matches 13..14 if score #bot_enemy_min dd_ctx matches 6.. run scoreboard players add #bot_cost dd_ctx 48',
        'function doudizhu:bot/resource_cost',
        'execute if score #bot_type dd_ctx matches 1.. if score #bot_enemy_min dd_ctx matches 1 if score #type dd_ctx matches 1 run function doudizhu:bot/emergency',
        'execute if score #bot_type dd_ctx matches 1.. if score #bot_enemy_min dd_ctx matches 2 if score #type dd_ctx matches 2 run function doudizhu:bot/emergency',
        'execute if score #bot_type dd_ctx matches 0 run function doudizhu:bot/lead_strategy',
        'execute if score #bot_cover dd_ctx matches 1 run function doudizhu:bot/shape',
        'execute unless score #bot_cover dd_ctx matches 1 if score #bot_type dd_ctx matches 1..2 if score #type dd_ctx = #bot_type dd_ctx run function doudizhu:bot/shape_reply',
        'execute unless score #bot_cover dd_ctx matches 1 unless score #bot_type dd_ctx matches 1..2 run function doudizhu:bot/shape_fast',
        'execute unless score #bot_cover dd_ctx matches 1 if score #bot_type dd_ctx matches 1..2 unless score #type dd_ctx = #bot_type dd_ctx run function doudizhu:bot/shape_fast',
        'function doudizhu:bot/tactics',
        'function doudizhu:bot/control_candidate',
        'execute if score #bot_team_last dd_ctx matches 1 unless score #n dd_ctx = #bot_total dd_ctx run scoreboard players add #bot_cost dd_ctx 24',
        'execute if score #bot_friend dd_ctx matches 1 unless score #n dd_ctx = #bot_total dd_ctx run scoreboard players add #bot_cost dd_ctx 96',
        'execute if score #n dd_ctx = #bot_total dd_ctx run scoreboard players set #bot_cost dd_ctx -100000',
        'execute if score #n dd_ctx = #bot_total dd_ctx run function doudizhu:bot/finish_value']
    put('evaluate',evaluate)
    put('shape_reply',[
        '# Few single/pair replies: compare real residual decompositions before',
        '# shortlisting, so cheap low ranks cannot crowd out a useful run-edge split.',
        'scoreboard players set #decomp_best dd_ctx 2147483647',
        'scoreboard players set #runout_turns dd_ctx 20',
        *['function doudizhu:bot/decomp_variant'+str(i) for i in (1,2,3)],
        'scoreboard players operation #shape_groups dd_ctx = #decomp_best dd_ctx',
        'scoreboard players operation #bot_cost dd_ctx += #shape_groups dd_ctx'])
    put('consider',[
        'execute if score #type dd_ctx matches 0 run return 0',
        'scoreboard players set #bot_legal dd_ctx 0',
        'execute if score #bot_type dd_ctx matches 0 run scoreboard players set #bot_legal dd_ctx 1',
        'execute if score #type dd_ctx = #bot_type dd_ctx if score #n dd_ctx = #bot_len dd_ctx if score #high dd_ctx > #bot_high dd_ctx run scoreboard players set #bot_legal dd_ctx 1',
        'execute if score #type dd_ctx matches 13 if score #bot_type dd_ctx matches 1..12 run scoreboard players set #bot_legal dd_ctx 1',
        'execute if score #type dd_ctx matches 14 if score #bot_type dd_ctx matches 1..13 run scoreboard players set #bot_legal dd_ctx 1',
        'execute unless score #bot_legal dd_ctx matches 1 run return 0',
        '# Pure legality and hint enumeration must not inherit strategic passes.',
        'execute if score #bot_probe dd_ctx matches 1 run return run function doudizhu:bot/legal_reply',
        'execute if score #bot_probe dd_ctx matches 2 run return run function doudizhu:hint/consider',
        'function doudizhu:bot/evaluate',
        'execute if score #bot_cover dd_ctx matches 1 run function doudizhu:bot/cover_evaluate',
        '# All legal enemy replies reach the planner, including bombs and costly splits.',
        'function doudizhu:bot/plan_collect',
        'execute unless score #bot_cost dd_ctx < #bot_best_cost dd_ctx run return 0',
        'scoreboard players operation #bot_best_cost dd_ctx = #bot_cost dd_ctx',
        'scoreboard players set #bot_found dd_ctx 1',
        'tag @e[tag=dd.hand] remove dd.bot_best',
        'tag @e[tag=dd.hand,scores={dd_selected=1}] add dd.bot_best'])
    put('legal_reply',[
        'scoreboard players set #bot_found dd_ctx 1',
        'scoreboard players set #bot_best_cost dd_ctx 0',
        'tag @e[tag=dd.hand] remove dd.bot_best',
        'tag @e[tag=dd.hand,scores={dd_selected=1}] add dd.bot_best'])
    put('emergency',['# Only invoked for matching report-single/report-pair threats.',
                     'scoreboard players operation #bot_gain dd_ctx = #high dd_ctx',
                     'scoreboard players set #bot_weight dd_ctx 10',
                     'scoreboard players operation #bot_gain dd_ctx *= #bot_weight dd_ctx',
                     'scoreboard players operation #bot_cost dd_ctx -= #bot_gain dd_ctx'])
    put('lead_strategy',[
        '# Only immediate threat handling. No rank cutoff or per-type shedding order.',
        'execute if score #bot_enemy_min dd_ctx matches 1 if score #type dd_ctx matches 1 unless score #bot_feed_single dd_ctx matches 1 run scoreboard players add #bot_cost dd_ctx 100',
        'execute if score #bot_enemy_min dd_ctx matches 1 if score #type dd_ctx matches 1 unless score #bot_feed_single dd_ctx matches 1 run function doudizhu:bot/emergency'])
    put('tactics',[
        '# Cooperation/evidence only; no fixed-point top-card or AA/KK bonuses.',
        'execute unless score #bot_seat dd_ctx = #bot_lord dd_ctx if score #bot_type dd_ctx matches 0 if score #bot_lord_shape dd_ctx matches 2 if score #bot_lord_chain dd_ctx matches 2.. if score #bot_lord_pass dd_ctx matches 1.. if score #type dd_ctx matches 1 run scoreboard players remove #bot_cost dd_ctx 48',
        'execute unless score #bot_seat dd_ctx = #bot_lord dd_ctx if score #bot_type dd_ctx matches 0 if score #bot_lord_shape dd_ctx matches 2 if score #bot_lord_chain dd_ctx matches 2.. if score #bot_lord_pass dd_ctx matches 1.. if score #type dd_ctx matches 2 run scoreboard players add #bot_cost dd_ctx 16',
        'execute unless score #bot_seat dd_ctx = #bot_lord dd_ctx if score #type dd_ctx matches 1 if score #bot_lord_pass dd_ctx matches 11.. unless score #high dd_ctx < #bot_lord_pass dd_ctx run scoreboard players remove #bot_cost dd_ctx 8',
        'execute if score #bot_type dd_ctx matches 0 if score #bot_next dd_ctx = #bot_mate dd_ctx if score #bot_mate_count dd_ctx matches 1 if score #type dd_ctx matches 1 run scoreboard players remove #bot_cost dd_ctx 140',
        'execute if score #bot_type dd_ctx matches 0 if score #bot_next dd_ctx = #bot_mate dd_ctx if score #bot_mate_count dd_ctx matches 2 if score #bot_mate_shape dd_ctx matches 2 if score #type dd_ctx matches 2 run scoreboard players remove #bot_cost dd_ctx 95',
        'execute if score #bot_type dd_ctx matches 0 if score #bot_next dd_ctx = #bot_mate dd_ctx if score #type dd_ctx matches 6..10 if score #type dd_ctx = #bot_mate_shape dd_ctx run scoreboard players remove #bot_cost dd_ctx 16'])
    context=['# A card becomes a scarce control resource as higher unseen cards disappear.',
             'scoreboard players set #hold_higher dd_ctx 0',
             'scoreboard players set #hold_zero dd_ctx 0']
    for r in range(17,2,-1):
        context += [f'scoreboard players set #hold{r} dd_ctx 12',
                    f'scoreboard players operation #hold{r} dd_ctx -= #hold_higher dd_ctx',
                    f'scoreboard players operation #hold{r} dd_ctx > #hold_zero dd_ctx',
                    f'scoreboard players operation #hold_higher dd_ctx += #unseen{r} dd_ctx']
    put('resource_context',context)
    put('resource_cost',[
        f'execute if score #r{r} dd_ctx matches 1.. if score #hold{r} dd_ctx matches 1.. run function doudizhu:bot/resource_rank {{rank:{r}}}' for r in range(3,18)])
    put('resource_rank',[
        '$scoreboard players operation #hold_spent dd_ctx = #r$(rank) dd_ctx',
        '$scoreboard players operation #hold_spent dd_ctx *= #hold$(rank) dd_ctx',
        'scoreboard players operation #bot_cost dd_ctx += #hold_spent dd_ctx'])
    p=BOT/'tactics_context.mcfunction';s=p.read_text(encoding='utf-8')
    if 'bot/resource_context' not in s:s+='function doudizhu:bot/resource_context\n'
    p.write_text(s,encoding='utf-8')
    put('plan_pass',[
        '# Compare passing against the same whole-hand decomposition as actual replies.',
        *[f'scoreboard players set #r{r} dd_ctx 0' for r in range(3,18)],
        'scoreboard players set #decomp_best dd_ctx 2147483647',
        'scoreboard players set #runout_turns dd_ctx 20',
        *['function doudizhu:bot/decomp_variant'+str(i) for i in (1,2,3)],
        'scoreboard players operation #plan_pass dd_ctx = #decomp_best dd_ctx',
        'execute unless score #bot_team_last dd_ctx matches 1 if score #bot_type dd_ctx matches 1 run function doudizhu:bot/pass_flexibility',
        '# Losing initiative gets costlier as the holder approaches a finish or',
        '# repeatedly sheds the same format without either opponent intervening.',
        'execute unless score #bot_team_last dd_ctx matches 1 run function doudizhu:bot/pass_tempo',
        'execute unless score #bot_team_last dd_ctx matches 1 run scoreboard players add #plan_pass dd_ctx 12',
        'execute unless score #bot_team_last dd_ctx matches 1 if score #decomp_turns dd_ctx matches ..2 run scoreboard players add #plan_pass dd_ctx 128',
        'execute unless score #bot_team_last dd_ctx matches 1 if score #bot_enemy_min dd_ctx matches ..2 run scoreboard players add #plan_pass dd_ctx 192',
        'execute if score #bot_cover dd_ctx matches 1 if score #bot_enemy_min dd_ctx = #bot_len dd_ctx run scoreboard players add #plan_pass dd_ctx 192',
        'execute unless score #plan_pass dd_ctx < #plan_best dd_ctx run return 0',
        'scoreboard players operation #plan_best dd_ctx = #plan_pass dd_ctx',
        'scoreboard players set #bot_found dd_ctx 0',
        'tag @e[tag=dd.hand] remove dd.plan_pick'])
    put('pass_flexibility',[
        'scoreboard players set #natural_singles dd_ctx 0',
        'scoreboard players set #natural_pairs dd_ctx 0',
        *[f'execute if score #have{r} dd_ctx matches 1 run scoreboard players add #natural_singles dd_ctx 1' for r in range(3,18)],
        *[f'execute if score #have{r} dd_ctx matches 2 run scoreboard players add #natural_pairs dd_ctx 1' for r in range(3,16)],
        'execute if score #natural_singles dd_ctx matches 0 if score #natural_pairs dd_ctx matches 3.. run scoreboard players add #plan_pass dd_ctx 56'])
    put('pass_tempo',[
        'scoreboard players operation #tempo_turns dd_ctx = #bot_last_count dd_ctx',
        'scoreboard players operation #tempo_turns dd_ctx += #bot_len dd_ctx',
        'scoreboard players remove #tempo_turns dd_ctx 1',
        'scoreboard players operation #tempo_turns dd_ctx /= #bot_len dd_ctx',
        'scoreboard players set #tempo_urgency dd_ctx 5',
        'scoreboard players operation #tempo_urgency dd_ctx -= #tempo_turns dd_ctx',
        'scoreboard players set #tempo_zero dd_ctx 0',
        'scoreboard players operation #tempo_urgency dd_ctx > #tempo_zero dd_ctx',
        'scoreboard players operation #tempo_chain dd_ctx = #bot_last_chain dd_ctx',
        'scoreboard players remove #tempo_chain dd_ctx 1',
        'scoreboard players operation #tempo_chain dd_ctx > #tempo_zero dd_ctx',
        'scoreboard players set #tempo_cap dd_ctx 3',
        'scoreboard players operation #tempo_chain dd_ctx < #tempo_cap dd_ctx',
        'scoreboard players operation #tempo_urgency dd_ctx += #tempo_chain dd_ctx',
        'scoreboard players set #tempo_weight dd_ctx 16',
        'scoreboard players operation #tempo_urgency dd_ctx *= #tempo_weight dd_ctx',
        'scoreboard players operation #plan_pass dd_ctx += #tempo_urgency dd_ctx'])
    p=BOT/'strategy_context.mcfunction';s=p.read_text(encoding='utf-8')
    if '#bot_team_last' not in s:s=s.replace('function doudizhu:bot/tactics_context','scoreboard players operation #bot_team_last dd_ctx = #bot_friend dd_ctx\nfunction doudizhu:bot/tactics_context')
    s=s.replace(' if score #bot_mate_count dd_ctx matches 3.. run function doudizhu:bot/cover_context',' run function doudizhu:bot/cover_context')
    p.write_text(s,encoding='utf-8')
    p=BOT/'search.mcfunction';s=p.read_text(encoding='utf-8')
    s='\n'.join(line for line in s.splitlines() if not line.startswith('execute if score #bot_friend dd_ctx matches 1 run '))+'\n'
    p.write_text(s,encoding='utf-8')
    # Retire obsolete independent score layers; their former effects are now
    # represented once, by resource cost, decomposition and pressure.
    for name in ('control_pair','follow_thrift','lead_order','finish_plan'):
        p=BOT/(name+'.mcfunction')
        if p.exists():p.unlink()


if __name__=='__main__':build()
