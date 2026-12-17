"""服务端全链路回归：两桌、多人提交、旧窗口/书、染料归属与超时组合。"""
import itertools
import json
import re
import tempfile
from pathlib import Path
import test_decrypto_timer as timer
from test_catan_engine import TABLE as A, OTHER as B, run

PACK=Path(__file__).resolve().parents[1]
def player(n):return f'@e[type=minecraft:marker,tag=flow.p{n},limit=1]'
def call(name,who=A):return [f'execute as {who} at @s run function decrypto:{name}']
def setdata(path,value,who=A):return [f'data modify entity {who} data.decrypto.{path} set value '+json.dumps(value,ensure_ascii=False)]


def build():
    s=timer.build()
    bootstrap=s.files['bootstrap'].replace('function decrypto:load', 'scoreboard objectives add ct_id dummy\nscoreboard objectives add ct_state dummy\nscoreboard objectives add ct_seat dummy\nfunction decrypto:load')
    s.file('flow_person','''tag @s add ce.fixture
tag @s add ct.player
tag @s add dc.player
$tag @s add flow.p$(n)
$scoreboard players set @s dc_team $(team)
$scoreboard players set @s dc_role $(role)
$scoreboard players set @s dc_encoder $(encoder)
$scoreboard players set @s dc_size $(size)
$scoreboard players set @s dc_id $(table)
$scoreboard players set @s ct_id $(table)
scoreboard players set @s ct_paused 0
''')
    def setup(state=2):
        c=['kill @e[tag=ce.fixture]','scoreboard players set #rounds ce 0','scoreboard players set #finished ce 0',
           'scoreboard players set #guess_open ce 0','scoreboard players set #notice_open ce 0','scoreboard players set #given_guess ce 0']
        for who,table in [(A,101),(B,202)]:
            c += [f'execute positioned {8 if table==101 else 40} 64 8 summon minecraft:marker run function catan_engine_test:table {{table:{table}}}',f'tag {who} add dc.controller']
            values=dict(dc_id=table,ct_id=table,ct_state=1,ct_paused=0,dc_state=state,dc_mode=4,dc_sync=1,dc_round=2,dc_form=100 if table==101 else 200,
                        dc_input=1,dc_timer=1200,dc_seconds=60,dc_guess_limit=2,dc_encode_limit=1,dc_we=0,dc_be=0,dc_wi=0,dc_bi=0,
                        dc_w1=1,dc_w2=2,dc_w3=3,dc_b1=2,dc_b2=3,dc_b3=4)
            c += [f'scoreboard players set {who} {key} {value}' for key,value in values.items()]
            c += setdata('sync',{'white':{},'black':{},'answers':{}},who)+setdata('book_binding_version',1,who)
            c += setdata('note_lines',{side:{str(i):[] for i in range(1,5)} for side in ['white','black']},who)
            c += setdata('keywords',{'white':{'text':f'red-{table}'},'black':{'text':f'blue-{table}'}},who)
        for n,team,role,enc,table in [(1,1,1,1,101),(2,2,1,1,101),(3,1,2,0,101),(4,2,2,0,101),(5,1,1,1,202)]:
            c += [f'execute positioned 8 64 8 summon minecraft:marker run function catan_engine_test:flow_person {{n:{n},team:{team},role:{role},encoder:{enc},size:2,table:{table}}}']
        return c
    def eq(who,path,value,name):
        return ['data modify storage flow:assert value set value '+json.dumps(value,ensure_ascii=False),
                f'execute store success score #different ce run data modify storage flow:assert value set from entity {who} data.decrypto.{path}',
                f'execute unless data entity {who} data.decrypto.{path} run scoreboard players set #different ce 1']+s.score('#different','ce',0,name)
    def storageeq(storage,path,value,name):
        return ['data modify storage flow:assert value set value '+json.dumps(value,ensure_ascii=False),
                f'execute store success score #different ce run data modify storage flow:assert value set from storage {storage} {path}',
                f'execute unless data storage {storage} {path} run scoreboard players set #different ce 1']+s.score('#different','ce',0,name)
    red=[{'text':'R1'},{'text':'R2'},{'text':'R3'}];blue=[{'text':'B1'},{'text':'B2'},{'text':'B3'}]
    def form(n,table=101,token=100,text='R'):
        payload={'a':text+'1','b':text+'2','c':text+'3','t':table,'n':token}
        return [f'execute as {player(n)} run function decrypto:prompt/submit {{p:'+json.dumps(payload,ensure_ascii=False)+'}']
    for order in ((1,2),(2,1)):
        key='flow_clues_'+''.join(map(str,order));c=setup()
        for n in order:
            c+=form(n,text='R' if n==1 else 'B')
            c+=form(5,202,200,'X')
        c+=eq(A,'sync.white.clues',red,key+'_red')+eq(A,'sync.black.clues',blue,key+'_blue')
        c+=eq(B,'sync.white.clues',[{'text':'X'+str(i)} for i in (1,2,3)],key+'_other_table')
        c+=s.score(A,'dc_state',5,key+'_phase_once')+s.score(A,'dc_timer',1800,key+'_fresh_timer')
        c+=form(1,text='overwrite')+eq(A,'sync.white.clues',red,key+'_duplicate_rejected')
        s.case(key,c)
    c=setup()+form(1,token=99)+form(5,table=101)+form(3)
    c+=['scoreboard players set #present ce 0',f'execute if data entity {A} data.decrypto.sync.white.clues run scoreboard players set #present ce 1']+s.score('#present','ce',0,'flow_wrong_token_table_role_rejected')
    c += [f'tag {player(1)} add ct.paused_return']+form(1)+s.score('#form_ok','dc_ctx',0,'flow_pause_return_cannot_submit')
    s.case('flow_reject_form',c)
    # 完整打开两个提示表单，验证临时状态切换后回到同步加密阶段。
    c=setup()
    for n,key,text in [(1,'white','red-101'),(2,'black','blue-101'),(5,'other','red-202')]:
        c+=call('prompt/open',player(n))+storageeq('decrypto:form','dialog.body[1].contents.text',text,'flow_form_keywords_'+key)
    c+=s.score(A,'dc_state',2,'flow_form_build_preserves_state')
    s.case('flow_form_keywords',c)
    # 四个职责交错提交；旧窗口和重复答案不能再次计分。
    for order in ((1,2,3,4),(4,3,2,1),(3,1,4,2)):
        key='flow_answers_'+''.join(map(str,order))
        c=setup(5)+setdata('sync.white.clues',red)+setdata('sync.black.clues',blue)
        for n in (1,2,3,4):c+=call('guess/bind',player(n))+call('guess/open',player(n))
        for i,n in enumerate(order):
            answer=(2,3,4) if n in (1,4) else (1,2,3)
            c += [f'scoreboard players set {player(n)} dc_g{k} {value}' for k,value in enumerate(answer,1)]
            c += [f'scoreboard players operation {player(n)} dc_action = {player(n)} dc_gserial','scoreboard players set #hundred ce 100',
                  f'scoreboard players operation {player(n)} dc_action *= #hundred ce',f'scoreboard players add {player(n)} dc_action 90']
            c+=call('guess/handle',player(n))
            c+=s.score('#rounds','ce',int(i==3),key+'_wait_'+str(i))
        c+=s.score(A,'dc_wi',1,key+'_red_intercept')+s.score(A,'dc_bi',1,key+'_blue_intercept')
        c+=s.score(A,'dc_we',0,key+'_red_decode')+s.score(A,'dc_be',0,key+'_blue_decode')
        c+=eq(A,'sync_history.white.k1',[{'text':'R1'}],key+'_red_history')
        c+=eq(A,'sync_history.black.k2',[{'text':'B1'}],key+'_blue_history')
        c+=s.score(B,'dc_state',5,key+'_other_table_state')+s.score(B,'dc_timer',1200,key+'_other_table_timer')
        s.case(key,c)
    c=setup(5)+['data modify storage decrypto:guess answer set value [1,2,3]','data modify storage decrypto:guess phase set value 6']
    c+=[f'execute as {A} run function decrypto:sync/store_answers {{phase:6}}', 'data modify storage decrypto:guess answer set value [4,3,2]',f'execute as {A} run function decrypto:sync/store_answers {{phase:6}}']
    c+=eq(A,'sync.answers.p6',[1,2,3],'flow_answer_commit_is_write_once')
    s.case('flow_duplicate_answer',c)
    # 过期按钮不能改变下一回合草稿。
    c=setup(5)+setdata('sync.white.clues',red)+setdata('sync.black.clues',blue)+call('guess/bind',player(3))+call('guess/open',player(3))
    c += [f'scoreboard players operation {player(3)} dc_action = {player(3)} dc_gserial','scoreboard players set #hundred ce 100',f'scoreboard players operation {player(3)} dc_action *= #hundred ce',f'scoreboard players add {player(3)} dc_action 14',f'scoreboard players set {A} dc_round 3']
    c+=call('guess/handle',player(3))+s.score(player(3),'dc_g1',0,'flow_old_round_button_rejected')
    s.case('flow_stale_guess',c)
    for sync,actor,state in [(1,2,5),(0,3,6)]:
        c=setup(state)+[f'scoreboard players set {A} dc_sync {sync}',f'scoreboard players set {A} dc_pos 1',f'scoreboard players set {A} dc_guess1 0',f'scoreboard players set {player(actor)} dc_action 101']
        c+=call('action/handle',player(actor))+s.score(A,'dc_guess1',0,'flow_old_digit_route_blocked_'+str(sync))
        c+=s.score(A,'dc_pos',1,'flow_old_digit_does_not_advance_'+str(sync))
        s.case('flow_old_digit_'+str(sync),c)
    # 实际掉落物的origin归属：不能消耗附近另一位玩家的染料或笔记。
    def drop(kind,owner,name,metadata=None):
        data={'tool':kind,**(metadata or {})}
        item={'id':'minecraft:book' if kind=='notes' else 'minecraft:purple_dye','count':1,'components':{'minecraft:custom_data':{'decrypto':data}}}
        return ['summon minecraft:item 8 64 8 '+json.dumps({'Tags':['ce.fixture',name], 'Item':item,'PickupDelay':32767}),
                f'data modify entity @e[tag={name},limit=1] Thrower set from entity {player(owner)} UUID']
    c=setup(5)+setdata('sync.white.clues',red)+setdata('sync.black.clues',blue)
    c+=drop('guess',2,'flow.wrong')+drop('guess',3,'flow.own')+['tag @e[tag=flow.wrong] add dc.guess_drop','tag @e[tag=flow.own] add dc.guess_drop']
    c+=call('input/use_guess',player(3))+s.score('#has_owned_drop','dc_ctx',1,'flow_guess_drop_owner_found')+s.score('#guess_open','ce',1,'flow_multiple_drops_open_once')
    c+=s.check('entity @e[tag=flow.wrong]','flow_other_drop_preserved')
    c+=['scoreboard players set #present ce 0','execute if entity @e[tag=flow.own] run scoreboard players set #present ce 1']+s.score('#present','ce',0,'flow_own_drop_consumed')
    c+=drop('notes',2,'flow.note_wrong')+['tag @e[tag=flow.note_wrong] add dc.note_drop']+call('notes/use_item',player(3))+s.score('#has_note','dc_ctx',0,'flow_notes_reject_other_owner')
    s.case('flow_drop_ownership',c)
    # 超时信息和仍可执行的职责合并为答题入口；无职责者只展示一次通知。
    c=setup()+setdata('sync.black.clues',blue)+call('timer/encoding_timeout')
    c += ['scoreboard players set #notice_round dc_ctx 2','scoreboard players set #notice_table dc_ctx 101','scoreboard players set #notice_token dc_ctx 100','data modify storage decrypto:timer notice.round set value 2']
    c+=call('timer/open_notice',player(1))+s.score('#guess_open','ce',1,'flow_timeout_valid_action_opens_guess')+s.score('#notice_open','ce',0,'flow_timeout_does_not_cover_guess')
    c+=call('timer/open_notice',player(2))+call('timer/open_notice',player(2))+s.score('#notice_open','ce',1,'flow_duplicate_notices_open_once')
    c += [f'tag {player(2)} remove dc.notice_opened','scoreboard players set #notice_table dc_ctx 202']+call('timer/open_notice',player(2))+s.score('#notice_open','ce',1,'flow_notice_wrong_table_rejected')
    c += ['scoreboard players set #notice_table dc_ctx 101','scoreboard players set #notice_token dc_ctx 99']+call('timer/open_notice',player(2))+s.score('#notice_open','ce',1,'flow_notice_old_session_rejected')
    s.case('flow_notices',c)
    # 提示册的桌/回合/令牌/队伍绑定，以及旧草稿单次兼容。
    def book(binding=True,**overrides):
        meta={'clue':True}
        if binding:meta.update(table=101,round=2,token=100,team=1)
        meta.update(overrides)
        item={'id':'minecraft:writable_book','count':1,'components':{'minecraft:custom_data':{'decrypto':meta},'minecraft:writable_book_content':{'pages':['R1','R2','R3']}}}
        return ['kill @e[tag=flow.book]', 'summon minecraft:item 8 64 8 '+json.dumps({'Tags':['ce.fixture','flow.book','dc.submitted_book'],'Item':item,'PickupDelay':32767})]
    for key,override in [('table',{'table':202}),('round',{'round':1}),('token',{'token':99}),('team',{'team':2})]:
        c=setup()+[f'tag {player(1)} add dc.submitter']+book(**override)+call('input/check_book_token')+s.score('#book_valid','dc_ctx',0,'flow_book_wrong_'+key)
        s.case('flow_book_'+key,c)
    c=setup()+[f'tag {player(1)} add dc.submitter']+book()+call('input/check_book_token')+s.score('#book_valid','dc_ctx',1,'flow_current_book_accepted')
    c+=book(False)+call('input/check_book_token')+s.score('#book_valid','dc_ctx',0,'flow_unbound_old_book_rejected')
    c+=[f'data remove entity {A} data.decrypto.book_binding_version']+call('input/migrate_books')+call('input/check_book_token')+s.score('#book_valid','dc_ctx',1,'flow_existing_draft_migration')
    c+=call('input/accept_book')+book(False)+call('input/check_book_token')+s.score('#book_valid','dc_ctx',0,'flow_legacy_book_not_replayed')
    s.case('flow_book_migration',c)
    c=setup()+[f'scoreboard players set {A} dc_input 0',f'tag {player(1)} add dc.submitter',
        f'data modify storage decrypto:input submitter_uuid set from entity {player(1)} UUID','scoreboard players set #ctx dc_ctx 101']+book()
    c += [f'data modify entity @e[tag=flow.book,limit=1] Thrower set from entity {player(1)} UUID']
    c += call('input/check_book_drop','@e[tag=flow.book,limit=1]')+eq(A,'sync.white.clues',red,'flow_full_book_submission_uses_owner_and_token')
    c += ['scoreboard players set #present ce 0','execute if entity @e[tag=flow.book] run scoreboard players set #present ce 1']+s.score('#present','ce',0,'flow_full_book_submission_consumes_book')
    s.case('flow_full_book_entry',c)
    c=setup()+[f'scoreboard players set {A} dc_input 0',f'scoreboard players set {player(1)} ct_id 202']+book()
    c += [f'data modify entity @e[tag=flow.book,limit=1] Thrower set from entity {player(1)} UUID']+call('input/find_drop',player(1))
    c += ['scoreboard players set #present ce 0',f'execute if data entity {A} data.decrypto.sync.white.clues run scoreboard players set #present ce 1']+s.score('#present','ce',0,'flow_book_rejects_player_who_changed_table')
    s.case('flow_book_changed_table',c)
    c=setup()+form(1,text='引号\'"\\\n{命令};')
    c+=eq(A,'sync.white.clues',[{'text':'引号\'"\\\n{命令};'+str(i)} for i in (1,2,3)],'flow_special_characters_remain_plain_text')
    s.case('flow_escaped_form',c)
    c=setup()+setdata('sync.black.clues',blue)+call('timer/encoding_timeout')
    for name in ('flow.notice1','flow.notice2'):
        c+=drop('timeout',1,name,{'table':101,'round':2,'token':100})+call('timer/drop_notice','@e[tag='+name+',limit=1]')
    c+=s.score('#guess_open','ce',1,'flow_actual_duplicate_timeout_drops_open_once')+s.score('#notice_open','ce',0,'flow_actual_timeout_keeps_active_guess')
    c+=[f'tag {player(1)} remove dc.ui_opened']+drop('guess',1,'flow.guess_after_notice')+['tag @e[tag=flow.guess_after_notice] add dc.guess_drop']+call('input/use_guess',player(1))
    c+=s.score('#guess_open','ce',2,'flow_guess_dye_after_notice_is_usable')
    s.case('flow_actual_timeout_drops',c)
    # 三人无时限的旧流程在另一桌刷新临时storage后，仍按本桌提示记历史。
    c=setup(6)+[f'scoreboard players set {A} dc_sync 0',f'scoreboard players set {A} dc_mode 3',
        f'scoreboard players set {A} dc_round 1',f'scoreboard players set {A} dc_guess1 1',f'scoreboard players set {A} dc_guess2 2',f'scoreboard players set {A} dc_guess3 3']
    c+=setdata('round.white',{'1':red[0],'2':red[1],'3':red[2]})+setdata('sync.black.clues',blue,B)+call('sync/load_clues',B)+call('round/resolve_guess')
    c+=eq(A,'sync_history.white.k1',[{'text':'R1'}],'flow_legacy_round_restores_own_clues')+s.score(A,'dc_we',0,'flow_legacy_round_password_stays_own')
    s.case('flow_legacy_table_cache',c)
    # 所有双队人数与轮次均保持每队一位加密、一位解密，四人队一位轮空。
    for count in range(4,9):
        c=setup()+['kill @e[tag=dc.player]']
        red_n=(count+1)//2
        for n in range(1,count+1):
            team=1 if n<=red_n else 2
            c += [f'execute positioned 8 64 8 summon minecraft:marker run function catan_engine_test:flow_person {{n:{n},team:{team},role:0,encoder:0,size:0,table:101}}',f'scoreboard players set {player(n)} ct_seat {n}']
        c+=call('team/index')
        for round_n in range(1,5):
            c += [f'scoreboard players set {A} dc_round {round_n}']+call('roles/update')
            for team,size in [(1,red_n),(2,count-red_n)]:
                for role,expected in [(1,1),(2,1),(3,int(size>=3)),(0,int(size==4))]:
                    c += ['scoreboard players set #role_count ce 0',f'execute as @e[tag=dc.player,scores={{dc_id=101,dc_team={team},dc_role={role}}}] run scoreboard players add #role_count ce 1']
                    c += s.score('#role_count','ce',expected,f'flow_roles_{count}_{round_n}_{team}_{role}')
        s.case('flow_roles_'+str(count),c)
    c=setup()+[f'scoreboard players set {A} dc_mode 3',f'tag {player(4)} remove dc.player',f'scoreboard players set {player(2)} dc_encoder 0']+call('roles/update')
    c+=s.score(player(1),'dc_role',1,'flow_three_player_encoder')+s.score(player(3),'dc_role',2,'flow_three_player_decoder')+s.score(player(2),'dc_role',3,'flow_three_player_interceptor')
    c+=call('player/toggle_encoder',player(1))+call('player/toggle_encoder',player(3))+call('roles/update')
    c+=s.score(player(1),'dc_role',2,'flow_three_player_encoder_rotates')+s.score(player(3),'dc_role',1,'flow_three_player_decoder_rotates')+s.score(player(2),'dc_role',3,'flow_three_player_interceptor_stays')
    s.case('flow_roles_three',c)
    # 缺失提示不沿用其他桌缓存；笔记恢复也只定位自己的桌。
    c=setup()+setdata('sync.white.clues',red)+setdata('sync.black.clues',blue,B)+call('sync/load_clues')+call('sync/load_clues',B)
    c+=storageeq('decrypto:round','white',{},'flow_missing_clues_clear_shared_cache')
    c+=setdata('sync_history.white.k1',[{'text':'only-A'}])+setdata('sync_history.white.k1',[{'text':'only-B'}],B)
    c+=call('notes/bind',player(1))+s.score('@e[tag=dc.notes_table,limit=1]','dc_id',101,'flow_notes_bind_own_table')
    c+=call('notes/bind',player(5))+s.score('@e[tag=dc.notes_table,limit=1]','dc_id',202,'flow_notes_switch_other_table')
    s.case('flow_cache_isolation',c)
    # Rebuild the schedule after appending to the timer suite.
    for key in s.files:
        if key.startswith('case/'):
            s.files[key]=re.sub(r'^schedule function catan_engine_test:.*\n','',s.files[key],flags=re.M)
    s.finish();s.files['bootstrap']=bootstrap
    return s


