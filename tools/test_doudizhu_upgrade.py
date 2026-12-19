"""Native 26.2 GameTest: doubling lifecycle, scoring and bounded AI plans.

Only a temporary world is used. UI/audio rendering entry points are observed;
rules, doubling, settings guards and AI commands run from the installed pack.
"""
from pathlib import Path
import json
import re
import shutil
import sys
from test_guandan_cards import Suite as Base, run, PACK

TABLE='@e[tag=dd.current,limit=1]'
def actor(seat):return f'@e[tag=dd.actor,scores={{dd_id=101,dd_seat={seat}}},limit=1]'


class Suite(Base):
    def bullshit_results(self):
        table='@e[tag=bw.test,limit=1]'
        smart='@e[tag=bw.smart,limit=1]'
        honest='@e[tag=bw.honest,limit=1]'
        for final in (False,True):
            score=lambda target,obj,value,name:self.score(target,obj,value,f"bw_{int(final)}_{name}")
            c=['kill @e[tag=gt.fixture]',
               'summon minecraft:marker 8 64 8 {Tags:["gt.fixture","bw.test","bw.controller"]}',
               f'scoreboard players set {table} bw_id 303',
               f'scoreboard players set {table} bw_state 2',
               f'scoreboard players set {table} bw_round {3 if final else 1}',
               f'scoreboard players set {table} ct_joined 3',
               f'scoreboard players set {table} ct_paused 0',
               'scoreboard players set #bw_next gt 0','scoreboard players set #bw_finish gt 0']
            for role,tag in [(1,'bw.smart'),(2,'bw.honest'),(3,'bw.bluffer')]:
                tags=['gt.fixture','bw.player','gt.new',tag]+(['bw.guess'] if role==2 else [])
                c += [f'summon minecraft:marker 8 65 8 {{Tags:{json.dumps(tags)}}}',
                      'scoreboard players set @e[tag=gt.new,limit=1] bw_id 303',
                      f'scoreboard players set @e[tag=gt.new,limit=1] bw_role {role}',
                      'scoreboard players set @e[tag=gt.new,limit=1] bw_score 0',
                      'tag @e[tag=gt.new] remove gt.new']
            c += [f'execute as {table} run function bullshit:round/resolve']
            c += score(table,'bw_state',4,'result_wait')+score(table,'bw_timer',140,'seven_seconds')
            c += score(smart,'bw_score',1,'smart_point')+score(honest,'bw_score',1,'honest_point')
            c += [f'execute as {table} run function bullshit:round/resolve']
            c += score(smart,'bw_score',1,'resolve_only_once')
            c += [f'execute as {table} run function bullshit:round/settle_tick']*139
            c += score(table,'bw_timer',1,'wait_139')+score('#bw_next','gt',0,'no_early_next')+score('#bw_finish','gt',0,'no_early_finish')
            c += [f'scoreboard players set {table} ct_paused 1',f'execute as {table} run function bullshit:round/settle_tick']
            c += score(table,'bw_timer',1,'pause_results')
            c += [f'scoreboard players set {table} ct_paused 0',f'execute as {table} run function bullshit:game/resume']
            c += score(table,'bw_timer',1,'reload_preserves_wait')
            c += [f'execute as {table} run function bullshit:round/settle_tick',f'execute as {table} run function bullshit:round/next']
            c += score('#bw_next','gt',0 if final else 1,'next_once')+score('#bw_finish','gt',1 if final else 0,'finish_once')
            c += score(table,'bw_state',3 if final else 1,'result_transition')
            self.case('bullshit_final' if final else 'bullshit_next',c)

    def fixture(self):
        c=['kill @e[tag=gt.fixture]',
           'summon minecraft:marker 8 64 8 {Tags:["gt.fixture","dd.current","dd.controller"]}',
           f'scoreboard players set {TABLE} dd_id 101',f'scoreboard players set {TABLE} ct_id 101',
           f'scoreboard players set {TABLE} dd_mode 0',f'scoreboard players set {TABLE} dd_humans 3',
           f'scoreboard players set {TABLE} dd_lane 0',f'scoreboard players set {TABLE} dd_double 1',
           f'scoreboard players set {TABLE} dd_state 3',f'scoreboard players set {TABLE} dd_lord 1',
           f'scoreboard players set {TABLE} ct_paused 0',f'scoreboard players set {TABLE} dd_depoch 7',
           f'scoreboard players set {TABLE} dd_dtime 200','scoreboard players set #double_serial dd_ctx 0',
           'scoreboard players set #ctx dd_ctx 101']
        for seat in (1,2,3):
            c += [f'summon minecraft:marker 8 65 8 {{Tags:["gt.fixture","dd.actor","dd.actors","dd.player","ct.player","gt.new"]}}',
                  'scoreboard players set @e[tag=gt.new,limit=1] dd_id 101',
                  'scoreboard players set @e[tag=gt.new,limit=1] ct_id 101',
                  f'scoreboard players set @e[tag=gt.new,limit=1] dd_seat {seat}',
                  'scoreboard players set @e[tag=gt.new,limit=1] dd_factor 1',
                  'scoreboard players set @e[tag=gt.new,limit=1] dd_dchosen 0',
                  'scoreboard players set @e[tag=gt.new,limit=1] dd_depoch 7',
                  'scoreboard players set @e[tag=gt.new,limit=1] dd_total 0',
                  'scoreboard players set @e[tag=gt.new,limit=1] dd_action 0',
                  'tag @e[tag=gt.new] remove gt.new']
        return c

    def build(self):
        for mode in (0,1,2):
            for enabled in (0,1):
                c=self.fixture()+[f'scoreboard players set {TABLE} dd_mode {mode}',
                    f'scoreboard players set {TABLE} dd_double {enabled}',
                    f'execute as {TABLE} run function doudizhu:double/begin']
                c+=self.score('@e[tag=dd.controller,limit=1]','dd_state',5 if mode==0 and enabled else 3,f'begin_{mode}_{enabled}')
                self.case(f'begin_{mode}_{enabled}',c)
        c=self.fixture()+[f'execute as {TABLE} run function doudizhu:double/begin']
        ctrl='@e[tag=dd.controller,limit=1]'
        for seat in (1,2,3):c+=self.score(actor(seat),'dd_action',0,f'popup_not_inside_bid_{seat}')
        c += ['summon minecraft:marker 8 65 8 {Tags:["gt.fixture","gt.foreign","dd.actor","dd.player","ct.player"]}',
              'scoreboard players set @e[tag=gt.foreign,limit=1] dd_id 202',
              'scoreboard players set @e[tag=gt.foreign,limit=1] ct_id 202',
              'scoreboard players set @e[tag=gt.foreign,limit=1] dd_action 0',
              f'execute as {ctrl} run function doudizhu:double/tick']
        for seat in (1,2,3):c+=self.score(actor(seat),'dd_action',1,f'popup_every_participant_{seat}')
        c+=self.check('entity @e[tag=gt.foreign,limit=1]','popup_foreign_fixture_present')
        c+=self.score('@e[tag=gt.foreign,limit=1]','dd_action',0,'popup_no_other_table')
        c += [f'execute as {ctrl} run function doudizhu:double/tick']
        for seat in (1,2,3):c+=self.score(actor(seat),'dd_action',1,f'popup_only_once_{seat}')
        self.case('auto_popup',c)
        c=self.fixture()+[f'scoreboard players set {TABLE} dd_state 5']
        for value,label in [(73,'bad_factor'),(62,'old_nonce'),(82,'future_nonce')]:
            c += [f'scoreboard players set #double_input dd_ctx {value}',f'execute as {actor(2)} run function doudizhu:double/submit']
            c += self.score(actor(2),'dd_dchosen',0,label)
        c += [f'scoreboard players set {actor(2)} ct_id 202','scoreboard players set #double_input dd_ctx 72',f'execute as {actor(2)} run function doudizhu:double/submit']
        c += self.score(actor(2),'dd_dchosen',0,'cross_table')
        c += [f'scoreboard players set {actor(2)} ct_id 101',f'execute as {actor(2)} run function doudizhu:double/submit']
        c += self.score(actor(2),'dd_factor',2,'valid_double')
        c += ['scoreboard players set #double_input dd_ctx 74',f'execute as {actor(2)} run function doudizhu:double/submit']
        c += self.score(actor(2),'dd_factor',2,'cannot_change')
        c += [f'scoreboard players set {TABLE} dd_dtime 0',f'execute as {actor(3)} run function doudizhu:double/submit']
        c += self.score(actor(3),'dd_dchosen',0,'late_rejected')
        self.case('submissions',c)
        c=self.fixture()+[f'execute as {TABLE} run function doudizhu:double/begin',
                        f'tag @e[tag=dd.controller,limit=1] add dd.current',
                        f'scoreboard players set {TABLE} ct_paused 1',
                        'execute as @e[tag=dd.controller,limit=1] run function doudizhu:double/tick']
        c+=self.score(TABLE,'dd_dtime',200,'pause_freezes')
        c += [f'scoreboard players set {TABLE} ct_paused 0']
        c += ['execute as @e[tag=dd.controller,limit=1] run function doudizhu:double/tick']*199
        c+=self.score('@e[tag=dd.controller,limit=1]','dd_state',5,'wait_199_ticks')+self.score('@e[tag=dd.controller,limit=1]','dd_dtime',1,'one_tick_left')
        c += ['execute as @e[tag=dd.controller,limit=1] run function doudizhu:double/tick']
        ctrl='@e[tag=dd.controller,limit=1]'
        c+=self.score(ctrl,'dd_state',3,'start_at_200')+self.score(ctrl,'dd_turn',1,'landlord_starts')
        c+=self.score(actor(3),'dd_factor',1,'timeout_defaults_one')
        self.case('clock',c)
        # 27 independent choices, both winning sides, base bid * bombs/spring.
        for lf in (1,2,4):
            for af in (1,2,4):
                for bf in (1,2,4):
                    c=self.fixture()+[f'scoreboard players set {actor(1)} dd_factor {lf}',
                        f'scoreboard players set {actor(2)} dd_factor {af}',
                        f'scoreboard players set {actor(3)} dd_factor {bf}',
                        'scoreboard players set #lord dd_ctx 1','scoreboard players set #unit dd_ctx 24']
                    for winner in (1,2):
                        c += [f'scoreboard players set #winner dd_ctx {winner}',f'execute as {TABLE} run function doudizhu:double/score']
                        sign=1 if winner==1 else -1
                        for seat,points in [(1,sign*24*lf*(af+bf)),(2,-sign*24*lf*af),(3,-sign*24*lf*bf)]:
                            c+=self.score(actor(seat),'dd_points',points,f'score_{lf}_{af}_{bf}_{winner}_{seat}')
                    c += [f'scoreboard players set {TABLE} dd_double 0',f'execute as {TABLE} run function doudizhu:double/score']
                    c+=self.score(actor(1),'dd_points',-48,f'off_{lf}_{af}_{bf}')
                    self.case(f'scores_{lf}_{af}_{bf}',c)
        c=self.fixture()+[f'scoreboard players set {TABLE} dd_state 5','scoreboard players set #submitted dd_ctx 0',
             f'execute as {actor(1)} run function doudizhu:action/play',f'execute as {actor(1)} run function doudizhu:action/pass']
        c+=self.score('#submitted','dd_ctx',0,'no_play_during_double')
        self.case('phase_guard',c)
        for mode in (0,1,2):
            c=self.fixture()+[f'scoreboard players set {TABLE} dd_double 0',f'scoreboard players set {TABLE} dd_mode {mode}',
                'scoreboard players set #setting_field ct_ctx 12','scoreboard players set #setting_value ct_ctx 1',
                f'execute as {TABLE} run function cardtable:settings/apply_10']
            c+=self.score(TABLE,'dd_double',1 if mode==0 else 0,f'setting_mode_{mode}')
            self.case(f'setting_{mode}',c)
        # Run the real settlement entry, including spring and duplicate-score lock.
        for winner,spring in [(1,0),(1,1),(2,1)]:
            c=self.fixture()+[f'scoreboard players set {TABLE} dd_round 1',f'scoreboard players set {TABLE} dd_limit 2',
                f'scoreboard players set {TABLE} dd_bid 3',f'scoreboard players set {TABLE} dd_mult 4',
                f'scoreboard players set {TABLE} dd_scoring 0',f'scoreboard players set {TABLE} dd_audio 0',
                f'scoreboard players set {actor(1)} dd_factor 2',f'scoreboard players set {actor(2)} dd_factor 4',
                'scoreboard players set @e[tag=dd.actors] dd_plays 2',f'scoreboard players set #winner dd_ctx {winner}']
            if spring and winner==1:c += [f'scoreboard players set {actor(2)} dd_plays 0',f'scoreboard players set {actor(3)} dd_plays 0']
            if spring and winner!=1:c += [f'scoreboard players set {actor(1)} dd_plays 1']
            c += [f'execute as {TABLE} run function doudizhu:game/finish']
            sign=1 if winner==1 else -1;unit=12*(2 if spring else 1)
            for seat,val in [(1,sign*unit*10),(2,-sign*unit*8),(3,-sign*unit*2)]:
                c+=self.score(actor(seat),'dd_total',val,f'integrated_{winner}_{spring}_{seat}')
            c += ['tag @e[tag=dd.controller,limit=1] add dd.current',f'execute as {TABLE} run function doudizhu:game/finish']
            c+=self.score(actor(1),'dd_total',sign*unit*10,f'settle_once_{winner}_{spring}')
            self.case(f'settlement_{winner}_{spring}',c)
        c=self.fixture()+[f'scoreboard players set {TABLE} dd_state 5',f'scoreboard players set {TABLE} dd_dtime 73',
             f'execute as {TABLE} run function doudizhu:game/init_table']
        c+=self.score(TABLE,'dd_state',5,'reload_phase_kept')+self.score(TABLE,'dd_dtime',73,'reload_time_kept')
        self.case('reload',c)
        for mode in (0,1,2):
            c=self.fixture()+[f'scoreboard players set {TABLE} dd_mode {mode}',f'scoreboard players set {TABLE} ct_capacity 8',
                'scoreboard players set #setting_base ct_ctx 100000',
                'data modify storage cardtable:settings close set value 100000',
                f'execute as {TABLE} run function cardtable:settings/render_10']
            if mode==0:c+=self.check('data storage cardtable:settings field12.extra[1]','double_settings_has_buttons')
            else:c+=self.check('data storage cardtable:settings field12{translate:"fimel_card.game.10.doudizhu.table.settings.render_10.text_020"}',f'double_settings_unavailable_{mode}')
            c+=self.score('#double_settings_ui','dd_ctx',1,f'settings_macro_{mode}')
            self.case(f'ui_settings_{mode}',c)
        # Native AI execution must select a legal, nonempty move within the command budget.
        self.file('ai_card', ['tag @s add gt.fixture','tag @s add dd.card',
            '$scoreboard players set @s dd_rank $(rank)','$scoreboard players set @s dd_owner $(owner)',
            'scoreboard players set @s dd_id 101','scoreboard players set @s dd_selected 0',
            'execute if score @s dd_owner matches 1 run tag @s add dd.hand'])
        for label,hand in [('triplet',[3,6,6,6,9,9]),('mixed_pairs',[3,5,8,8,10,10,13,13]),('king_pair',[3,5,13,13]),('worst',[r for r in range(3,9) for _ in range(3)]+[16,17]),
                           ('cover_ten',[3,3,3,4,4,4,5,5,5,6,6,6,8,8,10,15,17]),
                           ('cover_queen',[3,3,4,4,5,5,6,6,7,8,9,10,12,13,14,15,16]),
                           ('runout_up',[5,5,8,8,11,11]),('runout_down',[5,5,8,8,11,11]),
                           ('runout_wings',[5,5,6,6,6,3,7,7,4,8,8]),
                           ('reply_pair_break',[3,4,5,6,7,8,9,10,11,12,13,14,14,15,15,16,17]),
                           ('reply_straight_break',[3,3,5,5,6,6,7,8,9,10,11]),
                           ('reply_bomb_single',[15,15,15,15,3,5,7]),
                           ('reply_bomb_pair',[10,10,10,10,7,7,8,8,9,9,11,11,12,12,13,13]),
                           ('reply_budget',list(range(3,18))+[3,4,5,6,7])]:
            c=self.fixture()+[f'scoreboard players set {TABLE} dd_type 0',f'scoreboard players set {TABLE} dd_high 0',
                f'scoreboard players set {TABLE} dd_len 0',f'scoreboard players set {TABLE} dd_last 1',
                'scoreboard players set #bot_probe dd_ctx 0']
            if label.startswith('cover_'):
                c += [f'scoreboard players set {TABLE} dd_type 1',f'scoreboard players set {TABLE} dd_high 4',
                      f'scoreboard players set {TABLE} dd_len 1',f'scoreboard players set {TABLE} dd_last 3',
                      f'scoreboard players set {TABLE} dd_lord 2',
                      'execute positioned 8 64 8 summon minecraft:marker run function guandan_test:ai_card {rank:4,owner:-1}']
            if label.startswith('runout_'):
                c += [f'scoreboard players set {TABLE} dd_type 2',f'scoreboard players set {TABLE} dd_high 4',
                      f'scoreboard players set {TABLE} dd_len 2',f'scoreboard players set {TABLE} dd_last {2 if label=="runout_down" else 3}',
                      f'scoreboard players set {TABLE} dd_lord {3 if label=="runout_down" else 2}']
            if label.startswith('reply_'):
                c += [f'scoreboard players set {TABLE} dd_type {2 if label=="reply_bomb_pair" else 1}',
                      f'scoreboard players set {TABLE} dd_len {2 if label=="reply_bomb_pair" else 1}',
                      f'scoreboard players set {TABLE} dd_high {14 if label=="reply_bomb_single" else 8 if label=="reply_bomb_pair" else 6}',
                      f'scoreboard players set {TABLE} dd_last 2',f'scoreboard players set {actor(2)} dd_ai_chain 3']
            for rank in hand:c += [f'execute positioned 8 64 8 summon minecraft:marker run function guandan_test:ai_card {{rank:{rank},owner:1}}']
            for owner in (2,3):
                count=(20 if owner==2 else 16) if label.startswith('cover_') else 17
                if label.startswith('runout_'):count=1 if owner==(3 if label=='runout_down' else 2) else 8
                if label.startswith('reply_'):count=(1 if label=='reply_bomb_single' else 2 if label=='reply_budget' else 3 if label=='reply_bomb_pair' else 6) if owner==2 else 8
                for _ in range(count):c += [f'execute positioned 8 64 8 summon minecraft:marker run function guandan_test:ai_card {{rank:0,owner:{owner}}}']
            c += [f'execute as {actor(1)} run function doudizhu:bot/search',f'execute as {actor(1)} run function doudizhu:rules/classify']
            c+=self.check('score #type dd_ctx matches 1..14',f'native_ai_legal_{label}')
            c+=self.check('score #n dd_ctx matches 1..20',f'native_ai_nonempty_{label}')
            if label=='triplet':c+=self.score('#type','dd_ctx',4,'native_ai_wing_choice')
            if label.startswith('reply_'):
                c+=self.score('#type','dd_ctx',2 if label=='reply_bomb_pair' else 1,'native_split_type_'+label)
                if label!='reply_budget':
                    high={'reply_pair_break':14,'reply_straight_break':11,'reply_bomb_single':15,'reply_bomb_pair':10}[label]
                    c+=self.score('#high','dd_ctx',high,'native_split_rank_'+label)
            if label.startswith('runout_'):
                c+=self.score('#type','dd_ctx',2,'native_take_partner_'+label)
                c+=self.score('#high','dd_ctx',5,'native_take_pair_'+label)
                c+=self.check('score #bot_best_cost dd_ctx matches -50000..-49000','native_safe_chain_'+label)
            if label.startswith('cover_'):
                c+=self.score('#type','dd_ctx',1,'native_single_'+label)
                c+=self.score('#high','dd_ctx',10 if label=='cover_ten' else 12,'native_moderate_'+label)
            if label in ('mixed_pairs','king_pair'):
                c+=self.score('#type','dd_ctx',1,'native_single_first_'+label)
                c+=self.score('#high','dd_ctx',3,'native_clear_low_'+label)
            self.case('ai_'+label,c)
        # Public control routes and optional bomb banking execute real command functions.
        for label,hand,kind,high,lord,last,discards,want_type,want_high in [
            ('control_route',[4,9,10,11,12,13,14,14,14,14],2,5,1,2,[15,16,17,3,5,6,7,8,9,10,11,12,13],13,14),
            ('bank_bomb',[4,6,14,14,14,14],0,0,1,1,[15,16,17],1,4),
            ('bank_twos_pair',[15,15,15,15,5,5],0,0,1,1,[16],13,15),
            ('rocket_guard',[6,7,16,17],0,0,1,1,[],1,7),
            ('intact_twos',[15,15,15,15,16],0,0,1,1,list(range(3,15)),13,15),
            ('unknown_rocket',[15,15,15,15,5,5],0,0,1,1,[],11,15),
            ('flex_pairs',[3,3,5,5,7,7,9,9,11,11],1,4,1,2,[],1,5),
            ('infer_road',[3,3,5,5,7,7,9,9],0,0,2,1,[],1,3),
            ('partner_route',[3,3,5,5,7,14],1,4,2,3,[3,4,5,6,7,8,9,10,11,12,13,15,15,15,15,16,17],1,14)]:
            c=self.fixture()+[f'scoreboard players set {TABLE} dd_type {kind}',f'scoreboard players set {TABLE} dd_len {2 if kind==2 else 1 if kind else 0}',
                f'scoreboard players set {TABLE} dd_high {high}',f'scoreboard players set {TABLE} dd_lord {lord}',f'scoreboard players set {TABLE} dd_last {last}',
                'scoreboard players set #bot_probe dd_ctx 0']
            if label in ('infer_road','partner_route'):
                c += [f'scoreboard players set {actor(2)} dd_ai_shape 2',f'scoreboard players set {actor(2)} dd_ai_chain 3',f'scoreboard players set {actor(2)} dd_ai_pass 8']
            for rank in hand:c += [f'execute positioned 8 64 8 summon minecraft:marker run function guandan_test:ai_card {{rank:{rank},owner:1}}']
            for rank in discards:c += [f'execute positioned 8 64 8 summon minecraft:marker run function guandan_test:ai_card {{rank:{rank},owner:-1}}']
            for owner in (2,3):
                for _ in range((3 if label=='bank_twos_pair' else 1 if label=='rocket_guard' else 8) if owner==2 else 8):c += [f'execute positioned 8 64 8 summon minecraft:marker run function guandan_test:ai_card {{rank:0,owner:{owner}}}']
            c += [f'execute as {actor(1)} run function doudizhu:bot/search',f'execute as {actor(1)} run function doudizhu:rules/classify']
            c += self.score('#type','dd_ctx',want_type,'route_kind_'+label)+self.score('#high','dd_ctx',want_high,'route_high_'+label)
            self.case(label,c)
        # Actual macro compilation, without substituting the dialog payload.
        c=self.fixture()+['data merge storage doudizhu:double {one:71,two:72,four:74,seconds:10,grid:{text:"手牌预览"}}',
            f'execute as {actor(1)} run function doudizhu:double/show with storage doudizhu:double']
        c+=self.score('#double_ui_compiled','dd_ctx',1,'dialog_macro')
        self.case('ui',c)
        c=self.fixture()+[f'scoreboard players set {TABLE} dd_type 0',f'scoreboard players set {TABLE} dd_last 2',
            'scoreboard players set #type dd_ctx 1',f'scoreboard players set {actor(2)} dd_ai_shape 1',
            f'scoreboard players set {actor(2)} dd_ai_chain 0']
        for i in range(1,6):
            c += [f'execute as {actor(2)} run function doudizhu:bot/observe_play']
            c += self.score(actor(2),'dd_ai_chain',min(i,4),'native_public_streak_'+str(i))
        c += ['scoreboard players set #type dd_ctx 2',f'execute as {actor(2)} run function doudizhu:bot/observe_play']
        c += self.score(actor(2),'dd_ai_chain',1,'native_streak_type_reset')
        c += [f'scoreboard players set {TABLE} dd_last 3',f'scoreboard players set {actor(2)} dd_ai_chain 3',
              f'execute as {actor(2)} run function doudizhu:bot/observe_play']
        c += self.score(actor(2),'dd_ai_chain',1,'native_streak_interrupted')
        self.case('ai_public_streak',c)
        self.bullshit_results()
        objectives=set()
        for namespace in ('doudizhu','bullshit'):
            for p in (PACK/f'data/{namespace}/function').rglob('*.mcfunction'):
                objectives.update(re.findall(r'scoreboard objectives add (\w+)',p.read_text(encoding='utf-8')))
        objectives.update('ct_id ct_paused ct_ctx ct_state ct_game ct_capacity ct_ch_epoch ct_setting ct_joined'.split())
        bootstrap=['forceload add 0 0 47 15','scoreboard objectives add gt dummy']
        bootstrap += [f'scoreboard objectives add {o} dummy' for o in sorted(objectives)]
        bootstrap+=['scoreboard players set #version ct_ctx 1','scoreboard players set #version dd_ctx 4',
                    f'schedule function guandan_test:case/{self.cases[0]} 2t']
        self.file('bootstrap',bootstrap);self.file('finish','say GUANDAN_FINISHED')
        for i,name in enumerate(self.cases):
            self.files['case/'+name]+='schedule function guandan_test:'+('case/'+self.cases[i+1] if i+1<len(self.cases) else 'finish')+' 1t\n'


