"""Small-hand public dominance audits; no recursive search or hidden cards."""
from build_doudizhu_policy import BOT, put


def build():
    # Independent pressure scratch space leaves the candidate classifier intact.
    for src,dst in [('plan_pressure','route_pressure'),('plan_sequence_replies','route_sequence')]:
        s=(BOT/(src+'.mcfunction')).read_text(encoding='utf-8')
        s=s.replace('bot/plan_sequence_replies','bot/route_sequence').replace('#plan_', '#q_')
        for a,b in [('#type ','#q_type '),('#n ','#q_n '),('#high ','#q_high ')]:s=s.replace(a,b)
        put(dst,s.splitlines())
    put('route_group',[
        '$scoreboard players set #q_type dd_ctx $(kind)',
        '$scoreboard players set #q_high dd_ctx $(high)',
        'function doudizhu:bot/route_pressure',
        'execute if score #q_replies dd_ctx matches 1.. if score #q_wing dd_ctx matches 0 run scoreboard players add #q_bad dd_ctx 1',
        'execute if score #q_replies dd_ctx matches 1.. if score #q_wing dd_ctx matches 1 run scoreboard players add #q_wing_bad dd_ctx 1',
        'execute if score #q_type dd_ctx matches 13..14 if score #q_replies dd_ctx matches 0 run scoreboard players set #q_safe_bomb dd_ctx 1'])
    def group(kind,n,high):
        return [f'scoreboard players set #q_n dd_ctx {n}',f'function doudizhu:bot/route_group {{kind:{kind},high:{high}}}']
    reset=['scoreboard players set #q_bad dd_ctx 0','scoreboard players set #q_wing_bad dd_ctx 0',
           'scoreboard players set #q_safe_bomb dd_ctx 0','scoreboard players set #q_wing dd_ctx 0']
    for line in (BOT/'decomp_reset.mcfunction').read_text(encoding='utf-8').splitlines():
        if 'run scoreboard players set #p' in line and line.endswith('dd_ctx 0'):
            rank=int(line.split('set #p')[1].split()[0]);prefix=line.split(' run ')[0]
            reset += [prefix+' run '+x for x in group(13,4,rank)]
        reset.append(line.replace('bot/decomp_rocket','bot/route_rocket'))
    put('route_reset',reset)
    put('route_rocket',group(14,2,17)+(BOT/'decomp_rocket.mcfunction').read_text(encoding='utf-8').splitlines())
    for name,copies,minimum,kind in [('single',1,5,6),('pair',2,3,7),('plane',3,2,8)]:
        lines=[]
        for line in (BOT/('decomp_'+name+'.mcfunction')).read_text(encoding='utf-8').splitlines():
            if line.startswith('execute unless score #p') and 'run scoreboard players set #p_run' in line:
                rank=int(line.split('#p')[1].split()[0]);prefix=f'execute if score #p_run dd_ctx matches {minimum}.. unless score #p{rank} dd_ctx matches {copies}..'
                for x in ['scoreboard players operation #q_n dd_ctx = #p_run dd_ctx',f'scoreboard players set #q_multiplier dd_ctx {copies}','scoreboard players operation #q_n dd_ctx *= #q_multiplier dd_ctx',f'function doudizhu:bot/route_group {{kind:{kind},high:{rank-1}}}']:
                    lines.append(prefix+' run '+x)
            lines.append(line)
        for x in ['scoreboard players operation #q_n dd_ctx = #p_run dd_ctx',f'scoreboard players set #q_multiplier dd_ctx {copies}','scoreboard players operation #q_n dd_ctx *= #q_multiplier dd_ctx',f'function doudizhu:bot/route_group {{kind:{kind},high:14}}']:
            lines.append(f'execute if score #p_run dd_ctx matches {minimum}.. run '+x)
        put('route_'+name,lines)
    lines=[]
    for line in (BOT/'decomp_triples.mcfunction').read_text(encoding='utf-8').splitlines():
        if 'run scoreboard players set #p' in line:
            rank=int(line.split('set #p')[1].split()[0]);prefix=line.split(' run ')[0]
            lines += [prefix+' run '+x for x in group(3,3,rank)]
        lines.append(line)
    put('route_triples',lines)
    tail=['scoreboard players set #q_wing dd_ctx 1']
    for r in range(3,18):
        tail += [f'execute if score #p{r} dd_ctx matches 1..2 run scoreboard players add #p_groups dd_ctx 1',f'execute if score #p{r} dd_ctx matches 1..2 run scoreboard players add #p_wings dd_ctx 1']
        for n in (1,2):tail += [f'execute if score #p{r} dd_ctx matches {n} run '+x for x in group(n,n,r)]
    tail += ['scoreboard players operation #q_wing_bad dd_ctx -= #p_triples dd_ctx',
             'scoreboard players set #q_zero dd_ctx 0','scoreboard players operation #q_wing_bad dd_ctx > #q_zero dd_ctx',
             'scoreboard players operation #q_bad dd_ctx += #q_wing_bad dd_ctx',
             'scoreboard players operation #p_triples dd_ctx < #p_wings dd_ctx',
             'scoreboard players operation #p_groups dd_ctx -= #p_triples dd_ctx',
             'execute if score #q_bad dd_ctx matches ..1 run scoreboard players operation #route_turns dd_ctx < #p_groups dd_ctx',
             'execute if score #q_safe_bomb dd_ctx matches 1 if score #p_groups dd_ctx matches ..2 run scoreboard players set #route_recapture dd_ctx 1']
    put('route_tail',tail)
    scan=['scoreboard players set #route_turns dd_ctx 20','scoreboard players set #route_recapture dd_ctx 0']
    for order in [('plane','triples','single','pair'),('single','pair','plane','triples'),('pair','plane','single','triples')]:
        scan += ['function doudizhu:bot/route_reset']+['function doudizhu:bot/route_'+k for k in order]+['function doudizhu:bot/route_tail']
    put('route_scan',scan)
    put('route_score',[
        'execute if score #n dd_ctx = #bot_total dd_ctx run return 0',
        'execute if score #bot_total dd_ctx matches 11.. run return 0',
        'function doudizhu:bot/route_scan',
        '# Do not spend the last control just to expose multiple losing groups.',
        'execute if score #type dd_ctx matches 13..14 if score #bot_type dd_ctx matches 0 if score #route_turns dd_ctx matches 20 run scoreboard players add #plan_score dd_ctx 64',
        'execute if score #type dd_ctx matches 13..14 if score #bot_type dd_ctx matches 0 if score #route_turns dd_ctx matches 20 if score #bot_enemy_min dd_ctx matches 1 run scoreboard players add #plan_score dd_ctx 128',
        'execute if score #plan_replies dd_ctx matches 0 if score #route_turns dd_ctx matches ..19 run scoreboard players set #plan_score dd_ctx -50000',
        'execute if score #plan_replies dd_ctx matches 0 if score #route_turns dd_ctx matches ..19 run scoreboard players operation #plan_score dd_ctx += #route_turns dd_ctx',
        'scoreboard players operation #recapture_limit dd_ctx = #n dd_ctx',
        'execute if score #unseen_bombs dd_ctx matches 1.. if score #recapture_limit dd_ctx matches ..3 run scoreboard players set #recapture_limit dd_ctx 4',
        'execute if score #unseen_rocket dd_ctx matches 1 if score #recapture_limit dd_ctx matches ..1 run scoreboard players set #recapture_limit dd_ctx 2',
        'execute if score #route_recapture dd_ctx matches 1 if score #bot_enemy_min dd_ctx > #recapture_limit dd_ctx unless score #plan_score dd_ctx matches ..-45000 run scoreboard players set #plan_score dd_ctx -45000',
        '# Among proven wins preserve bomb integrity and collect its multiplier.',
        *[f'execute if score #plan_score dd_ctx matches -50000..-49000 if score #have{r} dd_ctx matches 4 if score #r{r} dd_ctx matches 1..3 run scoreboard players add #plan_score dd_ctx 16' for r in range(3,16)],
        'execute if score #plan_score dd_ctx matches -50000..-49000 if score #type dd_ctx matches 13..14 run scoreboard players remove #plan_score dd_ctx 8'])
    put('control_candidate',[
        '# Audit whole bombs before the shortlist can discard a winning route.',
        'execute unless score #type dd_ctx matches 13..14 run return 0',
        'execute if score #bot_total dd_ctx matches 11.. run return 0',
        'scoreboard players operation #q_n dd_ctx = #n dd_ctx',
        'scoreboard players operation #q_type dd_ctx = #type dd_ctx',
        'scoreboard players operation #q_high dd_ctx = #high dd_ctx',
        'function doudizhu:bot/route_pressure',
        'execute unless score #q_replies dd_ctx matches 0 run return 0',
        'function doudizhu:bot/route_scan',
        'execute if score #route_turns dd_ctx matches ..19 run scoreboard players set #bot_cost dd_ctx -30000'])
    put('finish_value',[
        '# Bank a bomb only with a public unbeatable recapture and no immediate enemy exit.',
        'execute unless score #type dd_ctx matches 11 run return 0',
        'execute unless score #bot_type dd_ctx matches 0 run return 0',
        'scoreboard players set #finish_pair dd_ctx 0',
        *[f'execute if score #have{r} dd_ctx matches 2 run scoreboard players set #finish_pair dd_ctx 1' for r in range(3,16)],
        '# Bomb then final pair is safe even against a reported single; two',
        '# separate weak singles instead require a safe recapture opportunity.',
        'execute unless score #finish_pair dd_ctx matches 1 unless score #bot_enemy_min dd_ctx matches 5.. run return 0',
        'scoreboard players set #q_n dd_ctx 4',
        'scoreboard players set #q_type dd_ctx 13',
        'scoreboard players operation #q_high dd_ctx = #high dd_ctx',
        'function doudizhu:bot/route_pressure',
        'execute if score #q_replies dd_ctx matches 0 run scoreboard players set #bot_cost dd_ctx -40000'])

if __name__=='__main__':build()
