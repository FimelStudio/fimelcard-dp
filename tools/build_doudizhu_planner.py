"""Bounded diverse-candidate continuation planner using only public information.

Each candidate is compared across three legal greedy decompositions of the
entire remaining hand, plus possible replies and initiative. No hidden ranks,
no recursive rule search, no mutation of the authoritative hand or turn state.
"""
from pathlib import Path
import re

ROOT = Path(__file__).resolve().parents[1]
BOT = ROOT/'data/doudizhu/function/bot'


def put(name, lines):
    (BOT/(name+'.mcfunction')).write_text('\n'.join(lines)+'\n',encoding='utf-8')


def build():
    fast=['# Cheap shortlist estimate; full multi-order decomposition runs only on finalists.',
          'scoreboard players set #shape_groups dd_ctx 0',
          'scoreboard players set #fast_run dd_ctx 0', 'scoreboard players set #fast_pairs dd_ctx 0']
    for r in range(3,18):
        fast += [f'scoreboard players operation #left{r} dd_ctx = #have{r} dd_ctx',
                 f'scoreboard players operation #left{r} dd_ctx -= #r{r} dd_ctx',
                 f'execute if score #left{r} dd_ctx matches 1.. run scoreboard players add #shape_groups dd_ctx 1',
                 f'execute if score #left{r} dd_ctx matches 2 run scoreboard players add #fast_pairs dd_ctx 1']
        if r<=14:
            fast += [f'execute unless score #left{r} dd_ctx matches 1 run scoreboard players set #fast_run dd_ctx 0',
                     f'execute if score #left{r} dd_ctx matches 1 run scoreboard players add #fast_run dd_ctx 1',
                     'execute if score #fast_run dd_ctx matches 5 run scoreboard players remove #shape_groups dd_ctx 4',
                     'execute if score #fast_run dd_ctx matches 6.. run scoreboard players remove #shape_groups dd_ctx 1']
    fast += ['execute if score #fast_pairs dd_ctx matches 3.. run function doudizhu:bot/shape_fast_pairs', 'scoreboard players set #shape_weight dd_ctx 14',
             'scoreboard players operation #shape_groups dd_ctx *= #shape_weight dd_ctx',
             'scoreboard players operation #bot_cost dd_ctx += #shape_groups dd_ctx']
    put('shape_fast',fast)
    pairs=['scoreboard players set #fast_run dd_ctx 0']
    for r in range(3,15):
        pairs += [f'execute unless score #left{r} dd_ctx matches 2 run scoreboard players set #fast_run dd_ctx 0',
                  f'execute if score #left{r} dd_ctx matches 2 run scoreboard players add #fast_run dd_ctx 1',
                  'execute if score #fast_run dd_ctx matches 3 run scoreboard players remove #shape_groups dd_ctx 2',
                  'execute if score #fast_run dd_ctx matches 4.. run scoreboard players remove #shape_groups dd_ctx 1']
    put('shape_fast_pairs',pairs)

    init=[]
    for i in range(1,5):
        init += [f'scoreboard players set #plan_cost{i} dd_ctx 2147483647',
                 f'tag @e[tag=dd.hand] remove dd.plan{i}',
                 f'scoreboard players set #plan_type{i} dd_ctx 0']
    init += ['tag @e[tag=dd.hand] remove dd.plan_pick']
    put('plan_init',init)
    collect=['# Keep distinct selections plus the best alternative card type.',
             'execute unless score #bot_cost dd_ctx < #plan_cost1 dd_ctx unless score #type dd_ctx = #plan_type1 dd_ctx if score #bot_cost dd_ctx < #plan_cost4 dd_ctx run function doudizhu:bot/plan_insert4']
    for i in range(1,4):
        collect += [f'execute if score #plan_cost{i} dd_ctx matches ..2147483646 unless entity @e[tag=dd.hand,tag=!dd.plan{i},scores={{dd_selected=1}}] unless entity @e[tag=dd.hand,tag=dd.plan{i},scores={{dd_selected=0}}] run return 0']
    for i in range(1,4):
        collect += [f'execute if score #bot_cost dd_ctx < #plan_cost{i} dd_ctx run return run function doudizhu:bot/plan_insert{i}']
    put('plan_collect',collect)
    for i in range(1,4):
        lines=[]
        if i==1:lines += ['execute if score #plan_cost1 dd_ctx matches ..2147483646 unless score #type dd_ctx = #plan_type1 dd_ctx run function doudizhu:bot/plan_demote1']
        for j in range(3,i,-1):
            lines += [f'tag @e[tag=dd.hand] remove dd.plan{j}',
                      f'tag @e[tag=dd.hand,tag=dd.plan{j-1}] add dd.plan{j}',
                      f'scoreboard players operation #plan_cost{j} dd_ctx = #plan_cost{j-1} dd_ctx',
                      f'scoreboard players operation #plan_shape{j} dd_ctx = #plan_shape{j-1} dd_ctx',
                      f'scoreboard players operation #plan_type{j} dd_ctx = #plan_type{j-1} dd_ctx']
        lines += [f'tag @e[tag=dd.hand] remove dd.plan{i}',
                  f'tag @e[tag=dd.hand,scores={{dd_selected=1}}] add dd.plan{i}',
                  f'scoreboard players operation #plan_cost{i} dd_ctx = #bot_cost dd_ctx',
                  f'scoreboard players operation #plan_shape{i} dd_ctx = #shape_groups dd_ctx',
                  f'scoreboard players operation #plan_type{i} dd_ctx = #type dd_ctx']
        put('plan_insert'+str(i),lines)
    put('plan_insert4',[
        'tag @e[tag=dd.hand] remove dd.plan4',
        'tag @e[tag=dd.hand,scores={dd_selected=1}] add dd.plan4',
        'scoreboard players operation #plan_cost4 dd_ctx = #bot_cost dd_ctx',
        'scoreboard players operation #plan_shape4 dd_ctx = #shape_groups dd_ctx',
        'scoreboard players operation #plan_type4 dd_ctx = #type dd_ctx'])
    put('plan_demote1',[
        'tag @e[tag=dd.hand] remove dd.plan4',
        'tag @e[tag=dd.hand,tag=dd.plan1] add dd.plan4',
        'scoreboard players operation #plan_cost4 dd_ctx = #plan_cost1 dd_ctx',
        'scoreboard players operation #plan_shape4 dd_ctx = #plan_shape1 dd_ctx',
        'scoreboard players operation #plan_type4 dd_ctx = #plan_type1 dd_ctx'])
    distinct=[]
    for i in range(1,4):
        distinct += [f'execute unless entity @e[tag=dd.hand,tag=dd.plan4,tag=!dd.plan{i}] unless entity @e[tag=dd.hand,tag=dd.plan{i},tag=!dd.plan4] run return 0']
    put('plan_distinct4',distinct+['function doudizhu:bot/plan_candidate {slot:4}'])
    choose=['scoreboard players set #plan_best dd_ctx 2147483647',
            'tag @e[tag=dd.hand] remove dd.plan_pick']
    for i in range(1,4):
        choose += [f'execute if score #plan_cost{i} dd_ctx matches ..2147483646 run function doudizhu:bot/plan_candidate {{slot:{i}}}']
    choose += ['execute if score #plan_cost4 dd_ctx matches ..2147483646 run function doudizhu:bot/plan_distinct4', 'execute if score #bot_type dd_ctx matches 1.. run function doudizhu:bot/plan_pass', 'tag @e[tag=dd.hand] remove dd.bot_best',
               'tag @e[tag=dd.hand,tag=dd.plan_pick] add dd.bot_best',
               'scoreboard players operation #bot_best_cost dd_ctx = #plan_best dd_ctx']
    for tag in ['dd.plan_pick']+['dd.plan'+str(i) for i in range(1,5)]:
        choose += ['tag @e[tag=dd.hand] remove '+tag]
    put('plan_choose',choose)
    cand=['scoreboard players set @e[tag=dd.hand] dd_selected 0',
          '$scoreboard players set @e[tag=dd.hand,tag=dd.plan$(slot)] dd_selected 1',
          'function doudizhu:rules/classify',
          '$scoreboard players operation #plan_score dd_ctx = #plan_cost$(slot) dd_ctx',
          '$scoreboard players operation #plan_score dd_ctx -= #plan_shape$(slot) dd_ctx',
          'function doudizhu:bot/plan_pressure',
          'scoreboard players set #decomp_best dd_ctx 2147483647',
          'scoreboard players set #runout_turns dd_ctx 20',
          'scoreboard players set #decomp_turns dd_ctx 20']
    for variant in (1,2,3):
        cand += [f'function doudizhu:bot/decomp_variant{variant}']
    cand += ['scoreboard players operation #plan_score dd_ctx += #decomp_best dd_ctx',
             # Price control expenditure against the winning remainder decomposition.
             'scoreboard players set #continuation_spent dd_ctx 0',
             *[line for r in range(3,18) for line in [f'scoreboard players operation #continuation_gain dd_ctx = #r{r} dd_ctx',f'scoreboard players operation #continuation_gain dd_ctx *= #hold{r} dd_ctx','scoreboard players operation #continuation_spent dd_ctx += #continuation_gain dd_ctx']],
             'execute if score #bot_type dd_ctx matches 1.. if score #continuation_spent dd_ctx matches 8.. if score #decomp_turns dd_ctx matches 3.. run scoreboard players operation #plan_score dd_ctx += #decomp_low dd_ctx',
             'execute if score #bot_type dd_ctx matches 1.. if score #continuation_spent dd_ctx matches 8.. if score #decomp_turns dd_ctx matches 3.. if score #plan_replies dd_ctx matches 1.. run scoreboard players add #plan_score dd_ctx 12',

             'scoreboard players set #plan_weight dd_ctx 1',
             'scoreboard players operation #plan_replies dd_ctx *= #plan_weight dd_ctx',
             'execute if score #decomp_turns dd_ctx matches 1.. run scoreboard players operation #plan_score dd_ctx += #plan_replies dd_ctx',
             '# A one-card opponent cannot interrupt any multi-card group. Attach',
             '# contestable singles to triples, leaving at most one for the final play.',
             'execute if score #plan_replies dd_ctx matches 0 if score #bot_enemy_max dd_ctx matches 1 if score #runout_turns dd_ctx matches ..19 run scoreboard players set #plan_score dd_ctx -50000',
             'execute if score #plan_replies dd_ctx matches 0 if score #bot_enemy_max dd_ctx matches 1 if score #runout_turns dd_ctx matches ..19 run scoreboard players operation #plan_score dd_ctx += #runout_turns dd_ctx',
             'execute if score #plan_replies dd_ctx matches 0 if score #decomp_turns dd_ctx matches 1 run scoreboard players set #plan_score dd_ctx -50000',
             'execute if score #plan_replies dd_ctx matches 1.. if score #bot_enemy_min dd_ctx matches 1 if score #type dd_ctx matches 1 unless score #bot_feed_single dd_ctx matches 1 run scoreboard players add #plan_score dd_ctx 192',
             'execute if score #plan_replies dd_ctx matches 1.. if score #bot_enemy_min dd_ctx matches 2 if score #type dd_ctx matches 2 run scoreboard players add #plan_score dd_ctx 192',
             'execute if score #bot_team_last dd_ctx matches 1 if score #bot_mate_count dd_ctx matches 3.. if score #plan_replies dd_ctx matches 0 if score #decomp_turns dd_ctx matches 1..3 if score #decomp_low dd_ctx matches ..8 unless score #plan_score dd_ctx matches ..-40000 run scoreboard players remove #plan_score dd_ctx 140',
             'function doudizhu:bot/route_score',
             'execute unless score #plan_score dd_ctx < #plan_best dd_ctx run return 0',
             'scoreboard players operation #plan_best dd_ctx = #plan_score dd_ctx',
             'tag @e[tag=dd.hand] remove dd.plan_pick',
             'tag @e[tag=dd.hand,scores={dd_selected=1}] add dd.plan_pick']
    put('plan_candidate',cand)
    reset=['scoreboard players set #p_groups dd_ctx 0',
           'scoreboard players set #p_triples dd_ctx 0',
           'scoreboard players set #p_wings dd_ctx 0',
           'scoreboard players set #p_exposed dd_ctx 0',
           'scoreboard players set #p_low dd_ctx 0']
    for r in range(3,18):
        reset += [f'scoreboard players operation #p{r} dd_ctx = #have{r} dd_ctx',
                  f'scoreboard players operation #p{r} dd_ctx -= #r{r} dd_ctx']
        if r<16:
            reset += [f'execute if score #p{r} dd_ctx matches 4 run scoreboard players add #p_groups dd_ctx 1',
                      f'execute if score #p{r} dd_ctx matches 4 run scoreboard players set #p{r} dd_ctx 0']
    reset += ['execute if score #p16 dd_ctx matches 1 if score #p17 dd_ctx matches 1 run function doudizhu:bot/decomp_rocket']
    put('decomp_reset',reset)
    put('decomp_rocket',['scoreboard players add #p_groups dd_ctx 1',
                         'scoreboard players set #p16 dd_ctx 0','scoreboard players set #p17 dd_ctx 0'])
    for name,copies,minimum in [('single',1,5),('pair',2,3),('plane',3,2)]:
        lines=['scoreboard players set #p_run dd_ctx 0']
        for r in range(3,15):
            lines += [f'execute unless score #p{r} dd_ctx matches {copies}.. run scoreboard players set #p_run dd_ctx 0',
                      f'execute if score #p{r} dd_ctx matches {copies}.. run scoreboard players add #p_run dd_ctx 1']
            if r >= minimum+2:
                lines += [f'execute if score #p_run dd_ctx matches {minimum} run scoreboard players add #p_groups dd_ctx 1']
                for k in range(r-minimum+1,r+1):
                    lines += [f'execute if score #p_run dd_ctx matches {minimum} run scoreboard players remove #p{k} dd_ctx {copies}']
                lines += [f'execute if score #p_run dd_ctx matches {minimum+1}.. run scoreboard players remove #p{r} dd_ctx {copies}']
        put('decomp_'+name,lines)
    triples=[]
    for r in range(3,16):
        triples += [f'execute if score #p{r} dd_ctx matches 3 run scoreboard players add #p_groups dd_ctx 1',
                    f'execute if score #p{r} dd_ctx matches 3 run scoreboard players add #p_triples dd_ctx 1',
                    f'execute if score #p{r} dd_ctx matches 3 run scoreboard players set #p{r} dd_ctx 0']
    put('decomp_triples',triples)
    tail=[]
    for r in range(3,18):
        tail += [f'execute if score #p{r} dd_ctx matches 1..2 run scoreboard players add #p_groups dd_ctx 1',
                 f'execute if score #p{r} dd_ctx matches 1..2 run scoreboard players add #p_wings dd_ctx 1',
                 f'scoreboard players set #p_rank dd_ctx {r}',
                 f'execute if score #p{r} dd_ctx matches 1 if score #p_rank dd_ctx < #unseen_single dd_ctx run scoreboard players add #p_exposed dd_ctx 1']
        if r<=11:
            tail += [f'execute if score #p{r} dd_ctx matches 1 run scoreboard players add #p_low dd_ctx 1']
    tail += ['scoreboard players operation #p_exposed dd_ctx -= #p_triples dd_ctx',
             'scoreboard players operation #p_low dd_ctx -= #p_triples dd_ctx',
             'scoreboard players set #p_zero dd_ctx 0',
             'scoreboard players operation #p_low dd_ctx > #p_zero dd_ctx',
             'scoreboard players operation #p_triples dd_ctx < #p_wings dd_ctx',
             'scoreboard players operation #p_groups dd_ctx -= #p_triples dd_ctx',
             '# Keep a safe decomposition even when a different variant scores lower.',
             'execute if score #bot_enemy_max dd_ctx matches 1 if score #p_exposed dd_ctx matches ..1 run scoreboard players operation #runout_turns dd_ctx < #p_groups dd_ctx',
             'scoreboard players operation #p_score dd_ctx = #p_groups dd_ctx',
             'scoreboard players set #p_weight dd_ctx 32',
             'scoreboard players operation #p_score dd_ctx *= #p_weight dd_ctx',
             'scoreboard players set #p_weight dd_ctx 8',
             'scoreboard players operation #p_low dd_ctx *= #p_weight dd_ctx',
             'scoreboard players operation #p_score dd_ctx += #p_low dd_ctx',
             'execute unless score #p_score dd_ctx < #decomp_best dd_ctx run return 0',
             'scoreboard players operation #decomp_best dd_ctx = #p_score dd_ctx',
             'scoreboard players operation #decomp_turns dd_ctx = #p_groups dd_ctx',
             'scoreboard players operation #decomp_low dd_ctx = #p_low dd_ctx']
    put('decomp_tail',tail)
    for i,order in enumerate([['plane','triples','single','pair'],['single','pair','plane','triples'],['pair','plane','single','triples']],1):
        put('decomp_variant'+str(i),['function doudizhu:bot/decomp_reset']+
            ['function doudizhu:bot/decomp_'+kind for kind in order]+['function doudizhu:bot/decomp_tail'])
    pressure=['# Public upper bounds of same-type replies, with wing feasibility and bombs.',
              'scoreboard players set #plan_replies dd_ctx 0',
              'scoreboard players set #plan_copies dd_ctx 1',
              'execute if score #type dd_ctx matches 2 run scoreboard players set #plan_copies dd_ctx 2',
              'execute if score #type dd_ctx matches 3..5 run scoreboard players set #plan_copies dd_ctx 3',
              'execute if score #type dd_ctx matches 11..13 run scoreboard players set #plan_copies dd_ctx 4',
              'scoreboard players set #plan_pair_wings dd_ctx 0']
    for r in range(3,16):
        pressure += [f'execute if score #unseen{r} dd_ctx matches 2.. run scoreboard players add #plan_pair_wings dd_ctx 1']
    for r in range(3,18):
        pressure += [f'scoreboard players set #plan_rank dd_ctx {r}',
                     f'execute unless score #type dd_ctx matches 6..10 unless score #type dd_ctx matches 14 if score #plan_rank dd_ctx > #high dd_ctx unless score #unseen{r} dd_ctx < #plan_copies dd_ctx unless score #type dd_ctx matches 5 run scoreboard players add #plan_replies dd_ctx 1',
                     f'execute if score #type dd_ctx matches 5 if score #plan_pair_wings dd_ctx matches 2.. if score #plan_rank dd_ctx > #high dd_ctx if score #unseen{r} dd_ctx matches 3.. run scoreboard players add #plan_replies dd_ctx 1']
    pressure += ['execute if score #type dd_ctx matches 6..10 run function doudizhu:bot/plan_sequence_replies',
                 'execute if score #bot_enemy_max dd_ctx < #n dd_ctx run scoreboard players set #plan_replies dd_ctx 0',
                 'execute if score #type dd_ctx matches ..12 if score #bot_enemy_max dd_ctx matches 4.. run scoreboard players operation #plan_replies dd_ctx += #unseen_bombs dd_ctx',
                 'execute if score #type dd_ctx matches ..13 if score #bot_enemy_max dd_ctx matches 2.. run scoreboard players operation #plan_replies dd_ctx += #unseen_rocket dd_ctx']
    put('plan_pressure',pressure)
    seq=['scoreboard players set #plan_copies dd_ctx 1','scoreboard players set #plan_unit dd_ctx 1',
         'execute if score #type dd_ctx matches 7 run scoreboard players set #plan_copies dd_ctx 2',
         'execute if score #type dd_ctx matches 7 run scoreboard players set #plan_unit dd_ctx 2',
         'execute if score #type dd_ctx matches 8..10 run scoreboard players set #plan_copies dd_ctx 3']
    for t,unit in [(8,3),(9,4),(10,5)]:
        seq += [f'execute if score #type dd_ctx matches {t} run scoreboard players set #plan_unit dd_ctx {unit}']
    seq += ['scoreboard players operation #plan_need dd_ctx = #n dd_ctx',
            'scoreboard players operation #plan_need dd_ctx /= #plan_unit dd_ctx',
            'scoreboard players set #plan_run dd_ctx 0']
    for r in range(3,15):
        seq += [f'scoreboard players set #plan_rank dd_ctx {r}',
                f'execute if score #unseen{r} dd_ctx < #plan_copies dd_ctx run scoreboard players set #plan_run dd_ctx 0',
                f'execute unless score #unseen{r} dd_ctx < #plan_copies dd_ctx run scoreboard players add #plan_run dd_ctx 1',
                'execute unless score #plan_run dd_ctx < #plan_need dd_ctx if score #plan_rank dd_ctx > #high dd_ctx run scoreboard players add #plan_replies dd_ctx 1']
    put('plan_sequence_replies',seq)
    def hook(name,old,new):
        p=BOT/(name+'.mcfunction');s=p.read_text(encoding='utf-8')
        if new not in s:
            assert old in s,name;p.write_text(s.replace(old,new,1),encoding='utf-8')
    alternatives=['$scoreboard players set #alt_unit dd_ctx $(unit)',
                  '$scoreboard players set #alt_body dd_ctx $(low)',
                  '$execute unless score #alt_body dd_ctx matches $(high) run return 0']
    for r in range(3,16):
        alternatives += [f'$execute if score #have{r} dd_ctx matches $(unit) unless score #alt_body dd_ctx matches {r} unless entity @e[tag=dd.hand,scores={{dd_rank={r},dd_selected=1}}] run function doudizhu:bot/plan_alt_wing {{body:$(low),rank:{r},unit:$(unit)}}']
    for r,other in [(16,17),(17,16)]:
        alternatives += [f'$execute if score #have{r} dd_ctx matches 1 if score #alt_unit dd_ctx matches 1 unless score #have{other} dd_ctx matches 1 run function doudizhu:bot/plan_alt_wing {{body:$(low),rank:{r},unit:1}}']
    put('plan_wing_alternatives',alternatives)
    ready_lines=[
        '$execute if score #have16 dd_ctx matches 1 if score #have17 dd_ctx matches 1 if entity @e[tag=dd.hand,scores={dd_rank=16,dd_selected=1}] if entity @e[tag=dd.hand,scores={dd_rank=17,dd_selected=1}] run function doudizhu:bot/check_rocket_wing {blocked:$(blocked)}',
        'execute if score #wing_need dd_ctx matches 1.. run return 0',
        '# Construction has known shape. Count actual selections; official rules recheck at commit.',
        '$scoreboard players set #type dd_ctx $(kind)',
        '$scoreboard players set #n dd_ctx $(size)',
        '$scoreboard players set #high dd_ctx $(high)']
    for r in range(3,18):
        ready_lines += [f'scoreboard players set #r{r} dd_ctx 0',
                        f'execute as @e[tag=dd.hand,scores={{dd_rank={r},dd_selected=1}}] run scoreboard players add #r{r} dd_ctx 1']
    ready_lines += ['function doudizhu:bot/consider',
        '$execute unless score #bot_probe dd_ctx matches 1..2 if score #type dd_ctx matches 4..5 run function doudizhu:bot/plan_wing_alternatives {low:$(low),high:$(high),unit:$(unit)}']
    put('candidate_ready',ready_lines)
    p=BOT/'search.mcfunction';s=p.read_text(encoding='utf-8')
    def metadata(m):
        args=dict(part.split(':') for part in m[1].split(','));v={k:int(x) for k,x in args.items()}
        span=v['high']-v['low']+1;c=v['copies'];w=v['wings'];u=v['unit']
        if c==1:kind=14 if v['low']==16 and v['high']==17 else 1 if span==1 else 6
        elif c==2:kind=2 if span==1 else 7
        elif c==3:kind=(3 if not w else 4 if u==1 else 5) if span==1 else (8 if not w else 9 if u==1 else 10)
        else:kind=13 if not w else 11 if u==1 else 12
        args['kind']=str(kind);args['size']=str(span*c+w*u)
        return 'function doudizhu:bot/candidate {'+','.join(k+':'+x for k,x in args.items())+'}'
    s=re.sub(r'function doudizhu:bot/candidate \{([^}]+)\}',metadata,s)
    p.write_text(s,encoding='utf-8')
    p=BOT/'candidate.mcfunction';s=p.read_text(encoding='utf-8')
    ready='function doudizhu:bot/candidate_ready {low:$(low),high:$(high),unit:$(unit),blocked:$(no_rocket),kind:$(kind),size:$(size)}'
    s=s.replace('blocked:$(no_rocket)}','blocked:$(no_rocket),kind:$(kind),size:$(size)}')
    if 'bot/candidate_ready' not in s:
        for count in range(1,5):
            marker=f'$execute if score #have3 dd_ctx matches {count} if score #wing_need'
            s=s.replace(marker,'$execute if score #wing_need dd_ctx matches 0 run return run '+ready+'\n'+marker,1)
        a=s.rindex('function doudizhu:rules/classify')
        s=s[:a]+'$return run '+ready+'\n'
        p.write_text(s,encoding='utf-8')
    p.write_text(s,encoding='utf-8')
    put('plan_alt_wing',[
        'scoreboard players set @e[tag=dd.hand] dd_selected 0',
        '$scoreboard players set @e[tag=dd.hand,scores={dd_rank=$(body)},limit=3] dd_selected 1',
        '$scoreboard players set @e[tag=dd.hand,scores={dd_rank=$(rank)},limit=$(unit)] dd_selected 1',
        'function doudizhu:rules/classify','function doudizhu:bot/consider'])
    p=BOT/'candidate.mcfunction';s=p.read_text(encoding='utf-8')
    if 'bot/plan_wing_alternatives' not in s and 'bot/candidate_ready' not in s:
        s += '$execute unless score #bot_probe dd_ctx matches 1..2 if score #type dd_ctx matches 4..5 run function doudizhu:bot/plan_wing_alternatives {low:$(low),high:$(high),unit:$(unit)}\n'
        p.write_text(s,encoding='utf-8')
    hook('search','function doudizhu:bot/counts','function doudizhu:bot/plan_init\nfunction doudizhu:bot/counts')
    p=BOT/'search.mcfunction';s=p.read_text(encoding='utf-8')
    s='\n'.join(line for line in s.splitlines() if 'run function doudizhu:bot/plan_choose' not in line)+'\n'
    marker='scoreboard players set @e[tag=dd.hand,tag=dd.bot_best] dd_selected 1'
    s=s.replace(marker,'execute unless score #bot_probe dd_ctx matches 1..2 if score #bot_found dd_ctx matches 1 run function doudizhu:bot/plan_choose\nscoreboard players set @e[tag=dd.hand] dd_selected 0\n'+marker)
    # Collapse repeated clears left by older generator runs.
    while 'scoreboard players set @e[tag=dd.hand] dd_selected 0\nscoreboard players set @e[tag=dd.hand] dd_selected 0' in s:
        s=s.replace('scoreboard players set @e[tag=dd.hand] dd_selected 0\nscoreboard players set @e[tag=dd.hand] dd_selected 0','scoreboard players set @e[tag=dd.hand] dd_selected 0')
    p.write_text(s,encoding='utf-8')
    hook('strategy_context','scoreboard players set #bot_enemy_min dd_ctx 99','scoreboard players set #bot_enemy_max dd_ctx 0\nscoreboard players set #bot_enemy_min dd_ctx 99')
    hook('opponent_count','scoreboard players set #bot_count dd_ctx 0','scoreboard players set #bot_count dd_ctx 0')
    p=BOT/'opponent_count.mcfunction';s=p.read_text(encoding='utf-8')
    if '#bot_enemy_max' not in s:p.write_text(s+'scoreboard players operation #bot_enemy_max dd_ctx > #bot_count dd_ctx\n',encoding='utf-8')


if __name__=='__main__':build()
