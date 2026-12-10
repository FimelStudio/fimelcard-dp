"""在隔离的原版 26.2 GameTest 中解析全部命令并运行真实牌区／响应流程。

不会启动用户存档；临时世界、日志与报告保留在系统临时目录。
"""
from pathlib import Path
import argparse,json,re,shutil,subprocess,tempfile,time
from sanguosha_codegen import PACK,FRAME,js,INSPECT_PANEL_WIDTH,INSPECT_PADDING_BASE,INSPECT_TEXT_COLUMNS
from sanguosha_catalog import deck,SKILLS,HEROES


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--minecraft-root',type=Path,default=Path('D:/PCL2/MinecraftPcl'))
    parser.add_argument('--version',default='26.2-Fabric_0.19.3')
    parser.add_argument('--java',type=Path,default=Path.home()/'AppData/Roaming/.minecraft/runtime/java-runtime-epsilon/bin/java.exe')
    parser.add_argument('--reuse',type=Path,help='Reuse a completed temporary fixture; refresh Sanguosha and common integration namespaces.')
    parser.add_argument('--timeout',type=int,default=360,help='Allow cold JVM/datapack loading before native assertions run.')
    args=parser.parse_args()
    function_root=PACK/'data/sanguosha/function'
    macro_names={p.relative_to(function_root).with_suffix('').as_posix()
                 for p in function_root.rglob('*.mcfunction')
                 if any(line.startswith('$') for line in p.read_text(encoding='utf8').splitlines())}
    for path in function_root.rglob('*.mcfunction'):
        for line in path.read_text(encoding='utf8').splitlines():
            call=re.search(r'\bfunction sanguosha:([a-z0-9_/]+)\s*$',line)
            assert not call or call[1] not in macro_names,f'Macro called without arguments: {path}: {line}'
    output=args.reuse.resolve() if args.reuse else Path(tempfile.mkdtemp(prefix='fimel-sgs-native-'))
    if args.reuse and (not output.name.startswith('fimel-sgs-native-') or not (output/'result.json').is_file()):
        raise ValueError('Only this test runner’s completed temporary fixtures may be reused.')
    target=output/'packs/fimel_cards'
    print(f'Preparing native fixture: {output}',flush=True)
    if args.reuse:
        for namespace in ('sanguosha','sgs_test','cardtable','minecraft'):
            disposable=(target/'data'/namespace).resolve()
            if not disposable.is_relative_to(output):raise ValueError('Fixture escaped its temporary directory')
            if disposable.exists():shutil.rmtree(disposable)
            source=PACK/'data'/namespace
            if source.exists():shutil.copytree(source,disposable)
    else:shutil.copytree(PACK/'data',target/'data')
    shutil.copy2(PACK/'pack.mcmeta',target/'pack.mcmeta')
    expected=[]
    def write(name,body):
        p=target/'data/sgs_test'/name;p.parent.mkdir(parents=True,exist_ok=True)
        p.write_text('\n'.join(body)+'\n' if isinstance(body,list) else body,encoding='utf8')
    def check(condition,name):
        expected.append(name)
        return [f'execute if {condition} run say SGS_PASS {name}',f'execute unless {condition} run say SGS_FAIL {name}']
    C='@e[tag=sgs.current,limit=1]';A='@e[tag=sgs.fixture_a,limit=1]';T='@e[tag=sgs.fixture_t,limit=1]'
    code=['function sanguosha:system/load',
        'summon minecraft:marker 0 80 0 {Tags:["sgs.fixture_c","sgs.controller"],data:{sgs:{deck:[],discard:[],processing:[],queue:[],suspended:{},attacks:{}}}}',
        'summon minecraft:marker 0 80 -1 {Tags:["sgs.fixture_a","sgs.part"],data:{sgs:{name:{text:"A"},profile:{id:[I;0,0,0,1]},hand:[],equipment:{},judges:[],hero:{},used:[]}}}',
        'summon minecraft:marker 0 80 1 {Tags:["sgs.fixture_t","sgs.part"],data:{sgs:{name:{text:"T"},profile:{id:[I;0,0,0,2]},hand:[],equipment:{},judges:[],hero:{},used:[]}}}',
        'scoreboard players set @e[tag=sgs.fixture_c,limit=1] ct_id 9876',
        f'scoreboard players set {A} ct_id 9876',f'scoreboard players set {T} ct_id 9876',
        f'scoreboard players set {A} sgs_table 9876',f'scoreboard players set {T} sgs_table 9876',
        f'scoreboard players set {A} sgs_seat 1',f'scoreboard players set {T} sgs_seat 5',
        f'scoreboard players set {A} sgs_order 0',f'scoreboard players set {T} sgs_order 1',
        f'execute as {A} run function sanguosha:player/part_init',f'execute as {T} run function sanguosha:player/part_init',
        'execute as @e[tag=sgs.fixture_c,limit=1] run function sanguosha:system/context',
        f'scoreboard players set {C} ct_capacity 8',f'scoreboard players set {C} sgs_state 2',f'scoreboard players set {C} sgs_count 2',
        f'scoreboard players set {C} sgs_mode 1',f'scoreboard players set {C} sgs_phase 4',
        f'scoreboard players set {C} sgs_turn 1',f'scoreboard players set {C} sgs_wait 0',
        f'scoreboard players set {C} sgs_epoch 1',f'scoreboard players set {C} sgs_seq 0',
        f'scoreboard players set {A} sgs_hp 4',f'scoreboard players set {A} sgs_maxhp 4',
        f'scoreboard players set {T} sgs_hp 4',f'scoreboard players set {T} sgs_maxhp 4',
        f'data modify entity {C} data.sgs.deck set from storage sanguosha:catalog cards',
        f'execute as {A} run function sanguosha:deck/draw {{n:40}}',
        f'execute store result score #n sgs_ctx run data get entity {A} data.sgs.hand',
    ]
    code+=check('score #n sgs_ctx matches 40','hand_over_36')
    code += [f'execute store result score #n sgs_ctx run data get entity {C} data.sgs.deck']
    code+=check('score #n sgs_ctx matches 120','draw_deck_count')
    code += [f'execute as {A} run function sanguosha:card/commit {{id:1}}']
    code+=check(f'data entity {C} data.sgs.processing[{{id:1}}]','commit_processing')
    code += [f'execute as {A} run function sanguosha:card/discard {{id:999}}',f'execute store result score #n sgs_ctx run data get entity {A} data.sgs.hand']
    code+=check('score #n sgs_ctx matches 39','invalid_cost_preserves_hand')
    code += ['function sanguosha:card/cleanup {card:1}']
    code+=check(f'data entity {C} data.sgs.discard[{{id:1}}]','cleanup_to_discard')
    code += [f'execute store result score #conserved sgs_ctx run data get entity {C} data.sgs.deck',
             f'execute store result score #zone sgs_ctx run data get entity {A} data.sgs.hand',
             'scoreboard players operation #conserved sgs_ctx += #zone sgs_ctx',
             f'execute store result score #zone sgs_ctx run data get entity {C} data.sgs.discard',
             'scoreboard players operation #conserved sgs_ctx += #zone sgs_ctx']
    code+=check('score #conserved sgs_ctx matches 160','physical_cards_conserved')
    frame=dict(FRAME,actor=1,source=1,target=5,card=2,kind=1,amount=1,red=1)
    code+=['data modify storage sanguosha:runtime frame set value '+js(frame),'function sanguosha:queue/context with storage sanguosha:runtime frame',
           'function sanguosha:rules/distance']
    code+=check('score #distance sgs_ctx matches 1','distance_skips_empty_seats')
    code+=[f'data modify entity {T} data.sgs.equipment.defhorse set value {{id:157,key:"hualiu"}}','function sanguosha:rules/distance']
    code+=check('score #distance sgs_ctx matches 2','defensive_horse_distance')
    code+=[f'scoreboard players set {A} sgs_hero 13','function sanguosha:rules/distance']
    code+=check('score #distance sgs_ctx matches 1','machao_distance')
    code+=[f'scoreboard players set {A} sgs_hero 0',f'data modify entity {T} data.sgs.equipment set value {{}}',
           'function sanguosha:slash/start with storage sanguosha:runtime frame',*['function sanguosha:queue/step']*5]
    code+=check(f'score {C} sgs_wait matches 1','slash_opens_response')
    code+=check(f'data entity {C} data.sgs.prompt{{actor:5,need:1,prompt_kind:"jink"}}','slash_correct_responder')
    jinks=[c for c in deck() if c['key']=='jink' and c['id']>108][:2]
    code+=[f'data modify entity {T} data.sgs.hand set value '+js(jinks),
           'data modify storage sanguosha:runtime response set value '+js(dict(jinks[0],zone='hand')),
           'function sanguosha:response/card',*['function sanguosha:queue/step']*4]
    code+=check(f'score {C} sgs_wait matches 0','jink_resolves_response')
    code+=check(f'score {T} sgs_hp matches 4','jink_prevents_damage')
    code+=check(f'data entity {C} data.sgs.discard[{{id:{jinks[0]["id"]}}}]','jink_cost_from_responder')
    # Actual second attack, declined response -> health changes.
    code+=['data modify storage sanguosha:runtime frame set value '+js(dict(frame,amount=2)),
           'function sanguosha:queue/context with storage sanguosha:runtime frame','function sanguosha:slash/start with storage sanguosha:runtime frame',
           *['function sanguosha:queue/step']*4,'function sanguosha:prompt/pass',*['function sanguosha:queue/step']*7]
    code+=check(f'score {T} sgs_hp matches 2','wine_damage_survives_response')
    # A 2-Jink response must resume with the original actor and remaining need.
    code+=[f'scoreboard players set {A} sgs_hero 24',f'data modify entity {T} data.sgs.hand set value '+js(jinks),
           'data modify storage sanguosha:runtime frame set value '+js(frame),
           'function sanguosha:queue/context with storage sanguosha:runtime frame','function sanguosha:slash/start with storage sanguosha:runtime frame',
           *['function sanguosha:queue/step']*4,
           'data modify storage sanguosha:runtime response set value '+js(dict(jinks[0],zone='hand')),
           'function sanguosha:response/card',*['function sanguosha:queue/step']*5]
    code+=check(f'data entity {C} data.sgs.prompt{{actor:5,need:1,prompt_kind:"jink"}}','wushuang_resume_remaining_jink')
    code+=['data modify storage sanguosha:runtime response set value '+js(dict(jinks[1],zone='hand')),
           'function sanguosha:response/card',*['function sanguosha:queue/step']*4]
    code+=check(f'score {T} sgs_hp matches 2','wushuang_two_jinks_prevent_damage')
    code+=check(f'score {C} sgs_wait matches 0','wushuang_finishes')
    # Identity privacy is tested through the real HUD row renderer.
    code+=[f'scoreboard players set {C} sgs_mode 0',f'scoreboard players set {T} sgs_role 4',
           'scoreboard players set #viewer_seat sgs_ctx 1','scoreboard players set #viewer_team sgs_ctx 0',
           'scoreboard players set #hud_offset sgs_ctx 1','scoreboard players set #hud_left sgs_ctx 0','scoreboard players set #hud_right sgs_ctx 0',
           'data modify storage fimel_title:io panel_buffer set value []','data modify storage fimel_title:io text_buffer set value []','data modify storage fimel_title:io neg_text_buffer set value []',
           f'execute as {T} run function sanguosha:hud/row']
    code+=check('data storage sanguosha:hud header.extra[{text:"?"}]','opponent_identity_not_sent')
    code+=[f'scoreboard players set {T} sgs_alive 0',f'execute as {T} run function sanguosha:hud/row']
    code+=check('data storage sanguosha:hud header.extra[{text:"内奸"}]','dead_identity_revealed')
    # Inspection reserves sixteen 9px rows and draws real image glyphs instead
    # of relying on the native fixed-size inventory icon in an item body.
    code+=['data modify storage sanguosha:ui dialog set value {body:[]}',
           'function sanguosha:inspect/hero_image {key:"caocao",name:"曹操",hp:4}']
    inspect_name={'text':'曹操'+chr(INSPECT_PADDING_BASE+INSPECT_TEXT_COLUMNS-2),'font':'card:sanguosha/inspect_text','bold':False}
    code+=check('data storage sanguosha:ui dialog.body['+js({'type':'minecraft:plain_message','width':INSPECT_PANEL_WIDTH,'contents':{'extra':[{'font':'card:sanguosha/inspect'},inspect_name]}})+']','inspection_left_image_right_text')
    # The current user's requested tabletop history uses public snapshots only.
    code+=['data modify storage sanguosha:runtime frame set value '+js(dict(frame,skill='wusheng')),
           'function sanguosha:queue/context with storage sanguosha:runtime frame','function sanguosha:history/action']
    code+=check(f'data entity {A} data.sgs.last_play{{kind:1,public_label:"武圣 → 杀",cards:[{{id:2}}]}}','converted_card_history_label')
    code+=['data modify storage sanguosha:runtime frame set value '+js(dict(frame,card=0,materials=[{'id':3,'zone':'hand'},{'id':4,'zone':'hand'}])),
           'function sanguosha:history/action']
    code+=check(f'data entity {A} data.sgs.last_play.cards[{{id:3}}]','virtual_slash_first_material')
    code+=check(f'data entity {A} data.sgs.last_play.cards[{{id:4}}]','virtual_slash_second_material')
    # Build the real private hand grid and the own-hero skill text, not only a
    # false-condition parse copy: catches missing nested macro parameters.
    code += [f'data modify entity {A} data.sgs.hero set from storage sanguosha:catalog heroes[{{id:8}}]',
             f'tag @e[tag=sgs.actor] remove sgs.actor',f'tag {A} add sgs.actor',
             f'execute as {A} run function sanguosha:ui/nonce',
             f'execute as {A} run function sanguosha:ui/skills']
    code+=check('data storage sanguosha:ui dialog.body[{contents:{click_event:{action:"run_command"}}}]','own_hero_clickable_skill_text')
    code+=check(f'data entity {A} data.sgs.allowed[{{code:{300+SKILLS["rende"]["id"]}}}]','own_hero_skill_capability_registered')
    code += [f'execute as {A} run function sanguosha:ui/hand']
    code+=check('data storage sanguosha:ui grid.extra[{click_event:{action:"run_command"}}]','full_hand_grid_has_click_targets')
    code+=check(f'data entity {A} data.sgs.allowed[{{code:102}}]','full_hand_grid_keeps_physical_ids')
    # Identity setup is exercised with eight real participants: role assignment
    # precedes the lord's offer, then selection follows the living seat order.
    for seat in (2,3,4,6,7,8):
        participant=f'@e[tag=sgs.fixture_seat_{seat},limit=1]'
        code += [f'summon minecraft:marker {seat} 80 0 '+js({'Tags':['sgs.part',f'sgs.fixture_seat_{seat}'],'data':{'sgs':{'name':{'text':f'P{seat}'},'hero':{},'hand':[],'equipment':{},'judges':[],'used':[]}}}),
                 f'scoreboard players set {participant} ct_id 9876',f'scoreboard players set {participant} sgs_table 9876',
                 f'scoreboard players set {participant} sgs_seat {seat}',f'scoreboard players set {participant} sgs_order {seat-1}',
                 f'execute as {participant} run function sanguosha:player/part_init']
    code += [f'scoreboard players set {T} sgs_order 4',
             f'execute as {A} run function sanguosha:player/part_init',f'execute as {T} run function sanguosha:player/part_init',
             'execute as @e[tag=sgs.fixture_c,limit=1] run function sanguosha:system/context',
             f'scoreboard players set {C} sgs_count 8',f'scoreboard players set {C} sgs_mode 0',
             'execute as @e[tag=sgs.board] run data modify entity @s data.sgs.hand set value []',
             'execute as @e[tag=sgs.board] run data modify entity @s data.sgs.equipment set value {}',
             f'data modify entity {C} data.sgs.queue set value []',
             f'data modify entity {C} data.sgs.hero_pool set from storage sanguosha:catalog heroes',
             f'execute as {C} run function sanguosha:setup/identities',
             'scoreboard players set #roles_assigned sgs_ctx 0',
             'execute as @e[tag=sgs.board,scores={sgs_role=1..4}] run scoreboard players add #roles_assigned sgs_ctx 1',
             f'scoreboard players operation #lord_seat sgs_ctx = {C} sgs_turn',
             'execute as @e[tag=sgs.board,scores={sgs_role=1}] run scoreboard players operation #lord_order sgs_ctx = @s sgs_order',
             'function sanguosha:setup/hero_next']
    code+=check('score #roles_assigned sgs_ctx matches 8','identities_assigned_before_hero_choice')
    code+=check(f'score {C} sgs_need = #lord_seat sgs_ctx','identity_lord_selects_first')
    code+=[f'execute store result score #choices sgs_ctx run data get entity {C} data.sgs.prompt.choices']
    code+=check('score #choices sgs_ctx matches 5','lord_has_five_hero_choices')
    for hero_id in (1,8,15):
        code+=check(f'data entity {C} data.sgs.prompt.choices[{{id:{hero_id}}}]',f'lord_choice_includes_standard_lord_{hero_id}')
    code += [f'execute as @e[tag=sgs.actor,limit=1] run function sanguosha:ui/nonce',
             f'data modify storage sanguosha:runtime frame set from entity {C} data.sgs.prompt',
             'function sanguosha:ui/prompt_hero',
             'execute store result score #hero_fragments sgs_ctx run data get storage sanguosha:ui grid.extra']
    code+=check('score #hero_fragments sgs_ctx matches 48','hero_portraits_have_eight_clickable_rows')
    hover={'hover_event':{'value':{'text':'刘备','extra':[{'text':'\n【仁德】'+SKILLS['rende']['description']}]}}}
    code+=check('data storage sanguosha:ui grid.extra['+js(hover)+']','hero_hover_contains_full_skill_description')
    code+=check('data entity @e[tag=sgs.actor,limit=1] data.sgs.allowed[{code:701}]','hero_grid_registers_choice_capability')
    code += [f'data modify entity {C} data.sgs.prompt.offered_card set value 1','function sanguosha:prompt/accept',
             'scoreboard players operation #expected_next_order sgs_ctx = #lord_order sgs_ctx',
             'scoreboard players add #expected_next_order sgs_ctx 1',
             f'scoreboard players operation #expected_next_order sgs_ctx %= {C} sgs_count',
             'execute as @e[tag=sgs.board] if score @s sgs_order = #expected_next_order sgs_ctx run scoreboard players operation #expected_next_seat sgs_ctx = @s sgs_seat']
    code+=check(f'score {C} sgs_need = #expected_next_seat sgs_ctx','identity_next_player_follows_lord')
    code += ['execute as @e[tag=sgs.actor,limit=1] run function sanguosha:hud/row']
    code+=check('data storage sanguosha:hud header.extra[{text:" ◀"}]','hero_choice_arrow_follows_current_chooser')
    code += ['execute as @e[tag=sgs.board] if score @s sgs_seat = #lord_seat sgs_ctx run function sanguosha:hud/row',
             'execute store success score #lord_arrow sgs_ctx run data get storage sanguosha:hud header.extra[{text:" ◀"}]']
    code+=check('score #lord_arrow sgs_ctx matches 0','lord_arrow_clears_after_choosing')
    code+=check(f'data entity {C} data.sgs.hero_pool[{{id:8}}]','unchosen_hero_returns_to_pool')
    code+=check(f'data entity {C} data.sgs.prompt{{prompt_kind:"hero"}}','next_player_keeps_selection_prompt')
    code+=[f'execute store result score #choices sgs_ctx run data get entity {C} data.sgs.prompt.choices']
    code+=check('score #choices sgs_ctx matches 3','other_players_choose_from_three')
    code+=[f'execute store success score #duplicate sgs_ctx run data get entity {C} data.sgs.prompt.choices[{{id:1}}]']
    code+=check('score #duplicate sgs_ctx matches 0','duplicate_hero_not_offered')
    for _ in range(7):
        code += [f'data modify entity {C} data.sgs.prompt.offered_card set from entity {C} data.sgs.prompt.choices[0].id',
                 'function sanguosha:prompt/accept']
    code += ['scoreboard players set #chosen_count sgs_ctx 0',
             'execute as @e[tag=sgs.board,scores={sgs_chosen=1}] run scoreboard players add #chosen_count sgs_ctx 1']
    code+=check('score #chosen_count sgs_ctx matches 8','all_players_choose_before_initial_deal')
    code+=check(f'data entity {C} data.sgs.queue[{{fn:"sanguosha:turn/begin"}}]','selected_heroes_schedule_first_turn')
    # Free choice keeps lord-first order while offering the whole unused pool.
    code += [f'scoreboard players set {C} sgs_heromode 1',
             f'scoreboard players set {C} sgs_setup 1',f'scoreboard players set {C} sgs_phase 0',
             'execute as @e[tag=sgs.board] run function sanguosha:player/part_init',
             f'data modify entity {C} data.sgs.queue set value []',
             f'data modify entity {C} data.sgs.hero_pool set from storage sanguosha:catalog heroes',
             f'execute as {C} run function sanguosha:setup/identities',
             f'scoreboard players operation #lord_seat sgs_ctx = {C} sgs_turn',
             'function sanguosha:setup/hero_next',
             f'execute store result score #choices sgs_ctx run data get entity {C} data.sgs.prompt.choices']
    code+=check(f'score #choices sgs_ctx matches {len(HEROES)}','free_identity_offers_all_generals')
    code+=check(f'score {C} sgs_need = #lord_seat sgs_ctx','free_identity_lord_still_selects_first')
    code += ['execute as @e[tag=sgs.actor,limit=1] run function sanguosha:ui/nonce',
             f'data modify storage sanguosha:runtime frame set from entity {C} data.sgs.prompt',
             'function sanguosha:ui/prompt_hero',
             'execute store result score #hero_fragments sgs_ctx run data get storage sanguosha:ui grid.extra']
    code+=check(f'score #hero_fragments sgs_ctx matches {(len(HEROES)+(len(HEROES)+5)//6)*8}','free_grid_renders_all_portraits')
    for index,hero_id in ((7,26),(11,38),(12,8),(25,15),(37,23)):
        code += [f'execute store result score #hero_order_check sgs_ctx run data get storage sanguosha:ui heroes[{index}].id']
        code+=check(f'score #hero_order_check sgs_ctx matches {hero_id}',f'hero_display_kingdom_order_{index}')
    code+=check('data entity @e[tag=sgs.actor,limit=1] data.sgs.allowed[{code:'+str(700+len(HEROES))+'}]','free_grid_last_hero_clickable')
    code += [f'data modify entity {C} data.sgs.prompt.offered_card set value 25','function sanguosha:prompt/accept',
             f'execute store result score #choices sgs_ctx run data get entity {C} data.sgs.prompt.choices']
    code+=check(f'score #choices sgs_ctx matches {len(HEROES)-1}','free_next_player_sees_remaining_generals')
    code += ['function sanguosha:ui/hero_submit {id:25}',
             f'execute store success score #duplicate sgs_ctx run data get entity {C} data.sgs.prompt.choices[{{id:25}}]']
    code+=check('score #duplicate sgs_ctx matches 0','free_selected_hero_cannot_be_selected_again')
    for _ in range(7):
        code += [f'data modify entity {C} data.sgs.prompt.offered_card set from entity {C} data.sgs.prompt.choices[0].id','function sanguosha:prompt/accept']
    code += [f'execute store result score #choices sgs_ctx run data get entity {C} data.sgs.hero_pool',f'scoreboard players set {C} sgs_heromode 0']
    code+=check(f'score #choices sgs_ctx matches {len(HEROES)-8}','free_identity_eight_unique_heroes_leave_remaining')
    # An active Jijiang uses the helper's actual elemental Slash. Keeping it
    # out of the discard pile until resolution also lets Jianxiong recover it.
    helper='@e[tag=sgs.fixture_seat_2,limit=1]'
    thunder=next(card for card in deck() if card['kind']==6)
    jijiang=dict(FRAME,actor=1,source=1,target=5,lord=1,help_cursor=0,help_kind='slash',help_kingdom='shu')
    code += ['scoreboard players set @e[tag=sgs.board] sgs_alive 0',
             *[f'scoreboard players set {part} sgs_alive 1' for part in (A,T,helper)],
             f'scoreboard players set {A} sgs_hero 8',f'scoreboard players set {A} sgs_role 1',
             f'scoreboard players set {helper} sgs_hero 0',
             f'data modify entity {helper} data.sgs.kingdom set value {{key:"shu"}}',
             f'data modify entity {T} data.sgs.kingdom set value {{key:"qun"}}',
             f'data modify entity {helper} data.sgs.hand set value []',
             f'data modify entity {helper} data.sgs.hand append from storage sanguosha:catalog cards[{{id:{thunder["id"]}}}]',
             f'data modify entity {C} data.sgs.queue set value []',f'data modify entity {C} data.sgs.processing set value []',
             f'scoreboard players set {C} sgs_wait 0',f'scoreboard players set {C} sgs_phase 4',
             f'scoreboard players set {C} sgs_turn 1',
             'data modify storage sanguosha:runtime frame set value '+js(jijiang),
             'function sanguosha:queue/context with storage sanguosha:runtime frame',
             'function sanguosha:lord/seek with storage sanguosha:runtime frame','function sanguosha:queue/step',
             f'data modify storage sanguosha:runtime response set from entity {helper} data.sgs.hand[0]',
             'data modify storage sanguosha:runtime response.zone set value "hand"',
             'function sanguosha:response/card']
    code+=check(f'data entity {C} data.sgs.processing[{{id:{thunder["id"]}}}]','jijiang_keeps_physical_card_in_processing')
    code+=check(f'data entity {C} data.sgs.queue[{{fn:"sanguosha:action/resolve",actor:1,source:1,kind:6,element:"thunder"}}]','jijiang_preserves_element_and_lord_source')
    code += [f'execute store result score #helper_hand sgs_ctx run data get entity {helper} data.sgs.hand']
    code+=check('score #helper_hand sgs_ctx matches 0','jijiang_charges_the_helper_once')
    # Dying during one's own turn must schedule a successor after the current
    # resolution; the dead actor cannot strand the match in a play phase.
    code += [f'data modify entity {C} data.sgs.queue set value []',
             'data modify storage sanguosha:runtime frame set value '+js(dict(FRAME,target=1)),
             'function sanguosha:turn/dead_advance with storage sanguosha:runtime frame',
             'function sanguosha:turn/dead_advance with storage sanguosha:runtime frame',
             f'execute store result score #next_tasks sgs_ctx run data get entity {C} data.sgs.queue']
    code+=check('score #next_tasks sgs_ctx matches 1','own_turn_death_schedules_successor_once')
    code+=check(f'score {C} sgs_phase matches 6','own_turn_death_exits_play_phase')
    # Iron Chain opens an explicit 0/1/2-target choice before paying its cost.
    chain=next(card for card in deck() if card['key']=='iron_chain')
    def reset_action(hero=0):
        return [f'data modify entity {C} data.sgs.queue set value []',
                f'data modify entity {C} data.sgs.processing set value []',
                f'data modify entity {C} data.sgs.suspended set value {{}}',
                f'data remove entity {C} data.sgs.prompt',
                f'scoreboard players set {C} sgs_wait 0',f'scoreboard players set {C} sgs_state 2',
                f'scoreboard players set {C} sgs_phase 4',f'scoreboard players set {C} sgs_turn 1',
                f'scoreboard players set {A} sgs_hero {hero}',
                *[f'data modify entity {part} data.sgs.hand set value []' for part in (A,T,helper)],
                *[f'data modify entity {part} data.sgs.equipment set value {{}}' for part in (A,T,helper)],
                *[f'scoreboard players set {part} sgs_chain 0' for part in (A,T,helper)],
                *[f'scoreboard players set {part} sgs_maxhp 4' for part in (A,T,helper)],
                *[f'scoreboard players set {part} sgs_alive 1' for part in (A,T,helper)],
                *[f'scoreboard players set {part} sgs_hero 0' for part in (T,helper)]]
    chain_frame=dict(FRAME,actor=1,source=1,kind=18,card=chain['id'])
    code+=reset_action()+[
        f'data modify entity {A} data.sgs.hand append from storage sanguosha:catalog cards[{{id:{chain["id"]}}}]',
        'data modify storage sanguosha:runtime frame set value '+js(chain_frame),
        'function sanguosha:queue/context with storage sanguosha:runtime frame',
        'function sanguosha:trick/chain_selection']
    code+=check(f'data entity {C} data.sgs.prompt{{skill:"iron_chain",prompt_kind:"skill_select"}}','iron_chain_opens_target_choice')
    code+=check(f'data entity {A} data.sgs.hand[{{id:{chain["id"]}}}]','iron_chain_does_not_pay_before_confirmation')
    code += [f'data modify entity {C} data.sgs.prompt.targets set value [1,5]',
             'function sanguosha:prompt/accept',*['function sanguosha:queue/step']*28]
    code+=check(f'score {A} sgs_chain matches 1','iron_chain_can_target_self')
    code+=check(f'score {T} sgs_chain matches 1','iron_chain_resolves_second_target')
    code+=check(f'data entity {C} data.sgs.discard[{{id:{chain["id"]}}}]','iron_chain_cleans_up_physical_card')
    code+=reset_action(14)+[
        f'data modify entity {A} data.sgs.hand append from storage sanguosha:catalog cards[{{id:{chain["id"]}}}]',
        'data modify storage sanguosha:runtime frame set value '+js(chain_frame),
        'function sanguosha:queue/context with storage sanguosha:runtime frame',
        'function sanguosha:trick/chain_selection','function sanguosha:prompt/accept',
        *['function sanguosha:queue/step']*12,
        f'execute store result score #chain_draw sgs_ctx run data get entity {A} data.sgs.hand']
    code+=check('score #chain_draw sgs_ctx matches 1','iron_chain_recast_draws_exactly_one')
    code+=check(f'score {C} sgs_wait matches 0','iron_chain_recast_does_not_trigger_jizhi')
    # Yiji may split its two new cards between different recipients. Old hand
    # cards must never become selectable just because another gift remains.
    code+=reset_action(6)+[
        *[f'data modify entity {A} data.sgs.hand append from storage sanguosha:catalog cards[{{id:{n}}}]' for n in (1,2,99)],
        f'data modify entity {A} data.sgs.yiji set value []',
        *[f'data modify entity {A} data.sgs.yiji append from storage sanguosha:catalog cards[{{id:{n}}}]' for n in (1,2)],
        'data modify storage sanguosha:runtime frame set value '+js(dict(FRAME,actor=1,source=1,skill='yiji',selected=[{'id':1,'zone':'hand'}],targets=[5])),
        'function sanguosha:queue/context with storage sanguosha:runtime frame',
        'function sanguosha:skill/apply_yiji']
    code+=check(f'data entity {T} data.sgs.hand[{{id:1}}]','yiji_first_recipient_gets_one')
    code+=check(f'data entity {C} data.sgs.prompt{{skill:"yiji"}}','yiji_reopens_for_remaining_card')
    code+=check(f'data entity {A} data.sgs.yiji[{{id:2}}]','yiji_keeps_second_card_available')
    code += [f'data modify entity {C} data.sgs.prompt.selected set value [{{id:2,zone:"hand"}}]',
             f'data modify entity {C} data.sgs.prompt.targets set value [2]','function sanguosha:prompt/accept']
    code+=check(f'data entity {helper} data.sgs.hand[{{id:2}}]','yiji_second_recipient_gets_other_card')
    code+=check(f'data entity {A} data.sgs.hand[{{id:99}}]','yiji_preserves_older_hand_card')
    code+=check(f'score {C} sgs_wait matches 0','yiji_finishes_after_both_gifts')
    for skill,hero,costs in (('qingnang',23,[1]),('jieyin',22,[1,2])):
        code+=reset_action(hero)+[
            f'scoreboard players set {A} sgs_hp 2',f'scoreboard players set {T} sgs_hp 1',
            *[f'data modify entity {A} data.sgs.hand append from storage sanguosha:catalog cards[{{id:{n}}}]' for n in costs],
            'data modify storage sanguosha:runtime frame set value '+js(dict(FRAME,actor=1,source=1,skill=skill,selected=[{'id':n,'zone':'hand'} for n in costs],targets=[5])),
            'function sanguosha:queue/context with storage sanguosha:runtime frame',
            f'function sanguosha:skill/apply_{skill} with storage sanguosha:runtime frame',
            *['function sanguosha:queue/step']*5]
        code+=check(f'score {T} sgs_hp matches 2',skill+'_heals_selected_target')
        code+=check(f'score {A} sgs_hp matches {3 if skill=="jieyin" else 2}',skill+'_correct_self_healing')
    # Active Jijiang can use a helper's Spear. The saved parent must retain its
    # original continuation, rather than pointing back to its own saved slot.
    code+=reset_action(8)+[
        f'data modify entity {helper} data.sgs.equipment.weapon set value {{id:50,key:"spear",range:3}}',
        *[f'data modify entity {helper} data.sgs.hand append from storage sanguosha:catalog cards[{{id:{n}}}]' for n in (1,2)],
        'data modify storage sanguosha:runtime frame set value '+js(jijiang),
        'function sanguosha:queue/context with storage sanguosha:runtime frame',
        'function sanguosha:lord/seek with storage sanguosha:runtime frame','function sanguosha:queue/step',
        'function sanguosha:response/spear',
        f'data modify entity {C} data.sgs.prompt.selected set value [{{id:1,zone:"hand"}},{{id:2,zone:"hand"}}]',
        'function sanguosha:prompt/accept']
    code+=check(f'data entity {C} data.sgs.processing[{{id:1}}]','jijiang_spear_keeps_first_material')
    code+=check(f'data entity {C} data.sgs.processing[{{id:2}}]','jijiang_spear_keeps_second_material')
    code+=check(f'data entity {C} data.sgs.queue[{{fn:"sanguosha:action/resolve",actor:1,source:1,kind:1,red:1}}]','jijiang_spear_creates_lord_attack')
    code += [f'execute store result score #helper_hand sgs_ctx run data get entity {helper} data.sgs.hand']
    code+=check('score #helper_hand sgs_ctx matches 0','jijiang_spear_charges_both_helper_cards')
    code+=check(f'score {C} sgs_wait matches 0','jijiang_spear_closes_helper_prompt')
    # A missing zone choice cannot reuse an earlier prompt's private option.
    code+=reset_action(2)+[
        'data modify storage sanguosha:runtime frame set value '+js(dict(FRAME,actor=1,source=5,target=1)),
        'function sanguosha:queue/context with storage sanguosha:runtime frame',
        'function sanguosha:skill/fankui with storage sanguosha:runtime frame']
    code+=check(f'score {C} sgs_wait matches 0','fankui_empty_source_cannot_open_stuck_prompt')
    code+=reset_action()+[
        f'data modify entity {T} data.sgs.hand append from storage sanguosha:catalog cards[{{id:1}}]',
        f'data remove entity {C} data.sgs.chosen_option',
        'data modify storage sanguosha:runtime choice set value {id:1,zone:"hand"}',
        'data modify storage sanguosha:runtime frame set value '+js(dict(FRAME,actor=1,source=1,target=5,kind=9)),
        'function sanguosha:queue/context with storage sanguosha:runtime frame','function sanguosha:response/zone']
    code+=check(f'data entity {T} data.sgs.hand[{{id:1}}]','missing_zone_choice_does_not_reuse_old_card')
    code += [f'data modify entity {C} data.sgs.chosen_option set value {{id:1,zone:"hand"}}','function sanguosha:response/zone']
    code+=check(f'data entity {A} data.sgs.hand[{{id:1}}]','snatch_transfers_selected_physical_card')
    code+=check(f'data entity {T} data.sgs{{hand:[]}}','snatch_removes_card_from_original_owner')
    # Ganglie is damage with Xiahou Dun as source, not anonymous health loss.
    code+=reset_action(3)+[
        f'scoreboard players set {T} sgs_hp 4',f'scoreboard players set {T} sgs_hero 6',
        'data modify storage sanguosha:runtime frame set value '+js(dict(FRAME,actor=1,source=5,target=5,jsuit=0,kind=5,element='fire',card=1)),
        'function sanguosha:queue/context with storage sanguosha:runtime frame',
        'function sanguosha:skill/ganglie_result with storage sanguosha:runtime frame']
    code+=check(f'data entity {C} data.sgs.prompt{{actor:5,source:1,target:5,element:"normal",card:0,skill:"ganglie_cost"}}','ganglie_keeps_retaliation_source_and_normal_nature')
    code += ['function sanguosha:prompt/pass',*['function sanguosha:queue/step']*12]
    code+=check(f'score {T} sgs_hp matches 3','ganglie_declining_cost_takes_one_damage')
    code+=check(f'data entity {C} data.sgs.prompt{{skill:"yiji"}}','ganglie_damage_triggers_damaged_skills')
    code+=reset_action()+[
        *[f'scoreboard players set {part} sgs_hp 4' for part in (A,T,helper)],
        f'scoreboard players set {T} sgs_chain 1',f'scoreboard players set {helper} sgs_chain 1',
        'data modify storage sanguosha:runtime frame set value '+js(dict(FRAME,actor=1,source=1,target=5,kind=5,element='fire',amount=1)),
        'function sanguosha:queue/context with storage sanguosha:runtime frame',
        'function sanguosha:damage/start with storage sanguosha:runtime frame',*['function sanguosha:queue/step']*28]
    code+=check(f'score {T} sgs_hp matches 3','elemental_damage_hits_initial_target')
    code+=check(f'score {helper} sgs_hp matches 3','elemental_damage_propagates_to_chained_player')
    code+=check(f'score {helper} sgs_chain matches 0','chain_propagation_unlinks_receiver')
    code+=reset_action()+[
        f'scoreboard players set {T} sgs_hp 4',
        f'data modify entity {T} data.sgs.equipment.armor set value {{id:122,key:"silver_lion"}}',
        'data modify storage sanguosha:runtime frame set value '+js(dict(FRAME,actor=1,source=1,target=5,amount=3)),
        'function sanguosha:queue/context with storage sanguosha:runtime frame',
        'function sanguosha:damage/start with storage sanguosha:runtime frame',*['function sanguosha:queue/step']*12]
    code+=check(f'score {T} sgs_hp matches 3','silver_lion_caps_single_damage')
    code += [f'execute as {T} run function sanguosha:equipment/remove {{slot:"armor",to:0}}']
    code+=check(f'score {T} sgs_hp matches 4','silver_lion_loss_recovers_health')
    code+=reset_action()+[
        f'scoreboard players set {T} sgs_hp 4',f'scoreboard players set {T} sgs_hero 1',
        f'data modify entity {C} data.sgs.discard set value []',
        f'data modify entity {C} data.sgs.processing append from storage sanguosha:catalog cards[{{id:1}}]',
        'function sanguosha:card/material_cleanup_one {id:1}',
        'data modify storage sanguosha:runtime frame set value '+js(dict(FRAME,actor=1,source=1,target=5,card=1,kind=1,amount=1)),
        'function sanguosha:queue/context with storage sanguosha:runtime frame',
        'function sanguosha:damage/start with storage sanguosha:runtime frame',*['function sanguosha:queue/step']*12]
    code+=check(f'data entity {C} data.sgs.prompt{{skill:"jianxiong"}}','jianxiong_offers_processing_card')
    code += ['function sanguosha:prompt/accept',*['function sanguosha:queue/step']*12]
    code+=check(f'data entity {T} data.sgs.hand[{{id:1}}]','jianxiong_recovers_actual_damage_card')
    code+=check(f'data entity {C} data.sgs{{processing:[],discard:[]}}','jianxiong_cleanup_does_not_duplicate_card')
    # Six-human official action units, starting from deliberately interleaved
    # teams and nonconsecutive actual seats. Reseating must not overwrite a
    # participant whose new seat happens to be another player's old seat.
    code += ['kill @e[tag=sgs.fixture_seat_4]','kill @e[tag=sgs.fixture_seat_8]',
             f'execute as {C} run function sanguosha:system/context',
             f'scoreboard players set {C} sgs_count 6',f'scoreboard players set {C} sgs_mode 1',
             f'scoreboard players set {C} sgs_state 2',f'scoreboard players set {C} sgs_round 1',
             f'data modify entity {C} data.sgs.hero_pool set from storage sanguosha:catalog heroes',
             f'data modify entity {C} data.sgs.deck set from storage sanguosha:catalog cards',
             f'data modify entity {C} data.sgs.queue set value []',
             'execute as @e[tag=sgs.board] run function sanguosha:player/part_init',
             'execute as @e[tag=sgs.board] run data modify entity @s data.sgs.hand set value []',
             'execute as @e[tag=sgs.board] run data modify entity @s data.sgs.uuid set from entity @s UUID']
    for order,seat in enumerate((1,2,3,5,6,7)):
        part=f'@e[tag=sgs.board,scores={{sgs_seat={seat}}},limit=1]'
        code += [f'scoreboard players set {part} sgs_order {order}',
                 f'scoreboard players set {part} sgs_team {1 if seat in (1,3,6) else 2}']
    code += ['function sanguosha:team/draft_start']
    for order,seat in enumerate((1,2,3,5,6,7)):
        code+=check(f'entity @e[tag=sgs.board,scores={{sgs_order={order},sgs_seat={seat},sgs_team={1 if order<3 else 2}}}]',f'team_reseat_preserves_slot_{order}')
    code += [f'data modify entity {C} data.sgs.prompt.offered_card set value 1','function sanguosha:prompt/accept',
             f'execute store result score #draft_count sgs_ctx run data get entity {C} data.sgs.draft.available']
    code+=check('score #draft_count sgs_ctx matches 16','team_draft_reveals_sixteen')
    for _ in range(16):
        code += [f'data modify entity {C} data.sgs.prompt.offered_card set from entity {C} data.sgs.prompt.choices[0].id',
                 'function sanguosha:prompt/accept']
    for side in ('red','blue'):
        code += [f'execute store result score #draft_count sgs_ctx run data get entity {C} data.sgs.draft.{side}']
        code+=check('score #draft_count sgs_ctx matches 8',f'team_draft_{side}_receives_eight')
    code+=check(f'data entity {C} data.sgs.prompt{{prompt_kind:"team_place"}}','team_draft_advances_to_formation')
    for _ in range(6):
        code += [f'data modify entity {C} data.sgs.prompt.offered_card set from entity {C} data.sgs.prompt.choices[0].id',
                 'function sanguosha:prompt/accept']
    code += ['scoreboard players set #formed sgs_ctx 0',
             'execute as @e[tag=sgs.board,scores={sgs_chosen=1}] run scoreboard players add #formed sgs_ctx 1']
    code+=check('score #formed sgs_ctx matches 6','team_formation_assigns_all_six_heroes')
    code+=check(f'data entity {C} data.sgs.prompt{{prompt_kind:"team_start"}}','cold_commander_chooses_start_after_formation')
    code += [f'data modify entity {C} data.sgs.prompt.offered_card set value 2','function sanguosha:prompt/accept']
    code+=check(f'score {C} sgs_turn matches 6','team_first_unit_is_chosen_side_commander')
    code += [f'execute store result score #deck_count sgs_ctx run data get entity {C} data.sgs.deck']
    code+=check('score #deck_count sgs_ctx matches 136','team_initial_deal_is_four_each')
    for seat in (2,6):
        commander=f'@e[tag=sgs.board,scores={{sgs_seat={seat}}},limit=1]'
        code += [f'execute store result score #base_hp sgs_ctx run data get entity {commander} data.sgs.hero.hp',
                 'scoreboard players add #base_hp sgs_ctx 1']
        code+=check(f'score {commander} sgs_maxhp = #base_hp sgs_ctx',f'team_commander_{seat}_has_extra_health')
    def next_unit(seat):
        return [f'data modify entity {C} data.sgs.queue set value []',f'scoreboard players set {C} sgs_wait 0',
                'data modify storage sanguosha:runtime frame set value '+js(dict(FRAME,actor=seat)),
                'function sanguosha:queue/context with storage sanguosha:runtime frame','function sanguosha:team/next_unit']
    code += next_unit(6)
    code+=check(f'score {C} sgs_unit_team matches 1','team_unit_alternates_to_red')
    code += ['function sanguosha:team/choose_unit {seat:1}']
    code+=check(f'data entity {C} data.sgs.queue[{{fn:"sanguosha:turn/begin",actor:1}}]','chosen_vanguard_acts_first')
    code+=check(f'data entity {C} data.sgs{{unit_remaining:[3]}}','second_vanguard_remains_in_same_unit')
    code += next_unit(1)
    code+=check(f'data entity {C} data.sgs.queue[{{fn:"sanguosha:turn/begin",actor:3}}]','second_vanguard_gets_next_turn')
    code+=check(f'score {C} sgs_unit_team matches 1','vanguard_pair_does_not_alternate_mid_unit')
    code += next_unit(3)
    code+=check(f'score {C} sgs_unit_team matches 2','completed_vanguard_unit_passes_to_blue')
    code += ['function sanguosha:team/choose_unit {seat:5}',*next_unit(5),*next_unit(7),
             'function sanguosha:team/choose_unit {seat:2}',*next_unit(2),
             'scoreboard players set #unacted_count sgs_ctx 0',
             'execute as @e[tag=sgs.board,scores={sgs_acted=0}] run scoreboard players add #unacted_count sgs_ctx 1']
    code+=check('score #unacted_count sgs_ctx matches 6','team_round_resets_after_every_living_actor')
    code += ['scoreboard players set @e[tag=sgs.board,scores={sgs_seat=6}] sgs_alive 0',
             'function sanguosha:game/check_win']
    code+=check(f'score {C} sgs_win matches 1','team_commander_death_awards_opponent')
    code+=check(f'score {C} sgs_state matches 3','team_commander_death_ends_match')
    # Six-player free choice bypasses drafting, keeping leaders and action units.
    code += [f'scoreboard players set {C} sgs_heromode 1',f'scoreboard players set {C} sgs_state 2',
             f'scoreboard players set {C} sgs_setup 1',f'scoreboard players set {C} sgs_wait 0',
             'scoreboard players set @e[tag=sgs.board] sgs_chosen 0',
             'scoreboard players set @e[tag=sgs.board] sgs_alive 1',
             'scoreboard players set @e[tag=sgs.board] sgs_acted 0',
             'execute as @e[tag=sgs.board] run data modify entity @s data.sgs.hand set value []',
             f'data modify entity {C} data.sgs.queue set value []',
             f'data modify entity {C} data.sgs.deck set from storage sanguosha:catalog cards',
             f'data modify entity {C} data.sgs.hero_pool set from storage sanguosha:catalog heroes',
             'function sanguosha:team/draft_start']
    code+=check(f'data entity {C} data.sgs.prompt{{prompt_kind:"hero"}}','free_six_player_bypasses_commander_draft')
    for i in range(6):
        code += [f'execute store result score #choices sgs_ctx run data get entity {C} data.sgs.prompt.choices']
        code+=check(f'score #choices sgs_ctx matches {len(HEROES)-i}',f'free_six_player_remaining_pool_{i}')
        code += [f'data modify entity {C} data.sgs.prompt.offered_card set from entity {C} data.sgs.prompt.choices[0].id','function sanguosha:prompt/accept']
    code+=check(f'data entity {C} data.sgs.prompt{{prompt_kind:"team_start"}}','free_six_player_keeps_starting_side_choice')
    code += [f'data modify entity {C} data.sgs.prompt.offered_card set value 2','function sanguosha:prompt/accept']
    code+=check(f'score {C} sgs_turn matches 6','free_six_player_starts_with_blue_commander')
    for seat in (2,6):
        commander=f'@e[tag=sgs.board,scores={{sgs_seat={seat}}},limit=1]'
        code += [f'execute store result score #base_hp sgs_ctx run data get entity {commander} data.sgs.hero.hp','scoreboard players add #base_hp sgs_ctx 1']
        code+=check(f'score {commander} sgs_maxhp = #base_hp sgs_ctx',f'free_commander_{seat}_keeps_extra_health')
    code += ['scoreboard players set @e[tag=sgs.board,scores={sgs_seat=6}] sgs_alive 0','function sanguosha:game/check_win',f'scoreboard players set {C} sgs_heromode 0']
    code+=check(f'score {C} sgs_win matches 1','free_six_player_keeps_commander_victory_rule')
    # Interleaved tables may share scratch storage, but their authoritative
    # cards, pending response and display entities must remain independent.
    second='@e[tag=sgs.fixture_second,limit=1]'
    other='@e[tag=sgs.fixture_other,limit=1]'
    code += [
        'summon minecraft:marker 20 80 0 {Tags:["sgs.fixture_second","sgs.controller"],data:{sgs:{deck:[],discard:[],processing:[],queue:[],suspended:{},attacks:{}}}}',
        'summon minecraft:marker 20 80 1 {Tags:["sgs.fixture_other","sgs.part"],data:{sgs:{name:{text:"Other"},hand:[],equipment:{},judges:[],hero:{},used:[]}}}',
        f'scoreboard players set {second} ct_id 9877',f'scoreboard players set {second} ct_capacity 4',
        f'scoreboard players set {second} sgs_state 2',f'scoreboard players set {second} sgs_count 2',
        f'scoreboard players set {other} ct_id 9877',f'scoreboard players set {other} sgs_table 9877',
        f'scoreboard players set {other} sgs_seat 1',f'execute as {other} run function sanguosha:player/part_init',
        f'data modify entity {second} data.sgs.deck set from storage sanguosha:catalog cards',
        f'execute as {C} store result score #first_deck sgs_ctx run data get entity @s data.sgs.deck',
        f'execute as {second} at @s run function sanguosha:system/context',
        f'execute as {other} run function sanguosha:deck/draw {{n:3}}',
        f'execute store result score #second_hand sgs_ctx run data get entity {other} data.sgs.hand',
        f'execute store result score #second_deck sgs_ctx run data get entity {second} data.sgs.deck']
    code+=check('score #second_hand sgs_ctx matches 3','second_table_draws_own_hand')
    code+=check('score #second_deck sgs_ctx matches 157','second_table_draws_own_deck')
    code += ['execute as @e[tag=sgs.fixture_c,limit=1] at @s run function sanguosha:system/context',
             f'execute store result score #first_after sgs_ctx run data get entity {C} data.sgs.deck']
    code+=check('score #first_after sgs_ctx = #first_deck sgs_ctx','second_table_does_not_touch_first_deck')
    code+=check('entity @e[tag=sgs.fixture_a,tag=sgs.board]','first_table_context_restores_its_members')
    code+=check('entity @e[tag=sgs.fixture_other,tag=!sgs.board]','first_table_excludes_second_members')
    code += [f'scoreboard players set {C} sgs_state 2',f'scoreboard players set {C} ct_capacity 8',
             f'scoreboard players set {C} ct_game 24',f'scoreboard players set {C} sgs_mode 0',
             f'execute as {C} run function cardtable:chairs/settings/minimum']
    code+=check('score #chair_min ct_ctx matches 5','identity_layout_keeps_five_chairs')
    code += [f'scoreboard players set {C} sgs_mode 1',
             f'execute as {C} run function cardtable:chairs/settings/minimum']
    code+=check('score #chair_min ct_ctx matches 2','team_layout_allows_two_chairs')
    code += ['scoreboard players set #visual_expected sgs_ctx 3',
             'execute as @e[tag=sgs.board] if score @s sgs_seat matches 1..8 run scoreboard players add #visual_expected sgs_ctx 25',
             f'execute as {C} at @s run function sanguosha:visual/refresh',
             'scoreboard players set #visual_count sgs_ctx 0',
             'execute as @e[tag=sgs.visual,tag=!sgs.flight] run scoreboard players add #visual_count sgs_ctx 1',
             f'execute as {C} at @s run function sanguosha:visual/refresh',
             'scoreboard players set #visual_after sgs_ctx 0',
             'execute as @e[tag=sgs.visual,tag=!sgs.flight] run scoreboard players add #visual_after sgs_ctx 1']
    code+=check('score #visual_count sgs_ctx = #visual_expected sgs_ctx','table_visual_creates_only_occupied_seat_entities')
    code+=check('score #visual_after sgs_ctx = #visual_count sgs_ctx','table_visual_reuses_entities')
    # The 3v3 fixture reseated the players. Find T's role display by its actual
    # seat rather than assuming that the original seat 5 still belongs to T.
    identity='@e[type=minecraft:item_display,tag=sgs.identity_fixture,limit=1]'
    write('function/debug_role.mcfunction',[
        'data modify storage sgs_test:debug trace set value {seat:0,item:{}}',
        'execute store result storage sgs_test:debug trace.seat int 1 run scoreboard players get @s sgs_vseat',
        'data modify storage sgs_test:debug trace.item set from entity @s item',
        'function sgs_test:debug_role_log with storage sgs_test:debug trace'])
    write('function/debug_role_log.mcfunction',['$say SGS_ROLE_DEBUG seat=$(seat) item=$(item)'])
    code += [f'scoreboard players set {C} sgs_mode 0',
             f'scoreboard players set {T} sgs_role 4',f'scoreboard players set {T} sgs_alive 1',
             f'execute as {C} at @s run function sanguosha:visual/refresh',
             f'execute as @e[type=minecraft:item_display,tag=sgs.visual,scores={{ct_id=9876,sgs_vslot=1}}] if score @s sgs_vseat = {T} sgs_seat run tag @s add sgs.identity_fixture']
    code+=check(f'data entity {identity} item.components{{"minecraft:item_model":"card:sanguosha/roles/unknown"}}','hidden_identity_uses_original_role_back')
    code += [f'execute unless data entity {identity} item.components{{"minecraft:item_model":"card:sanguosha/roles/unknown"}} as @e[type=minecraft:item_display,tag=sgs.visual,scores={{ct_id=9876,sgs_vslot=1}}] run function sgs_test:debug_role']
    code += [f'scoreboard players set {T} sgs_alive 0',f'execute as {C} at @s run function sanguosha:visual/refresh']
    code+=check(f'data entity {identity} item.components{{"minecraft:item_model":"card:sanguosha/roles/renegade"}}','dead_identity_uses_original_face')
    code += [f'execute unless data entity {identity} item.components{{"minecraft:item_model":"card:sanguosha/roles/renegade"}} as @e[type=minecraft:item_display,tag=sgs.visual,scores={{ct_id=9876,sgs_vslot=1}}] run function sgs_test:debug_role']
    code += [f'scoreboard players set {T} sgs_alive 1']
    code += [f'execute as {second} at @s run function sanguosha:system/context',
             f'execute as {second} at @s run function sanguosha:visual/refresh',
             f'execute as {second} run function sanguosha:visual/clear']
    code+=check('entity @e[tag=sgs.visual,scores={ct_id=9876}]','clearing_second_visual_preserves_first_table')
    code+=check('entity @e[tag=sgs.fixture_other]','visual_cleanup_preserves_authoritative_cards')
    code += ['execute as @e[tag=sgs.fixture_c,limit=1] at @s run function sanguosha:system/context',
             f'scoreboard players set {C} sgs_wait 0',f'scoreboard players set {C} ct_paused 1',
             f'data modify entity {C} data.sgs.queue set value ['+js(dict(FRAME,fn='sanguosha:engine/noop'))+']',
             f'execute as {C} run function sanguosha:engine/tick',
             f'execute store result score #paused_queue sgs_ctx run data get entity {C} data.sgs.queue']
    code+=check('score #paused_queue sgs_ctx matches 1','paused_table_does_not_advance_queue')
    code += [f'scoreboard players set {C} ct_paused 0',
             f'execute as {C} run function sanguosha:engine/tick',
             f'execute store result score #resumed_queue sgs_ctx run data get entity {C} data.sgs.queue']
    code+=check('score #resumed_queue sgs_ctx matches 0','resumed_table_advances_queue')
    code += [f'scoreboard players set {C} ct_state 1',
             f'data modify entity {C} data.sgs.prompt set value '+js(dict(FRAME,actor=1,prompt_kind='jink')),
             f'scoreboard players set {C} sgs_wait 1','function sanguosha:system/load']
    code+=check(f'data entity {C} data.sgs.prompt{{actor:1,prompt_kind:"jink"}}','reload_preserves_pending_response')
    code+=check(f'score {C} sgs_wait matches 1','reload_preserves_wait_state')
    code+=check(f'data entity {other} data.sgs.hand[{{id:1}}]','reload_preserves_other_table_hand')
    code+=check('entity @e[tag=sgs.visual,scores={ct_id=9876}]','reload_recreates_table_visuals')
    # Client-requested interaction: opaque per-card backs, eligible response
    # filtering, bounded FIFO target selection, and persistent two-leg flights.
    sample_ids={key:next(c['id'] for c in deck() if c['key']==key) for key in ('crossbow','lightning','eight_diagram','spear')}
    code += ['execute as @e[tag=sgs.fixture_c,limit=1] at @s run function sanguosha:system/context',
             f'scoreboard players operation #saved_a_seat sgs_ctx = {A} sgs_seat',f'scoreboard players operation #saved_t_seat sgs_ctx = {T} sgs_seat',
             'tag @e[tag=sgs.board,tag=!sgs.fixture_a,tag=!sgs.fixture_t] remove sgs.board',
             f'scoreboard players set {A} sgs_seat 1',f'scoreboard players set {T} sgs_seat 5',
             f'scoreboard players set {A} sgs_alive 1',f'scoreboard players set {T} sgs_alive 1',
             f'scoreboard players set {C} sgs_mode 1',f'scoreboard players set {C} ct_paused 0',f'scoreboard players set {C} ct_capacity 8',
             f'data modify entity {C} data.sgs.queue set value []',f'data modify entity {A} data.sgs.hand set value []',
             f'data modify entity {T} data.sgs.hand set value []',
             f'data modify entity {T} data.sgs.hand append from storage sanguosha:catalog cards[0]',f'data modify entity {T} data.sgs.hand append from storage sanguosha:catalog cards[1]',
             f'data modify entity {T} data.sgs.equipment.weapon set from storage sanguosha:catalog cards[{{id:{sample_ids["crossbow"]}}}]',
             f'data modify entity {T} data.sgs.judges set value []',
             f'data modify entity {T} data.sgs.judges append from storage sanguosha:catalog cards[{{id:{sample_ids["lightning"]}}}]',
             'data modify storage sanguosha:runtime frame set value '+js(dict(FRAME,actor=1,source=1,target=5,kind=9)),
             'function sanguosha:queue/context with storage sanguosha:runtime frame',f'execute as {A} run function sanguosha:ui/nonce',
             f'execute as {A} run function sanguosha:ui/prompt_zone',f'execute store result score #zone_options sgs_ctx run data get entity {A} data.sgs.options']
    code+=check('score #zone_options sgs_ctx matches 4','zone_lists_each_hand_equipment_judge_card')
    code+=check(f'data entity {A} data.sgs.options[{{id:2,zone:"hand"}}]','zone_second_back_maps_second_physical_card')
    code+=check('data storage sanguosha:ui dialog.body[{contents:{extra:[{font:"card:sanguosha/back_dialog",click_event:{action:"run_command"}}]}}]','zone_back_grid_is_clickable')
    code+=check('data storage sanguosha:ui dialog.body[3].contents.extra[{font:"card:sanguosha/dialog",hover_event:{value:{text:'+js(next(c['label']+'\n'+c['description'] for c in deck() if c['id']==sample_ids['crossbow']))+'}}}]','zone_equipment_front_and_explanation_are_visible')
    code+=check('data storage sanguosha:ui dialog.body[1].contents.extra[{font:"card:sanguosha/back_dialog"}]','zone_hand_stays_hidden')
    code+=check('data storage sanguosha:ui dialog.body[5].contents.extra[{font:"card:sanguosha/dialog",hover_event:{value:{text:'+js(next(c['label']+'\n'+c['description'] for c in deck() if c['id']==sample_ids['lightning']))+'}}}]','zone_judges_show_their_own_public_face_and_explanation')
    code += ['execute store success score #hand_face_leak sgs_ctx run data get storage sanguosha:ui dialog.body[1].contents.extra[{font:"card:sanguosha/dialog"}]']
    code+=check('score #hand_face_leak sgs_ctx matches 0','zone_hand_has_no_public_face_or_card_hover')
    code += [f'data modify entity {C} data.sgs.chosen_option set from entity {A} data.sgs.options[1]','function sanguosha:response/zone']
    code+=check(f'data entity {A} data.sgs.hand[{{id:2}}]','chosen_hand_back_is_exact_card_received')
    code+=check(f'data entity {T} data.sgs.hand[{{id:1}}]','unchosen_back_remains_with_target')
    code += [f'data modify entity {T} data.sgs.hand set value []',f'data modify entity {T} data.sgs.equipment set value {{}}',
             f'scoreboard players set {T} sgs_hero 0',f'data modify entity {C} data.sgs.prompt set value '+js(dict(FRAME,actor=5,source=1,target=5,prompt_kind='jink',need=1)),
             'function sanguosha:response/available']
    code+=check('score #can_respond sgs_ctx matches 0','empty_hand_no_defense_has_no_response')
    code += [f'data modify entity {T} data.sgs.equipment.armor set from storage sanguosha:catalog cards[{{id:{sample_ids["eight_diagram"]}}}]','function sanguosha:response/available']
    code+=check('score #can_respond sgs_ctx matches 1','empty_hand_eight_diagram_still_can_respond')
    code += [f'data modify entity {T} data.sgs.equipment set value {{}}',f'data modify entity {T} data.sgs.hand append from storage sanguosha:catalog cards[{{id:1}}]',
             f'data modify entity {T} data.sgs.hand append from storage sanguosha:catalog cards[{{id:3}}]','function sanguosha:response/available',
             'execute store result score #eligible_cards sgs_ctx run data get storage sanguosha:response cards']
    code+=check('score #eligible_cards sgs_ctx matches 1','response_grid_filters_unusable_cards')
    code+=check('data storage sanguosha:response cards[{id:3}]','response_grid_contains_real_jink')
    code += [f'scoreboard players set {C} sgs_mode 0',f'scoreboard players set {C} sgs_need 5',f'scoreboard players set {C} sgs_wait 1',
             f'scoreboard players set {T} sgs_hero 1',f'scoreboard players set {T} sgs_role 1',
             f'data modify entity {A} data.sgs.kingdom set value {{key:"shu"}}',f'data modify entity {A} data.sgs.equipment set value {{}}',
             'function sanguosha:response/available']
    code+=check('score #can_respond sgs_ctx matches 1','lord_own_jink_kept_when_no_helper')
    code+=check('score #lord_available sgs_ctx matches 0','lord_help_unavailable_without_eligible_kingdom')
    code += [f'execute as {T} run function sanguosha:ui/nonce',f'execute as {T} run function sanguosha:ui/prompt_jink',
             f'execute store success score #lord_button sgs_ctx run data get entity {T} data.sgs.allowed[{{code:16}}]']
    code+=check('score #lord_button sgs_ctx matches 0','lord_help_button_hidden_without_helper')
    code += [f'data modify entity {A} data.sgs.kingdom set value {{key:"wei"}}',
             f'data modify entity {A} data.sgs.equipment.armor set from storage sanguosha:catalog cards[{{id:{sample_ids["eight_diagram"]}}}]',
             f'data modify entity {T} data.sgs.hand set value []',f'data modify entity {C} data.sgs.prompt.ignore_armor set value 1',
             'function sanguosha:response/available']
    code+=check('score #can_respond sgs_ctx matches 1','qinggang_does_not_block_helper_eight_diagram')
    code+=check('score #lord_available sgs_ctx matches 1','helper_kingdom_uses_runtime_kingdom_key')
    code+=check('data storage sanguosha:response {cards:[],equipment:[]}','helper_cards_and_equipment_not_leaked_into_lord_grid')
    code += [f'execute as {T} run function sanguosha:ui/nonce',f'execute as {T} run function sanguosha:ui/prompt_jink',
             f'execute store success score #lord_button sgs_ctx run data get entity {T} data.sgs.allowed[{{code:16}}]']
    code+=check('score #lord_button sgs_ctx matches 1','lord_help_button_shown_for_available_helper')
    code += [f'scoreboard players set {C} sgs_mode 1',f'scoreboard players set {T} sgs_hero 0',f'scoreboard players set {T} sgs_role 4',
             f'data modify entity {A} data.sgs.equipment set value {{}}',
             f'data modify entity {T} data.sgs.equipment.weapon set from storage sanguosha:catalog cards[{{id:{sample_ids["spear"]}}}]',
             f'data modify entity {T} data.sgs.hand append from storage sanguosha:catalog cards[{{id:3}}]',
             f'data modify entity {C} data.sgs.prompt set value '+js(dict(FRAME,actor=5,source=1,target=5,prompt_kind='slash',need=1)),
             'function sanguosha:response/available']
    code+=check('score #can_respond sgs_ctx matches 0','spear_one_card_cannot_respond_with_slash')
    code += [f'execute as {T} run function sanguosha:ui/nonce',f'execute as {T} run function sanguosha:ui/prompt_slash',
             f'execute store success score #spear_button sgs_ctx run data get entity {T} data.sgs.allowed[{{code:399}}]']
    code+=check('score #spear_button sgs_ctx matches 0','spear_button_hidden_without_two_cards')
    code += [f'data modify entity {T} data.sgs.hand append from storage sanguosha:catalog cards[{{id:3}}]',
             'function sanguosha:response/available']
    code+=check('score #can_respond sgs_ctx matches 1','spear_two_non_slash_cards_can_respond')
    code += [f'execute as {T} run function sanguosha:ui/nonce',f'execute as {T} run function sanguosha:ui/prompt_slash',
             f'execute store success score #spear_button sgs_ctx run data get entity {T} data.sgs.allowed[{{code:399}}]']
    code+=check('score #spear_button sgs_ctx matches 1','spear_button_shown_for_two_cards')
    code += [f'data modify entity {T} data.sgs.hand set value []',f'data modify entity {T} data.sgs.equipment set value {{}}']
    code += [f'data modify entity {C} data.sgs.prompt set value '+js(dict(FRAME,actor=1,source=1,target=5,prompt_kind='skill_select',spec={'max_targets':2},target_objects=[],targets=[])),
             'function sanguosha:targeting/toggle_prompt {seat:5}','function sanguosha:targeting/toggle_prompt {seat:1}','function sanguosha:targeting/toggle_prompt {seat:2}']
    code+=check(f'data entity {C} data.sgs.prompt{{target_objects:[{{seat:1}},{{seat:2}}],targets:[1,2]}}','target_limit_drops_oldest_selection')
    code += [f'execute store result score #selected_count sgs_ctx run data get entity {C} data.sgs.prompt.target_objects']
    code+=check('score #selected_count sgs_ctx matches 2','target_selection_never_exceeds_cap')
    code += ['function sanguosha:targeting/toggle_prompt {seat:1}']
    code+=check(f'data entity {C} data.sgs.prompt{{targets:[2]}}','target_second_click_toggles_off')
    borrowed=next(c for c in deck() if c['id']==19)
    code += [f'data modify entity {A} data.sgs.hand append from storage sanguosha:catalog cards[{{id:19}}]',
             f'data modify entity {C} data.sgs.prompt set value '+js(dict(FRAME,actor=1,source=5,target=5,kind=15,prompt_kind='collateral_slash',accept='sanguosha:collateral/used',reject='sanguosha:engine/noop')),
             f'scoreboard players set {C} sgs_wait 1',f'scoreboard players set {C} sgs_need 1',
             'data modify storage sanguosha:runtime frame set from entity '+C+' data.sgs.prompt',
             'function sanguosha:queue/context with storage sanguosha:runtime frame',
             'data modify storage sanguosha:runtime response set value '+js(dict(borrowed,zone='hand',effective_kind=1)),
             'function sanguosha:collateral/response with storage sanguosha:runtime response']
    code+=check(f'data entity {C} data.sgs.queue[{{fn:"sanguosha:slash/start",kind:1,source:1,target:5}}]','borrowed_slash_retains_its_own_card_kind')
    code+=check('data entity @e[type=minecraft:marker,tag=sgs.flight,scores={ct_id=9876},limit=1] data.fx{model:"public/019",source:1,target:5}','borrowed_slash_has_its_own_flight')
    code += ['execute as @e[type=minecraft:marker,tag=sgs.flight,scores={ct_id=9876}] run function sanguosha:fx/finish']
    code += ['data modify storage sanguosha:runtime frame set value '+js(dict(FRAME,actor=1,source=1,target=5,card=2,kind=18,targets=[5,1])),
             'function sanguosha:queue/context with storage sanguosha:runtime frame','function sanguosha:fx/card']
    flight='@e[type=minecraft:marker,tag=sgs.flight,scores={ct_id=9876},limit=1]'
    code+=check(f'data entity {flight} data.fx{{target:5,targets:[1],source:1}}','flight_starts_at_first_target_with_second_queued')
    code += [f'execute as {C} at @s run function sanguosha:fx/tick']*26
    code+=check(f'data entity {flight} data.fx{{target:1,targets:[],source:1}}','flight_continues_to_second_target')
    code += [f'execute as {C} at @s run function sanguosha:fx/tick']*26
    code += ['scoreboard players set #flights_left sgs_ctx 0','execute as @e[tag=sgs.flight,scores={ct_id=9876}] run scoreboard players add #flights_left sgs_ctx 1']
    code+=check('score #flights_left sgs_ctx matches 0','finished_flight_cleans_marker_and_model')
    code += [f'scoreboard players operation {A} sgs_seat = #saved_a_seat sgs_ctx',f'scoreboard players operation {T} sgs_seat = #saved_t_seat sgs_ctx',
             'execute as @e[tag=sgs.fixture_c,limit=1] at @s run function sanguosha:system/context']
    # Nullification describes the original event even for individual AOE
    # targets and delayed judgments with no damage source.
    for kind,source,label in ((12,1,'万箭齐发'),(21,0,'闪电')):
        event=dict(FRAME,actor=1,source=source,target=5,kind=kind,effect_actor=1)
        code+=['data modify storage sanguosha:runtime frame set value '+js(event),
               'function sanguosha:queue/context with storage sanguosha:runtime frame',
               'scoreboard players set #holder sgs_ctx 1',
               'function sanguosha:trick/ask with storage sanguosha:runtime frame']
        code+=check('data entity '+C+' data.sgs.prompt.prompt_text.extra[{text:'+js(label)+'}]','nullification_describes_original_kind_'+str(kind))
        code+=check('data entity '+C+' data.sgs.prompt{target:5}','nullification_keeps_individual_victim_'+str(kind))
        if source==0:code+=check('data entity '+C+' data.sgs.prompt.prompt_text.extra[{text:"延时锦囊判定："}]','nullification_names_delayed_judgment')
        code+=[f'scoreboard players set {C} sgs_wait 0',f'data remove entity {C} data.sgs.prompt']
    from sanguosha_expansion_tests import scenarios
    code+=scenarios(C,A,T,check)
    # Both visual rows are bottom-to-top, unlike deck[0], which draws first.
    code += [f'data modify entity {C} data.sgs.guanxing set value {{layout:2,top:[],bottom:[]}}',
             f'data modify entity {C} data.sgs.deck set value [{{id:1}},{{id:2}},{{id:3}},{{id:4}},{{id:5}},{{id:6}},{{id:7}}]',
             'scoreboard players set #gx_left sgs_ctx 5','function sanguosha:skill/guanxing_draw']
    for index,id in enumerate((5,4,3,2,1)):
        code+=[f'execute store result score #gx_test sgs_ctx run data get entity {C} data.sgs.guanxing.top[{index}].id']
        code+=check(f'score #gx_test sgs_ctx matches {id}',f'guanxing_initial_visual_order_{index}')
    code += ['function sanguosha:skill/guanxing_pick {id:2,from:"top",zone:"bottom"}',
             'function sanguosha:skill/guanxing_pick {id:4,from:"top",zone:"bottom"}',
             'function sanguosha:skill/guanxing_pick {id:2,from:"bottom",zone:"top"}',
             'function sanguosha:skill/guanxing_pick {id:5,from:"top",zone:"bottom"}',
             'function sanguosha:skill/guanxing_done']
    for index,id in enumerate((2,1,3,6,7,5,4)):
        code+=[f'execute store result score #gx_test sgs_ctx run data get entity {C} data.sgs.deck[{index}].id']
        code+=check(f'score #gx_test sgs_ctx matches {id}',f'guanxing_completed_draw_order_{index}')
    for name,state,expected_order in (
        ('unchanged','{layout:2,top:[{id:3},{id:2},{id:1}],bottom:[]}',(1,2,3,6,7)),
        ('all_bottom','{layout:2,top:[],bottom:[{id:1},{id:2},{id:3}]}',(6,7,3,2,1)),
        ('legacy','{top:[{id:1}],remaining:[{id:2},{id:3}],bottom:[{id:4},{id:5}]}',(1,2,3,6,7,4,5)),
    ):
        code += [f'data modify entity {C} data.sgs.guanxing set value '+state,
                 f'data modify entity {C} data.sgs.deck set value [{{id:6}},{{id:7}}]',
                 'function sanguosha:skill/guanxing_done']
        for index,id in enumerate(expected_order):
            code+=[f'execute store result score #gx_test sgs_ctx run data get entity {C} data.sgs.deck[{index}].id']
            code+=check(f'score #gx_test sgs_ctx matches {id}',f'guanxing_{name}_order_{index}')
    # Parse every expanded macro, rather than relying on Python string checks.
    for index,path in enumerate(sorted((PACK/'data/sanguosha/function').rglob('*.mcfunction'))):
        # Fixed literal variants are parsed exhaustively by test_function_compaction.py.
        # Arbitrary placeholder values cannot represent their quoted JSON tokens.
        if '_compact' in path.parts:continue
        source=path.read_text(encoding='utf8');variables=set(re.findall(r'\$\((\w+)\)',source))
        if not variables:continue
        params=dict(FRAME,**{'index':0,'id':1,'slot':'weapon','key':'caocao','n':1,'to':0,'table':9876,'owner':1,'epoch':1,
                    'model':'back','scale':1,'x':0,'y':0,'z':0,'yaw':0,'seat':1,'code':1,'command':1,
                    'slice':0,'row':0,'panel':1,'count':1,'maximum':4,'hp':4,'before':0,'size':22,'from':'top','base':1100,
                    'name':'曹操','description':{'text':'说明'},'label':{'text':'示例'},'text':{'text':'提示'},
                    'origin':'default','align':'middle','color':'white','min_cards':0,'max_cards':160,'min_targets':0,'max_targets':8,
                    'event':dict(FRAME),'profile':{'id':[0,0,0,1]},'title':{'text':'示例'},'body':[],
                    'actions':[{'label':{'text':'返回'}}],
                    'dialog':{'type':'minecraft:notice','title':{'text':'图鉴'},'body':[],'action':{'label':{'text':'返回'}}},
                    'stack':'minecraft:paper','lender':1,'lord':1,'help_cursor':0,
                    'help_kind':'slash','help_kingdom':'shu','effect_actor':1,'as_key':'lightning','last':1,'cards':1,'targets':1})
        if 'hotbar.$(slot)' in source or 'slot:$(slot)' in source:params['slot']=0
        if 'sgs_vslot $(slot)' in source or '#inspect_slot sgs_ctx $(slot)' in source:params['slot']=0
        if path.stem in ('equipment_label','guanxing_buttons'):params['label']='杀(♠4)'
        if path.parent.name=='settings' and path.stem=='choice':params['label']='选项'
        if path.stem in ('readonly_text','last_image'):params['description']='技能说明'
        if path.stem in ('head_item','target_component'):params['name']={'text':'玩家'}
        params={key:params.get(key,1) for key in variables}
        lines=[]
        for line in source.splitlines():
            if not line or line.startswith('#'):continue
            macro=line.startswith('$');command=line[1:] if macro else line
            lines.append(('$' if macro else '')+'execute if entity @a[tag=sgs.never] run '+command)
        lines.append('return 1');name=f'macros/m{index:04}'
        write('function/'+name+'.mcfunction',lines)
        code+=[f'execute as {A} store success score #compiled sgs_ctx run function sgs_test:{name} '+js(params)]
        code+=check('score #compiled sgs_ctx matches 1','macro_'+path.relative_to(PACK/'data/sanguosha/function').with_suffix('').as_posix().replace('/','_'))
    # End-of-life paths are run after macro probes: abort only one table,
    # uninstall the owned runtime, then initialize again without old state.
    code += ['function sanguosha:audio/clock','stopwatch create sgs_test:foreign',
             'execute store success score #music_clock_ready sgs_ctx run stopwatch query sanguosha:music']
    code+=check('score #music_clock_ready sgs_ctx matches 1','music_wall_clock_created')
    code += ['execute as @e[tag=sgs.fixture_c,limit=1] at @s run function sanguosha:game/abort']
    code+=check('entity @e[tag=sgs.part,scores={ct_id=9877}]','aborting_one_table_preserves_other_members')
    code+=check('entity @e[tag=sgs.fixture_c,scores={ct_state=0,sgs_state=0}]','abort_returns_controller_to_lobby')
    code+=check(f'data entity {other} data.sgs.hand[{{id:1}}]','abort_preserves_other_table_cards')
    code += ['function cardtable:admin/uninstall']
    # The public uninstall entry queues a storage sweep. Drive those same
    # batches to completion before checking or reinstalling; finish alone only
    # removes objectives and cannot stand in for the storage cleanup phase.
    uninstall=json.loads((PACK/'tools/uninstall_manifest.json').read_text(encoding='utf8'))
    code += ['execute if data storage cardtable:uninstall queue[0] run function cardtable:uninstall/storage_tick']*(len(uninstall['storages'])*4+4)
    # "unless entity" checks are expressed with a zero-count score because the
    # ordinary checker uses both if/unless around one condition.
    code += ['scoreboard objectives add sgs_test dummy','scoreboard players set #remaining sgs_test 0',
             'execute as @e[tag=sgs.controller] run scoreboard players add #remaining sgs_test 1',
             'execute as @e[tag=sgs.part] run scoreboard players add #remaining sgs_test 1']
    code+=check('score #remaining sgs_test matches 0','uninstall_removes_all_sanguosha_entities')
    code += ['execute store success score #music_clock_left sgs_test run stopwatch query sanguosha:music',
             'execute store success score #foreign_clock_left sgs_test run stopwatch query sgs_test:foreign']
    code+=check('score #music_clock_left sgs_test matches 0','uninstall_removes_owned_music_stopwatch')
    code+=check('score #foreign_clock_left sgs_test matches 1','uninstall_preserves_other_stopwatches')
    code += ['stopwatch remove sgs_test:foreign']
    code += ['execute store success score #catalog_left sgs_test run data get storage sanguosha:catalog cards',
             'execute store success score #runtime_left sgs_test run data get storage sanguosha:runtime frame']
    code+=check('score #catalog_left sgs_test matches 0','uninstall_removes_card_catalog_storage')
    code+=check('score #runtime_left sgs_test matches 0','uninstall_removes_sanguosha_runtime_storage')
    code += ['function cardtable:load','function sanguosha:system/load',
             'execute store result score #new_deck sgs_ctx run data get storage sanguosha:catalog cards']
    code+=check('score #new_deck sgs_ctx matches 160','reinstall_restores_fresh_catalog_and_objectives')
    code+=['say SGS_FINISHED']
    write('function/bootstrap.mcfunction',code)
    # The limit is captured when a command chain starts. Set it in a separate
    # setup invocation before the scheduled fixture; changing it inside bootstrap
    # would leave that same command chain capped at the previous 65536 limit.
    write('function/setup.mcfunction',['gamerule minecraft:max_command_sequence_length 1000000','schedule function sgs_test:bootstrap 1t'])
    write('test_environment/default.json',json.dumps({'type':'minecraft:function','setup':'sgs_test:setup'}))
    write('test_instance/game.json',json.dumps({'type':'minecraft:function','environment':'sgs_test:default','function':'minecraft:always_pass','max_ticks':1,'required':True,'setup_ticks':40,'structure':'minecraft:empty'}))
    launch=args.minecraft_root/'versions'/args.version/(args.version+'.json')
    metadata=json.loads(launch.read_text(encoding='utf-8-sig'));classpath=[launch.with_suffix('.jar')]
    for library in metadata['libraries']:
        path=library.get('downloads',{}).get('artifact',{}).get('path')
        if path and (args.minecraft_root/'libraries'/path).is_file():classpath.append(args.minecraft_root/'libraries'/path)
    options=['-Xms256M','-Xmx2048M','-Djava.awt.headless=true','-Dfile.encoding=UTF-8','--enable-native-access=ALL-UNNAMED','-cp',';'.join(map(str,classpath)),'net.minecraft.gametest.Main','--packs',str(output/'packs'),'--universe',str(output/'universe'),'--tests','sgs_test:*','--report',str(output/'gametest.xml')]
    argfile=output/'java-args.txt';argfile.write_text('\n'.join('"'+s.replace('\\','\\\\').replace('"','\\"')+'"' for s in options),encoding='utf8')
    print(f'Native SGS: {output}; {len(expected)} assertions',flush=True)
    start=time.monotonic()
    p=subprocess.run([str(args.java),'@'+str(argfile)],cwd=output,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True,encoding='utf8',errors='replace',timeout=args.timeout)
    (output/'game.log').write_text(p.stdout,encoding='utf8')
    passed=set(re.findall(r'SGS_PASS ([a-z0-9_]+)',p.stdout));failed=sorted(set(re.findall(r'SGS_FAIL ([a-z0-9_]+)',p.stdout)))
    errors=[line for line in p.stdout.splitlines() if any(t in line for t in ('/ERROR]','[ERROR]','Failed to load function','Whilst parsing command','Failed to instantiate','Error whilst instantiating','Failed to decode value','Command execution stopped due to limit'))]
    report={'exit_code':p.returncode,'seconds':round(time.monotonic()-start,1),'assertions':len(expected),'passed':len(passed),'failed':failed,'missing':sorted(set(expected)-passed),'errors':errors,'finished':'SGS_FINISHED' in p.stdout,'output':str(output)}
    (output/'result.json').write_text(json.dumps(report,ensure_ascii=False,indent=2),encoding='utf8')
    print(json.dumps(dict(report,missing=report['missing'][:20]),ensure_ascii=False,indent=2),flush=True)
    return int(bool(p.returncode or failed or report['missing'] or errors or not report['finished']))


if __name__=='__main__':raise SystemExit(main())