def prepare(target):
    shutil.copytree(PACK/'data/bullshit',target/'data/bullshit')
    bwroot=target/'data/bullshit/function'
    for name in ('round/resolve','player/mark_audience','game/resume'):
        p=bwroot/(name+'.mcfunction')
        source=p.read_text(encoding='utf-8').replace('@a[','@e[')
        for verb in ('tellraw','clear','dialog clear'):
            source=source.replace(verb+' @e[',verb+' @a[')
        p.write_text(source,encoding='utf-8')
    # Observe only the destination; resolve, scoring, pause and timers stay real.
    (bwroot/'round/begin.mcfunction').write_text('scoreboard players set @s bw_state 1\nscoreboard players add #bw_next gt 1\n',encoding='utf-8')
    (bwroot/'game/finish.mcfunction').write_text('scoreboard players set @s bw_state 3\nscoreboard players add #bw_finish gt 1\n',encoding='utf-8')
    shutil.copytree(PACK/'data/doudizhu',target/'data/doudizhu')
    for sub in ('dialog','settings'):
        shutil.copytree(PACK/f'data/cardtable/function/{sub}',target/f'data/cardtable/function/{sub}')
    root=target/'data/doudizhu/function'
    # UI refresh/notifications have no rule effects. Observe transition completion.
    for n in ['round/announce','system/refresh','input/sync']:
        (root/(n+'.mcfunction')).write_text('# Rendering observer\n',encoding='utf-8')
    p=target/'data/cardtable/function/settings/show_10.mcfunction';p.write_text(p.read_text(encoding='utf-8')+'scoreboard players set #double_settings_ui dd_ctx 1\n',encoding='utf-8')
    p=root/'player/audience.mcfunction';p.write_text(p.read_text(encoding='utf-8').replace('@a[','@e['),encoding='utf-8')
    # Marker participants stand in for humans only in this temporary UI routing test.
    p=root/'double/popup_all.mcfunction';p.write_text(p.read_text(encoding='utf-8').replace('as @a[tag=dd.actors','as @e[tag=dd.actors'),encoding='utf-8')
    (root/'double/open.mcfunction').write_text('scoreboard players add @s dd_action 1\n',encoding='utf-8')
    # Preserve the actual double dialog macro; helper's sentinel follows it.
    p=root/'double/show.mcfunction';p.write_text(p.read_text(encoding='utf-8')+'scoreboard players set #double_ui_compiled dd_ctx 1\n',encoding='utf-8')


if __name__=='__main__':
    version_dir=PACK.parents[3];minecraft_root=version_dir.parents[1]
    for flag,value in [('--minecraft-root',minecraft_root),('--version',version_dir.name),('--java',minecraft_root/'runtime/java-runtime-epsilon/bin/java.exe')]:
        if flag not in sys.argv:sys.argv += [flag,str(value)]
    suite=Suite();suite.build();raise SystemExit(run(suite,prepare_target=prepare,prefix='fimel-doudizhu-upgrade-'))
