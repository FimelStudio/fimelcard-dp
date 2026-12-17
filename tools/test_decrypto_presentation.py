"""公开历史、电报实体与七秒结算；同时保留原流程的322项回归。"""
import json
import re
import tempfile
from pathlib import Path
import test_decrypto_flow as flow
from test_catan_engine import TABLE as A, OTHER as B, run

def build():
    s=flow.build();bootstrap=s.files['bootstrap']
    def setup():
        c=['kill @e[tag=ce.fixture]','kill @e[tag=dc.telegraph]','kill @e[tag=dc.review_display]',
           'scoreboard players set #rounds ce 0','scoreboard players set #finished ce 0','scoreboard players set #history_open ce 0']
        for who,table in [(A,101),(B,202)]:
            c += [f'execute positioned {8 if table==101 else 40} 64 8 summon minecraft:marker run function catan_engine_test:table {{table:{table}}}',f'tag {who} add dc.controller',f'tag {who} add flow.test_review_delay']
            values=dict(dc_id=table,ct_id=table,ct_state=1,ct_paused=0,dc_state=5,dc_mode=4,dc_sync=1,dc_round=2,dc_form=100,
                        dc_review=0,dc_review_end=0,dc_timer=1200,dc_seconds=60,dc_we=0,dc_be=0,dc_wi=0,dc_bi=0,
                        dc_w1=1,dc_w2=2,dc_w3=3,dc_b1=2,dc_b2=3,dc_b3=4)
            c += [f'scoreboard players set {who} {key} {value}' for key,value in values.items()]
            c += flow.setdata('sync',{'white':{'clues':[{'text':'R'+str(i)} for i in (1,2,3)]},'black':{'clues':[{'text':'B'+str(i)} for i in (1,2,3)]},'answers':{'p5':[1,3,2],'p6':[1,2,3],'p7':[2,4,3],'p8':[4,3,2]}},who)
            c += flow.setdata('note_lines',{side:{str(i):[] for i in range(1,5)} for side in ['white','black']},who)
            c += flow.setdata('keywords',{'white':{'text':'PRIVATE-RED'},'black':{'text':'PRIVATE-BLUE'}},who)
        c += ['execute positioned 8 64 8 summon minecraft:marker run function catan_engine_test:flow_person {n:1,team:1,role:2,encoder:0,size:3,table:101}',
              'execute positioned 40 64 8 summon minecraft:marker run function catan_engine_test:flow_person {n:5,team:2,role:2,encoder:0,size:3,table:202}']
        return c
    def eq(who,path,value,name):
        return ['data modify storage presentation:assert value set value '+json.dumps(value,ensure_ascii=False),
                f'execute store success score #different ce run data modify storage presentation:assert value set from entity {who} data.decrypto.{path}',
                f'execute unless data entity {who} data.decrypto.{path} run scoreboard players set #different ce 1']+s.score('#different','ce',0,name)
    def seq(path,value,name):
        return ['data modify storage presentation:assert value set value '+json.dumps(value,ensure_ascii=False),
                f'execute store success score #different ce run data modify storage presentation:assert value set from storage decrypto:history {path}',
                f'execute unless data storage decrypto:history {path} run scoreboard players set #different ce 1']+s.score('#different','ce',0,name)
    c=setup()+flow.call('table/show_telegrams')+flow.call('table/show_telegrams',B)+flow.call('sync/resolve')
    c+=s.score(A,'dc_review',140,'presentation_review_starts_140')+s.score('#rounds','ce',0,'presentation_no_immediate_next_round')
    for index,value in [(1,'红队 · 正确密码：1-2-3\n'),(2,'红队 · 对手拦截：1-3-2\n'),(3,'红队 · 队友解密：1-2-3\n'),(4,'蓝队 · 正确密码：2-3-4\n'),(5,'蓝队 · 对手拦截：2-4-3\n'),(6,'蓝队 · 队友解密：4-3-2\n')]:
        c+=eq(A,f'review_text[{index}].text',value,'presentation_line_'+str(index))
    for table in (101,202):
        c+=['scoreboard players set #visual_count ce 0',f'execute as @e[tag=dc.telegraph,scores={{dc_id={table}}}] run scoreboard players add #visual_count ce 1']+s.score('#visual_count','ce',1,'presentation_telegrams_'+str(table))
    c+=s.check('entity @e[tag=dc.review_display,scores={dc_id=101}]','presentation_summary_entity')
    c+=flow.call('notes/open_history',flow.player(1))+seq('body[0].contents.text','红队 · 已公开历史提示','presentation_history_red_header')+seq('body[5].contents.text','蓝队 · 已公开历史提示','presentation_history_blue_header')
    c+=seq('body[1].contents.extra[0].text','R1','presentation_history_red_clue')+seq('body[7].contents.extra[0].text','B1','presentation_history_blue_clue')
    c+=flow.setdata('sync_history.white.k1',[{'text':'OTHER'}],B)+flow.call('notes/open_history',flow.player(5))+seq('body[1].contents.extra[0].text','OTHER','presentation_history_binds_own_table')
    c+=flow.call('review/resume')+s.score(A,'dc_review',140,'presentation_reload_keeps_countdown')
    c+=flow.call('review/tick')*139+s.score(A,'dc_review',1,'presentation_waits_139_ticks')+s.score('#rounds','ce',0,'presentation_still_no_next_round')
    c+=flow.call('review/tick')+s.score('#rounds','ce',1,'presentation_advances_on_tick_140')+s.score(B,'dc_review',0,'presentation_other_table_timer_unchanged')
    c+=flow.call('table/clear')+['scoreboard players set #visual_count ce 0','execute as @e[tag=dc.telegraph,scores={dc_id=101}] run scoreboard players add #visual_count ce 1']+s.score('#visual_count','ce',0,'presentation_cleans_only_own_telegrams')
    c+=s.check('entity @e[tag=dc.telegraph,scores={dc_id=202}]','presentation_keeps_other_telegrams')
    c+=['execute store result score #paper_scale ce run data get entity @e[tag=dc.telegraph,scores={dc_id=202},limit=1] transformation.scale[0] 100']+s.score('#paper_scale','ce',60,'presentation_doubled_font_scale')
    c+=flow.call('table/show_telegrams',B)+['data modify storage presentation:assert paper set from storage decrypto:table text']
    c+=s.check('data storage presentation:assert paper[{text:"R1"}]','presentation_single_paper_red_clue')+s.check('data storage presentation:assert paper[{text:"B3"}]','presentation_single_paper_blue_clue')
    c+=['execute store result score #paper_offset ce run data get entity @e[tag=dc.telegraph,scores={dc_id=202},limit=1] transformation.translation[2] 10000']+s.score('#paper_offset','ce','7424..7425','presentation_paper_center_offset')
    s.case('presentation_review',c)
    c=setup()+[f'scoreboard players set {A} dc_mode 3']+flow.call('table/show_telegrams')
    c+=['execute store result score #paper_offset ce run data get entity @e[tag=dc.telegraph,scores={dc_id=101},limit=1] transformation.translation[2] 10000']+s.score('#paper_offset','ce','4049..4050','presentation_single_team_center_offset')
    c+=flow.setdata('sync.white',{})+flow.call('table/show_telegrams')
    c+=s.check('data storage decrypto:table text[{text:"加密超时"}]','presentation_timeout_stays_in_paper_rows')
    s.case('presentation_paper_center',c)
    def note(owner,name):
        return ['summon minecraft:item 25.0 64.0 8.0 '+json.dumps({'Tags':['ce.fixture',name],'PickupDelay':32767,'Item':{'id':'minecraft:book','count':1,'components':{'minecraft:custom_data':{'decrypto':{'tool':'notes'}}}}}),
                f'data modify entity @e[tag={name},limit=1] Thrower set from entity {flow.player(owner)} UUID']
    c=setup()+flow.setdata('sync_history.white.k1',[{'text':'OWN-TABLE'}])+note(1,'presentation.note')
    c+=flow.call('notes/drop','@e[tag=presentation.note,limit=1]')+s.score('#history_open','ce',1,'presentation_q_drop_opens_without_stat_or_range')
    c+=['scoreboard players set #present ce 0','execute if entity @e[tag=presentation.note] run scoreboard players set #present ce 1']+s.score('#present','ce',0,'presentation_own_record_consumed')
    c+=seq('body[1].contents.extra[0].text','OWN-TABLE','presentation_q_drop_uses_owner_table')
    c+=note(1,'presentation.duplicate')+flow.call('notes/drop','@e[tag=presentation.duplicate,limit=1]')+s.score('#history_open','ce',1,'presentation_duplicate_drop_opens_once')
    c+=note(5,'presentation.other')+flow.call('notes/drop','@e[tag=presentation.other,limit=1]')+s.score('#history_open','ce',2,'presentation_other_owner_opens_independently')
    c+=['summon minecraft:item 8.5 64.0 8.5 '+json.dumps({'Tags':['ce.fixture','presentation.orphan'],'PickupDelay':32767,'Item':{'id':'minecraft:book','count':1,'components':{'minecraft:custom_data':{'decrypto':{'tool':'notes'}}}}})]
    c+=flow.call('notes/drop','@e[tag=presentation.orphan,limit=1]')+s.score('#history_open','ce',2,'presentation_orphan_does_not_open')+s.check('entity @e[tag=presentation.orphan]','presentation_orphan_preserved')
    s.case('presentation_record_drop',c)
    c=setup()+note(1,'presentation.fallback')+['tp @e[tag=presentation.fallback,limit=1] 8.5 64.0 8.5']+flow.call('input/find_note_drop',flow.player(1))
    c+=s.score('#history_open','ce',1,'presentation_nearby_drop_fallback_opens_record')
    s.case('presentation_record_fallback',c)
    c=setup()+flow.call('notes/open_history',flow.player(1))+s.score('#history_open','ce',1,'presentation_empty_history_dialog_parses')
    c+=s.check('data storage decrypto:history body[1].contents{text:"1："}','presentation_empty_history_keeps_digit_label')
    s.case('presentation_empty_history',c)
    c=setup()+flow.setdata('sync.answers',{})+flow.call('guess/bind',flow.player(1))+flow.call('guess/render',flow.player(1))
    c+=['data modify storage presentation:assert value set value ""','execute store success score #different ce run data modify storage presentation:assert value set from storage decrypto:guess dialog.body[2].contents.text']+s.score('#different','ce',0,'presentation_clue_row_has_no_numeric_prefix')
    c+=['scoreboard players set #present ce 0','execute if data storage decrypto:guess dialog.body[2].contents.extra[{text:"R1"}] run scoreboard players set #present ce 1']+s.score('#present','ce',1,'presentation_keeps_actual_clue')
    s.case('presentation_guess_rows',c)
    c=setup()+flow.setdata('sync.answers.p5',[-1,-1,-1])+flow.setdata('sync.answers.p8',[0,0,0])+flow.call('review/begin_finish')
    c+=eq(A,'review_text[2].text','红队 · 对手拦截：取消\n','presentation_cancelled_answer_label')+eq(A,'review_text[6].text','蓝队 · 队友解密：未提交\n','presentation_missing_answer_label')
    c+=s.score('#finished','ce',0,'presentation_final_waits')+flow.call('review/tick')*140+s.score('#finished','ce',1,'presentation_final_finishes_after_wait')
    s.case('presentation_final',c)
    c=setup()+['scoreboard players set #instructions ce 0']
    c+=flow.call('prompt/give_tool',flow.player(1))*3+s.score('#instructions','ce',1,'presentation_prompt_reopen_does_not_repeat_instructions')
    c+=flow.call('prompt/give_tool',flow.player(5))+s.score('#instructions','ce',2,'presentation_other_table_has_own_instructions')
    c+=flow.call('prompt/reset_instructions')+flow.call('prompt/give_tool',flow.player(1))+s.score('#instructions','ce',3,'presentation_new_encoding_assignment_notifies_again')
    c+=flow.call('prompt/give_tool',flow.player(5))+s.score('#instructions','ce',3,'presentation_reset_does_not_touch_other_table')
    c+=flow.call('prompt/give_tool',flow.player(1))+s.score('#instructions','ce',3,'presentation_restoring_tool_is_silent')
    c+=['execute positioned 8 64 8 summon minecraft:marker run function catan_engine_test:flow_person {n:2,team:2,role:1,encoder:1,size:3,table:101}']
    c+=flow.call('prompt/give_tool',flow.player(2))+s.score('#instructions','ce',4,'presentation_teammates_notify_independently')
    s.case('presentation_prompt_instructions',c)
    # 直接执行生产tick，防止只测帮助函数而遗漏掉落物入口。
    def timeout_item(name):
        return ['summon minecraft:item 8.5 64.0 8.5 '+json.dumps({'Tags':['ce.fixture',name],'PickupDelay':32767,'Item':{'id':'minecraft:purple_dye','count':1,'components':{'minecraft:custom_data':{'decrypto':{'tool':'timeout','round':2,'table':101,'token':100}}}}}),
                f'data modify entity @e[tag={name},limit=1] Thrower set from entity {flow.player(1)} UUID']
    c=setup()+['scoreboard objectives add ct_ctx dummy','scoreboard players set #version ct_ctx 1','scoreboard players set #clock dc_ctx 0','scoreboard players set #notice_open ce 0','scoreboard players set #guess_open ce 0',f'scoreboard players set {A} dc_timer 0',f'scoreboard players set {B} dc_timer 0']
    c+=timeout_item('presentation.timeout')+flow.call('tick')+s.score('#notice_open','ce',1,'presentation_tick_handles_timeout_dye')
    c+=['scoreboard players set #remaining ce 0','execute if entity @e[tag=presentation.timeout] run scoreboard players set #remaining ce 1']+s.score('#remaining','ce',0,'presentation_tick_timeout_consumed')
    s.case('presentation_timeout_tick',c)
    c=setup()+flow.setdata('sync.answers',{})+['scoreboard players set #guess_open ce 0','scoreboard players set #notice_open ce 0']
    c+=timeout_item('presentation.active_timeout')+flow.call('timer/drop_notice','@e[tag=presentation.active_timeout,limit=1]')
    c+=s.score('#guess_open','ce',1,'presentation_timeout_prefers_active_guess')
    c+=note(1,'presentation.record_after_guess')+flow.call('notes/drop','@e[tag=presentation.record_after_guess,limit=1]')
    c+=s.score('#history_open','ce',0,'presentation_record_cannot_cover_same_tick_guess')
    c+=['summon minecraft:item 8.5 64.0 8.5 '+json.dumps({'Tags':['ce.fixture','presentation.duplicate_guess','dc.guess_drop'],'PickupDelay':32767,'Item':{'id':'minecraft:purple_dye','count':1,'components':{'minecraft:custom_data':{'decrypto':{'tool':'guess'}}}}}), f'data modify entity @e[tag=presentation.duplicate_guess,limit=1] Thrower set from entity {flow.player(1)} UUID']
    c+=flow.call('input/use_guess',flow.player(1))+s.score('#guess_open','ce',1,'presentation_timeout_and_guess_open_once')
    c+=[f'tag {flow.player(1)} remove dc.ui_opened',f'tag {flow.player(1)} remove dc.note_opened']+note(1,'presentation.record_next_tick')+flow.call('notes/drop','@e[tag=presentation.record_next_tick,limit=1]')
    c+=s.score('#history_open','ce',1,'presentation_record_available_next_tick')
    c+=['scoreboard players set #guess_window ce 0',f'execute if entity @e[tag=flow.p1,tag=dc.ui_guess] run scoreboard players set #guess_window ce 1']+s.score('#guess_window','ce',0,'presentation_record_replaces_guess_window_flag')
    s.case('presentation_window_priority',c)
    c=setup()+flow.setdata('sync.answers',{})+[f'scoreboard players set {A} dc_review 140']+flow.call('guess/bind',flow.player(1))+s.score('#guess_phase','dc_ctx',0,'presentation_review_blocks_guess_entry')
    c+=[f'scoreboard players set {A} dc_sync 0',f'scoreboard players set {A} dc_state 8',f'scoreboard players set {A} dc_guess1 4',f'scoreboard players set {A} dc_guess2 4',f'scoreboard players set {A} dc_guess3 4']+flow.call('round/resolve_guess')*2
    c+=s.score(A,'dc_be',0,'presentation_review_cannot_double_score_legacy')
    s.case('presentation_review_input_guard',c)
    c=setup()+flow.setdata('sync.answers',{})+flow.setdata('sync.white.clues',[])+flow.call('guess/bind',flow.player(1))+flow.call('guess/open',flow.player(1))
    c+=s.check('entity @e[tag=flow.p1,tag=dc.ui_guess]','presentation_missing_clues_dialog_still_parses')
    s.case('presentation_missing_clues',c)
    for sync in (0,1):
        c=setup()+['scoreboard players set #confirmations ce 0',f'scoreboard players set {A} dc_state 2',f'scoreboard players set {A} dc_sync {sync}',f'scoreboard players set {A} dc_input 1',f'scoreboard players set {flow.player(1)} dc_encoder 1',f'scoreboard players set {flow.player(1)} dc_role 1']
        c+=flow.setdata('sync',{'white':{},'black':{},'answers':{}})+flow.call('prompt/open',flow.player(1))
        c+=s.check('entity @e[tag=flow.p1,tag=dc.ui_opened]','presentation_special_form_parses_'+str(sync))
        c+=['data modify storage decrypto:form incoming set value '+json.dumps({'a':'引号\'"\\与换行\n甲','b':'提示乙','c':'提示丙','t':101,'n':0},ensure_ascii=False),f'data modify storage decrypto:form incoming.n set from storage decrypto:form token']+flow.call('prompt/receive',flow.player(1))
        c+=s.score('#confirmations','ce',1,'presentation_single_submission_confirmation_'+str(sync))
        c+=flow.call('prompt/receive',flow.player(1))+s.score('#confirmations','ce',1,'presentation_duplicate_submission_has_no_confirmation_'+str(sync))
        s.case('presentation_submission_chat_'+str(sync),c)
    for name in s.files:
        if name.startswith('case/'):s.files[name]=re.sub(r'^schedule function catan_engine_test:.*\n','',s.files[name],flags=re.M)
    s.finish();s.files['bootstrap']=bootstrap
    return s