def prepare(target):
    timer.prepare(target)
    root=target/'data/decrypto/function'
    for name in ('notes/add_white','notes/add_black'):
        (root/(name+'.mcfunction')).write_text((PACK/'data/decrypto/function'/(name+'.mcfunction')).read_text(encoding='utf8'),encoding='utf8')
    for path in root.rglob('*.mcfunction'):
        lines=[]
        for line in path.read_text(encoding='utf8').splitlines():
            if not any(word in line for word in ('tellraw ','dialog ','playsound ','clear ','give ')):
                line=line.replace('@a[','@e[')
            if path.name=='authorize.mcfunction':line=line.replace('type=minecraft:player,','type=minecraft:marker,')
            lines.append(line)
        path.write_text('\n'.join(lines)+'\n',encoding='utf8')
    for name,counter in [('guess/open','#guess_open'),('timer/show_notice','#notice_open'),('input/give_guess','#given_guess')]:
        path=root/(name+'.mcfunction')
        path.write_text(f'scoreboard players add {counter} ce 1\n'+path.read_text(encoding='utf8'),encoding='utf8')
    # The form/guess dialog builders run unmodified; only title delivery is suppressed.
    # 本套旧状态机断言在换轮边界计数；七秒展示在独立presentation测试逐刻验证。
    p=root/'review/begin.mcfunction'
    p.write_text(p.read_text(encoding='utf8')+'execute unless entity @s[tag=flow.test_review_delay] run function decrypto:review/finish\n',encoding='utf8')


if __name__=='__main__':
    tempfile.tempdir=str(PACK.parents[3]/'resourcepacks')
    raise SystemExit(run(build(),prepare_target=prepare,prefix='.dc-flow-',setup_ticks=300))