def prepare(target):
    flow.prepare(target)
    for name,key in [('prompt/receive','prompt.receive.text_001'),('input/accept_book','input.accept_book.text_001'),('sync/save_clues','sync.save_clues.text_001')]:
        p=target/('data/decrypto/function/'+name+'.mcfunction');lines=[]
        for line in p.read_text(encoding='utf8').splitlines():
            if 'tellraw ' in line and key in line:lines.append(line[:line.index('tellraw ')]+'scoreboard players add #confirmations ce 1')
            lines.append(line)
        p.write_text('\n'.join(lines)+'\n',encoding='utf8')
    path=target/'data/decrypto/function/prompt/instructions.mcfunction'
    t=path.read_text(encoding='utf8').replace('tellraw @s ','scoreboard players add #instructions ce 1\ntellraw @s ')
    path.write_text(t,encoding='utf8')
    path=target/'data/decrypto/function/notes/history_dialog.mcfunction'
    path.write_text('scoreboard players add #history_open ce 1\n'+path.read_text(encoding='utf8'),encoding='utf8')

if __name__=='__main__':
    tempfile.tempdir=str(flow.PACK.parents[3]/'resourcepacks')
    raise SystemExit(run(build(),prepare_target=prepare,prefix='.dc-presentation-',setup_ticks=400))
