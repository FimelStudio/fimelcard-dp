"""Direct turn controls, private card backs, bounded target selection and feedback.

Runs after the rule modules. Every splice asserts its source anchor, so rebuilding
cannot silently lose the adapter when the underlying rule implementation changes.
"""
import math
from sanguosha_codegen import *
from sanguosha_catalog import CARDS,deck
from build_sanguosha_ui import button
from build_sanguosha_cards import prompt
from build_sanguosha_visual import SEATS


def edit(name,old,new):
    path=ROOT/'function'/(name+'.mcfunction');text=path.read_text(encoding='utf8')
    assert old in text,(name,old)
    put(name,text.replace(old,new))


def append(name,lines):
    put(name,(ROOT/'function'/(name+'.mcfunction')).read_text(encoding='utf8')+'\n'+'\n'.join(lines))


def controls():
    edit('player/join','scoreboard players set @s sgs_step 0','scoreboard players set @s sgs_step 0\nscoreboard players set @s sgs_headmode 0')
    edit('input/sync',f'execute if data entity {A} data.sgs.pending.id',f'execute if score @s sgs_headmode matches 1 run return run function sanguosha:targeting/heads\nexecute if data entity {A} data.sgs.pending.id')
    edit('input/sync','execute if score #hand_count sgs_ctx matches 9 run',f'execute unless score {C} sgs_phase matches 5 if score #hand_count sgs_ctx matches 9 run')
    edit('input/sync','execute unless score #hand_count sgs_ctx matches 9 run',f'execute if score {C} sgs_phase matches 5 run function sanguosha:input/menu_item with storage sanguosha:input\nexecute unless score #hand_count sgs_ctx matches 9 run')
    edit('input/dropped','function sanguosha:input/play with storage sanguosha:input dropped',f'execute if score {C} sgs_wait matches 0 if score {C} sgs_phase matches 5 run return run function sanguosha:input/q_discard\nfunction sanguosha:input/play with storage sanguosha:input dropped')
    edit('input/dropped','execute if data storage sanguosha:input dropped{menu:1b}', 'execute if score @s sgs_headmode matches 1 if data storage sanguosha:input dropped{menu:1b} run return run function sanguosha:targeting/cancel\nexecute if data storage sanguosha:input dropped{menu:1b}')
    put('input/q_discard',['function sanguosha:input/discard with storage sanguosha:input dropped','function sanguosha:input/sync'])
    put('input/f',[
        'data remove storage sanguosha:input dropped',
        'data modify storage sanguosha:input dropped set from entity @s equipment.offhand.components."minecraft:custom_data".sanguosha',
        'execute unless data storage sanguosha:input dropped run data modify storage sanguosha:input dropped set from entity @s Inventory[{Slot:-106b}].components."minecraft:custom_data".sanguosha',
        'item replace entity @s weapon.offhand from entity @s weapon.mainhand','item replace entity @s weapon.mainhand with minecraft:air',
        'scoreboard players set #mirror_ok sgs_ctx 0','function sanguosha:input/validate_mirror with storage sanguosha:input dropped',
        'execute unless score #mirror_ok sgs_ctx matches 1 run return run function sanguosha:input/sync',
        'execute if score @s sgs_headmode matches 1 run return run function sanguosha:targeting/finish',
        'function sanguosha:ui/end_turn','function sanguosha:input/sync',
    ])
    edit('ui/open','function sanguosha:ui/nonce','function sanguosha:targeting/maybe_heads\nexecute if score #heads_handled sgs_ctx matches 1 run return 1\nfunction sanguosha:ui/nonce')
    edit('ui/normal_controls',button('使用选中的牌',10),f'execute if score {C} sgs_phase matches 5 run return run function sanguosha:ui/discard_controls\n'+button('使用选中的牌',10))
    put('ui/discard_controls',[button('弃置选中的牌',11),'function sanguosha:ui/text '+js({'text':{'text':'弃牌阶段：手持牌按Q依次弃置，或在这里点选牌后弃置；弃到上限后自动继续。','color':'yellow'}})])
    edit('ui/discard_selected','function sanguosha:input/sync',f'function sanguosha:input/sync\nexecute if score {C} sgs_phase matches 5 run function sanguosha:ui/open')
    edit('input/stack_1',' 弃牌（仅限合法时机）',' 结束出牌／确认选人')
    for c in deck():
        if c['id']!=1:edit('input/stack_'+str(c['id']),' 弃牌（仅限合法时机）',' 结束出牌／确认选人')
        edit('input/stack_'+str(c['id']),' 使用／响应 · ',' 使用／响应；弃牌阶段弃置 · ')
    edit('hud/status','弃牌阶段：弃至手牌数不大于体力 · ','弃牌阶段：Q弃牌／第9格窗口弃牌 · ')
    # Q is an action, not always a play: the same physical card is discarded
    # directly when the authoritative phase is 5.
    for name in ('input/menu_item',):
        edit(name,'打开手牌窗口，使用技能、响应或结束回合。','打开手牌窗口；弃牌阶段可在窗口中选牌弃置。')


def zone_cards():
    # Reuse existing physical-card glyph strings; public zones use the
    # same row size and opaque option commands as the hidden hand grid.
    glyphs=json.loads((RP/'.source/sanguosha/glyph_manifest.json').read_text(encoding='utf8'))['dialog']['fragments']
    append('catalog/load',['data modify storage sanguosha:catalog public_glyphs set value '+js({'c'+str(c['id']):glyphs[f'{c["id"]:03}'] for c in deck()})])
    for kind in ('zone','horse'):
        put('ui/prompt_'+kind,[
            'scoreboard players set #option sgs_ctx 0',
            *([f'execute if data entity {T} data.sgs.hand[0] run function sanguosha:ui/hidden_hand'] if kind=='zone' else []),
            'data modify storage sanguosha:ui zone_cards set value []',
            *[f'execute if data entity {T} data.sgs.equipment.{slot}.id run function sanguosha:ui/zone_equipment {{zone:"{slot}"}}' for slot in (('weapon','armor','offhorse','defhorse') if kind=='zone' else ('offhorse','defhorse'))],
            'function sanguosha:ui/zone_row {name:"装备区"}',
            *([f'execute unless data storage sanguosha:runtime frame{{flags:1}} unless data storage sanguosha:runtime frame{{flags:2}} run function sanguosha:ui/zone_judges'] if kind=='zone' else []),
            'execute if score #option sgs_ctx matches 0 run '+button('已无可选牌 · 继续',13,'gray'),
        ])
    # One server-side ordinal per physical card. Nothing about its ID, name,
    # suit, rank or category is serialized into the private back grid.
    put('ui/hidden_hand',[
        f'data modify storage sanguosha:ui zone_cards set from entity {T} data.sgs.hand',
        'data modify storage sanguosha:ui zone_name set value "hand"',
        'function sanguosha:ui/zone_row {name:"手牌"}',
    ])
    put('ui/zone_equipment',[
        '$data modify storage sanguosha:ui zone_card set value {zone:"$(zone)",id:0,public:1b}',
        f'$data modify storage sanguosha:ui zone_card.id set from entity {T} data.sgs.equipment.$(zone).id',
        'data modify storage sanguosha:ui zone_cards append from storage sanguosha:ui zone_card',
    ])
    put('ui/zone_judges',[
        f'data modify storage sanguosha:ui zone_cards set from entity {T} data.sgs.judges',
        'data modify storage sanguosha:ui zone_name set value "judge"','function sanguosha:ui/zone_row {name:"判定区"}',
    ])
    put('ui/zone_row',[
        'execute unless data storage sanguosha:ui zone_cards[0] run return 0',
        '$function sanguosha:ui/text {text:{text:"$(name)",color:"gold"}}',
        'data modify storage sanguosha:ui back_options set value []','function sanguosha:ui/zone_map_loop',
        'data modify storage sanguosha:ui grid set value {text:"",extra:[]}',
        'scoreboard players set #back_row sgs_ctx 0','function sanguosha:ui/back_rows',
        'data modify storage sanguosha:ui dialog.body append value {type:"minecraft:plain_message",width:470,contents:{text:""}}',
        'data modify storage sanguosha:ui dialog.body[-1].contents set from storage sanguosha:ui grid',
    ])
    put('ui/zone_map_loop',[
        'execute unless data storage sanguosha:ui zone_cards[0] run return 0',
        'data modify storage sanguosha:ui option set value {id:0,zone:"hand"}',
        'data modify storage sanguosha:ui option.id set from storage sanguosha:ui zone_cards[0].id',
        'execute if data storage sanguosha:ui zone_cards[0].zone run data modify storage sanguosha:ui option.zone set from storage sanguosha:ui zone_cards[0].zone',
        'execute if data storage sanguosha:ui zone_cards[0].public run data modify storage sanguosha:ui option.public set value 1b',
        'execute if data storage sanguosha:ui zone_name run data modify storage sanguosha:ui option.zone set from storage sanguosha:ui zone_name',
        'execute if data storage sanguosha:ui option{zone:"judge"} run data modify storage sanguosha:ui option.public set value 1b',
        'execute if data storage sanguosha:ui zone_cards[0].as_kind run data modify storage sanguosha:ui option.as_kind set from storage sanguosha:ui zone_cards[0].as_kind',
        'data remove storage sanguosha:ui zone_cards[0]','function sanguosha:ui/zone_option','function sanguosha:ui/zone_map_loop',
    ])
    put('ui/zone_option',[
        'data modify storage sanguosha:ui back_option set value {command:0}',
        f'data modify entity {A} data.sgs.options append from storage sanguosha:ui option',
        'scoreboard players operation #ui_code sgs_ctx = #option sgs_ctx','scoreboard players add #ui_code sgs_ctx 500',
        f'execute store result storage sanguosha:ui back_allowed.code int 1 run scoreboard players get #ui_code sgs_ctx',
        f'data modify entity {A} data.sgs.allowed append from storage sanguosha:ui back_allowed',
        'scoreboard players operation #ui_code sgs_ctx += #ui_base sgs_ctx',
        'execute store result storage sanguosha:ui back_option.command int 1 run scoreboard players get #ui_code sgs_ctx',
        'execute if data storage sanguosha:ui option{public:1b} run data modify storage sanguosha:ui back_option.id set from storage sanguosha:ui option.id',
        'execute if data storage sanguosha:ui option{public:1b} if data storage sanguosha:ui option.as_kind run data modify storage sanguosha:ui back_option.as_kind set from storage sanguosha:ui option.as_kind',
        'data modify storage sanguosha:ui back_options append from storage sanguosha:ui back_option',
        'scoreboard players add #option sgs_ctx 1',
    ])
    put('ui/back_rows',[
        'scoreboard players set #back_slice sgs_ctx 0','function sanguosha:ui/back_slices',
        'scoreboard players add #back_row sgs_ctx 8',
        'execute store result score #back_total sgs_ctx run data get storage sanguosha:ui back_options',
        'execute if score #back_row sgs_ctx < #back_total sgs_ctx run function sanguosha:ui/back_rows',
    ])
    put('ui/back_slices',[
        'scoreboard players operation #back_index sgs_ctx = #back_row sgs_ctx',
        'execute store result storage sanguosha:ui back_cell.slice int 1 run scoreboard players get #back_slice sgs_ctx',
        *['function sanguosha:ui/back_cell']*8,
        'data modify storage sanguosha:ui grid.extra append value '+js({'text':'\n'}),
        'scoreboard players add #back_slice sgs_ctx 1','execute if score #back_slice sgs_ctx matches ..7 run function sanguosha:ui/back_slices',
    ])
    put('ui/back_cell',[
        'execute store result storage sanguosha:ui back_cell.index int 1 run scoreboard players get #back_index sgs_ctx',
        'function sanguosha:ui/back_read with storage sanguosha:ui back_cell','scoreboard players add #back_index sgs_ctx 1',
    ])
    put('ui/back_read',[
        '$execute unless data storage sanguosha:ui back_options[$(index)] run return 0',
        'data remove storage sanguosha:ui back_cell.id',
        'data remove storage sanguosha:ui back_cell.as_kind',
        '$data modify storage sanguosha:ui back_cell.command set from storage sanguosha:ui back_options[$(index)].command',
        '$execute if data storage sanguosha:ui back_options[$(index)].id run data modify storage sanguosha:ui back_cell.id set from storage sanguosha:ui back_options[$(index)].id',
        '$execute if data storage sanguosha:ui back_options[$(index)].as_kind run data modify storage sanguosha:ui back_cell.as_kind set from storage sanguosha:ui back_options[$(index)].as_kind',
        'execute if data storage sanguosha:ui back_cell.id run return run function sanguosha:ui/public_fragment with storage sanguosha:ui back_cell',
        'function sanguosha:ui/back_fragment with storage sanguosha:ui back_cell',
    ])
    put('ui/public_fragment',[
        '$data modify storage sanguosha:ui fragment set value '+js({'text':'','font':'card:sanguosha/dialog','color':'white','shadow_color':0,
            'click_event':{'action':'run_command','command':'trigger sgs_ui set $(command)'},
            'hover_event':{'action':'show_text','value':{'text':'公开区域的牌','color':'yellow'}}}),
        '$data modify storage sanguosha:ui fragment.text set from storage sanguosha:catalog public_glyphs.c$(id)[$(slice)]',
        '$data modify storage sanguosha:ui fragment.hover_event.value set from storage sanguosha:catalog messages.cards.c$(id).hover_event.value',
        'execute if data storage sanguosha:ui back_cell.as_kind run function sanguosha:ui/public_judge_hover with storage sanguosha:ui back_cell',
        'data modify storage sanguosha:ui grid.extra append from storage sanguosha:ui fragment',
    ])
    put('ui/public_judge_hover',[
        # Guose retains its physical diamond card. Explain its effective delayed
        # trick as well, while selecting/removing the actual underlying card.
        '$execute store result score #public_base_kind sgs_ctx run data get storage sanguosha:catalog cards[{id:$(id)}].kind',
        '$execute if score #public_base_kind sgs_ctx matches $(as_kind) run return 0',
        '$data modify storage sanguosha:ui judge_type set from storage sanguosha:catalog messages.types.t$(as_kind)',
        'data modify storage sanguosha:ui original_hover set from storage sanguosha:ui fragment.hover_event.value',
        'data modify storage sanguosha:ui fragment.hover_event.value set value {text:"判定区：",color:"yellow",extra:[]}',
        'data modify storage sanguosha:ui fragment.hover_event.value.extra append from storage sanguosha:ui judge_type',
        'data modify storage sanguosha:ui fragment.hover_event.value.extra append value '+js({'text':'\n','color':'white'}),
        'data modify storage sanguosha:ui fragment.hover_event.value.extra append from storage sanguosha:ui judge_type.hover_event.value',
        'data modify storage sanguosha:ui fragment.hover_event.value.extra append value '+js({'text':'\n原牌：','color':'gray'}),
        'data modify storage sanguosha:ui fragment.hover_event.value.extra append from storage sanguosha:ui original_hover',
    ])
    put('ui/back_fragment',[
        f'$execute if predicate {{condition:"minecraft:value_check",value:$(slice),range:{i}}} run data modify storage sanguosha:ui grid.extra append value '+js({'text':chr(0xE100+i)+chr(0xF100+i),'font':'card:sanguosha/back_dialog','color':'white','shadow_color':0,'click_event':{'action':'run_command','command':'trigger sgs_ui set $(command)'},'hover_event':{'action':'show_text','value':{'text':'选择这张牌','color':'yellow'}}}) for i in range(8)
    ])
    edit('ui/dispatch','matches 500..599','matches 500..699')
    # These skill prompts deliberately only expose the zones they can access.
    edit('ui/prompt_zone','data modify storage sanguosha:ui zone_cards set value []','data remove storage sanguosha:ui zone_name\ndata modify storage sanguosha:ui zone_cards set value []')
    edit('ui/prompt_horse','data modify storage sanguosha:ui zone_cards set value []','data remove storage sanguosha:ui zone_name\ndata modify storage sanguosha:ui zone_cards set value []')
    edit('ui/prompt_zone',f'execute if data entity {T} data.sgs.equipment.weapon.id',f'execute unless data storage sanguosha:runtime frame{{flags:2}} if data entity {T} data.sgs.equipment.weapon.id')
    for slot in ('armor','offhorse','defhorse'):
        edit('ui/prompt_zone',f'execute if data entity {T} data.sgs.equipment.{slot}.id',f'execute unless data storage sanguosha:runtime frame{{flags:2}} if data entity {T} data.sgs.equipment.{slot}.id')
    # Deferred queue entries keep multiple Tuxi victims isolated and restartable.
    put('skill/apply_tuxi',[
        'data modify storage sanguosha:runtime tuxi_targets set from storage sanguosha:runtime frame.targets',
        'function sanguosha:skill/tuxi_loop','function sanguosha:feedback/skill {key:"tuxi"}',
    ])
    put('skill/tuxi_one',[
        'data modify storage sanguosha:runtime queued set from storage sanguosha:runtime frame',
        '$data modify storage sanguosha:runtime queued.target set value $(seat)',
        'data modify storage sanguosha:runtime queued.source set from storage sanguosha:runtime frame.actor',
        'data modify storage sanguosha:runtime queued.fn set value "sanguosha:skill/tuxi_pick"',
        f'data modify entity {C} data.sgs.queue append from storage sanguosha:runtime queued',
    ])
    put('skill/tuxi_pick',[
        f'execute unless data entity {T} data.sgs.hand[0] run return 0',
        'data modify storage sanguosha:runtime frame.flags set value 2','data modify storage sanguosha:runtime frame.kind set value 9',
        *prompt('zone','突袭：选择对方的一张手牌牌背。','response/zone','engine/noop',actor='$(actor)'),
    ])


def targets():
    edit('ui/targets',f'execute as {B}',f'execute if score {C} sgs_aimmode matches 1 run return 0\nexecute as {B}')
    put('ui/target_button',[
        'data modify storage sanguosha:ui target_entry set value {seat:0,profile:{},name:{text:""}}',
        'execute store result storage sanguosha:ui target_entry.seat int 1 run scoreboard players get @s sgs_seat',
        'data modify storage sanguosha:ui target_entry.profile set from entity @s data.sgs.profile',
        'data modify storage sanguosha:ui target_entry.name set from entity @s data.sgs.name',
        f'execute as {O} run function sanguosha:ui/target_component with storage sanguosha:ui target_entry',
    ])
    put('ui/target_component',[
        '$data modify storage sanguosha:ui target_line set value {text:"",color:"white",extra:[{object:"player",player:$(profile),hat:true},{text:" "},$(name)]}',
        f'$execute if score {C} sgs_wait matches 0 if score @s sgs_pick matches $(seat) run data modify storage sanguosha:ui target_line.color set value "yellow"',
        f'$execute if data entity {C} data.sgs.prompt.target_objects[{{seat:$(seat)}}] run data modify storage sanguosha:ui target_line.color set value "yellow"',
        'scoreboard players operation #ui_code sgs_ctx = #ui_base sgs_ctx','$scoreboard players add #ui_code sgs_ctx $(seat)','scoreboard players add #ui_code sgs_ctx 400',
        'execute store result storage sanguosha:ui target_command.command int 1 run scoreboard players get #ui_code sgs_ctx',
        'function sanguosha:ui/target_command with storage sanguosha:ui target_command',
        'data modify storage sanguosha:ui dialog.body append value {type:"minecraft:plain_message",width:470,contents:{text:""}}',
        'data modify storage sanguosha:ui dialog.body[-1].contents set from storage sanguosha:ui target_line',
    ])
    edit('ui/target_component','scoreboard players add #ui_code sgs_ctx 400','scoreboard players add #ui_code sgs_ctx 400\nscoreboard players operation #target_allowed sgs_ctx = #ui_code sgs_ctx\nscoreboard players operation #target_allowed sgs_ctx -= #ui_base sgs_ctx\nexecute store result storage sanguosha:ui target_allowed.code int 1 run scoreboard players get #target_allowed sgs_ctx\ndata modify entity '+A+' data.sgs.allowed append from storage sanguosha:ui target_allowed')
    put('ui/target_command',[
        '$data modify storage sanguosha:ui target_line.click_event set value {action:"run_command",command:"trigger sgs_ui set $(command)"}',
        'function sanguosha:ui/target_style {path:"target_line"}',
    ])
    # Player display names retain vanilla chat click events and team colors.
    # Override the effective style on every descendant, including the name's
    # own /tell suggestion, so the visible text selects the same seat as its icon.
    put('ui/target_style',[
        '$data modify storage sanguosha:ui $(path).color set from storage sanguosha:ui target_line.color',
        '$data modify storage sanguosha:ui $(path).click_event set from storage sanguosha:ui target_line.click_event',
        '$execute if data storage sanguosha:ui $(path).extra[0] run function sanguosha:ui/target_style_children {path:"$(path).extra",index:0}',
    ])
    put('ui/target_style_children',[
        '$execute unless data storage sanguosha:ui $(path)[$(index)] run return 0',
        '$function sanguosha:ui/target_style {path:"$(path)[$(index)]"}',
        '$scoreboard players set #style_next sgs_ctx $(index)',
        'scoreboard players add #style_next sgs_ctx 1',
        '$data modify storage sanguosha:ui style_next set value {path:"$(path)",index:0}',
        'execute store result storage sanguosha:ui style_next.index int 1 run scoreboard players get #style_next sgs_ctx',
        'function sanguosha:ui/target_style_children with storage sanguosha:ui style_next',
    ])
    edit('ui/click_target','scoreboard players operation @s sgs_aim = #target sgs_ctx','scoreboard players set #same_target sgs_ctx 0\nexecute if score @s sgs_pick = #target sgs_ctx run scoreboard players set #same_target sgs_ctx 1\nscoreboard players operation @s sgs_pick = #target sgs_ctx\nexecute if score #same_target sgs_ctx matches 1 run scoreboard players set @s sgs_pick 0\nscoreboard players operation @s sgs_aim = @s sgs_pick')
    edit('ui/play_selected','function sanguosha:input/play with storage sanguosha:input dropped','execute if score @s sgs_pick matches 1.. run scoreboard players operation @s sgs_aim = @s sgs_pick\nfunction sanguosha:input/play with storage sanguosha:input dropped\nscoreboard players set @s sgs_pick 0')
    # Preserve the existing special submissions; replace only skill target toggling.
    path=ROOT/'function/ui/prompt_target.mcfunction';body=path.read_text(encoding='utf8')
    body=body[:body.index('data modify storage sanguosha:ui picked.object')]+ 'function sanguosha:targeting/toggle_prompt with storage sanguosha:ui picked\nfunction sanguosha:system/bump\nfunction sanguosha:ui/open\n'
    put('ui/prompt_target',body)
    put('targeting/toggle_prompt',[
        'data modify storage sanguosha:ui picked.object set value {seat:0}','$data modify storage sanguosha:ui picked.object.seat set value $(seat)',
        'scoreboard players set #already sgs_ctx 0',
        f'$execute if data entity {C} data.sgs.prompt.target_objects[{{seat:$(seat)}}] run scoreboard players set #already sgs_ctx 1',
        f'$execute if score #already sgs_ctx matches 1 run data remove entity {C} data.sgs.prompt.target_objects[{{seat:$(seat)}}]',
        f'execute if score #already sgs_ctx matches 0 run data modify entity {C} data.sgs.prompt.target_objects append from storage sanguosha:ui picked.object',
        'scoreboard players set #target_limit sgs_ctx 1',
        f'execute if data entity {C} data.sgs.prompt.spec.max_targets store result score #target_limit sgs_ctx run data get entity {C} data.sgs.prompt.spec.max_targets',
        'function sanguosha:targeting/trim_prompt',
        f'data modify entity {C} data.sgs.prompt.targets set value []',f'data modify entity {C} data.sgs.prompt.targets append from entity {C} data.sgs.prompt.target_objects[].seat',
    ])
    put('targeting/trim_prompt',[
        f'execute store result score #target_count sgs_ctx run data get entity {C} data.sgs.prompt.target_objects',
        'execute if score #target_count sgs_ctx <= #target_limit sgs_ctx run return 0',
        f'data remove entity {C} data.sgs.prompt.target_objects[0]','function sanguosha:targeting/trim_prompt',
    ])
    put('targeting/maybe_heads',[
        'scoreboard players set #heads_handled sgs_ctx 0',
        f'execute unless score {C} sgs_aimmode matches 1 run return 0',
        f'execute unless score {C} sgs_wait matches 1 run return 0',
        f'execute unless score @s sgs_seat = {C} sgs_need run return 0',
        f'execute if data entity {C} data.sgs.prompt{{prompt_kind:"skill_select"}} run function sanguosha:targeting/check_costs',
        f'execute if data entity {C} data.sgs.prompt{{prompt_kind:"collateral_target"}} run scoreboard players set #heads_handled sgs_ctx 1',
        f'execute if data entity {C} data.sgs.prompt{{prompt_kind:"team_unit"}} run scoreboard players set #heads_handled sgs_ctx 1',
        'execute unless score #heads_handled sgs_ctx matches 1 run return 0',
        f'execute unless data entity {C} data.sgs.prompt.target_objects run data modify entity {C} data.sgs.prompt.target_objects set value []',
        f'execute unless data entity {C} data.sgs.prompt.targets run data modify entity {C} data.sgs.prompt.targets set value []',
        'scoreboard players set @s sgs_headmode 1',
        f'scoreboard players operation @s sgs_prompt_epoch = {C} sgs_epoch',
        'dialog clear @s','function sanguosha:input/sync','function sanguosha:targeting/head_hint',
    ])
    put('targeting/check_costs',[
        f'execute if data entity {C} data.sgs.prompt.spec{{max_targets:0}} run return 0',
        f'execute store result score #selected_costs sgs_ctx run data get entity {C} data.sgs.prompt.selected',
        f'execute store result score #minimum_costs sgs_ctx run data get entity {C} data.sgs.prompt.spec.min_cards',
        f'execute store result score #maximum_costs sgs_ctx run data get entity {C} data.sgs.prompt.spec.max_cards',
        'execute if score #maximum_costs sgs_ctx > #minimum_costs sgs_ctx unless score @s sgs_headmode matches 2 run return 0',
        'execute if score #selected_costs sgs_ctx >= #minimum_costs sgs_ctx run scoreboard players set #heads_handled sgs_ctx 1',
    ])
    put('targeting/begin_heads',['scoreboard players set @s sgs_headmode 2','function sanguosha:ui/open'])
    append('ui/dispatch',['execute if score #code sgs_ctx matches 18 run return run function sanguosha:targeting/begin_heads'])
    edit('ui/confirm',f'data modify storage sanguosha:runtime frame set from entity {C} data.sgs.prompt',
         f'execute if score {C} sgs_aimmode matches 1 unless score @s sgs_headmode matches 1 if data entity {C} data.sgs.prompt{{prompt_kind:"skill_select"}} unless data entity {C} data.sgs.prompt.spec{{max_targets:0}} run return run function sanguosha:targeting/begin_heads\n'+f'data modify storage sanguosha:runtime frame set from entity {C} data.sgs.prompt')
    for name in ('ui/prompt_skill_select','ui/prompt_yiji'):
        edit(name,'run function sanguosha:ui/targets',f'if score {C} sgs_aimmode matches 0 run function sanguosha:ui/targets')
        append(name,['function sanguosha:ui/text '+js({'text':{'text':'头颅模式：选好所需材料牌后切换到快捷栏选人；Q选择／再次Q取消，F确认，第9格Q取消。','color':'yellow'}})])
        append(name,[f'execute if score {C} sgs_aimmode matches 1 unless data entity {C} data.sgs.prompt.spec{{max_targets:0}} run '+button('选择玩家头颅',18)])
    edit('targeting/start','function sanguosha:input/sync','scoreboard players set @s sgs_headmode 1\n'+f'data modify entity {A} data.sgs.pending.target_objects set value []\n'+f'data modify entity {A} data.sgs.pending.targets set value []\nfunction sanguosha:input/sync\nfunction sanguosha:targeting/head_hint')
    edit('targeting/start','手持玩家头颅可查看姓名，使用出牌键确认目标；手牌尚未扣除。','Q选择头颅，再次Q取消；F确认。第9格Q取消选人；确认前不扣牌。')
    put('targeting/confirm',[
        '$data modify storage sanguosha:ui picked set value {seat:$(target)}',
        f'execute if score {C} sgs_wait matches 1 run function sanguosha:targeting/toggle_prompt with storage sanguosha:ui picked',
        f'execute if score {C} sgs_wait matches 0 run function sanguosha:targeting/toggle_pending with storage sanguosha:ui picked',
        'function sanguosha:system/bump',f'scoreboard players operation @s sgs_prompt_epoch = {C} sgs_epoch',
        'function sanguosha:input/sync','function sanguosha:targeting/head_hint',
    ])
    put('targeting/toggle_pending',[
        f'execute unless data entity {A} data.sgs.pending.id run return 0',
        'scoreboard players set #already sgs_ctx 0',
        f'$execute if data entity {A} data.sgs.pending.target_objects[{{seat:$(seat)}}] run scoreboard players set #already sgs_ctx 1',
        f'data modify entity {A} data.sgs.pending.target_objects set value []',
        f'$execute if score #already sgs_ctx matches 0 run data modify entity {A} data.sgs.pending.target_objects append value {{seat:$(seat)}}',
        f'data modify entity {A} data.sgs.pending.targets set value []',f'data modify entity {A} data.sgs.pending.targets append from entity {A} data.sgs.pending.target_objects[].seat',
    ])
    put('targeting/finish',[
        f'execute if score {C} sgs_wait matches 1 run return run function sanguosha:targeting/finish_prompt',
        f'execute unless data entity {A} data.sgs.pending.targets[0] run return run '+msg('先用Q选择一个玩家头颅，再按F确认。'),
        f'data modify storage sanguosha:runtime frame set from entity {A} data.sgs.pending',
        'data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.targets[0]',
        'function sanguosha:queue/context with storage sanguosha:runtime frame','function sanguosha:rules/validate with storage sanguosha:runtime frame',
        'execute unless score #legal sgs_ctx matches 1 run return run function sanguosha:input/sync',
        f'data remove entity {A} data.sgs.pending','scoreboard players set @s sgs_headmode 0',
        'function sanguosha:action/commit with storage sanguosha:runtime frame','function sanguosha:input/sync',
    ])
    put('targeting/finish_prompt',[
        f'execute if data entity {C} data.sgs.prompt{{prompt_kind:"skill_select"}} run return run function sanguosha:ui/confirm',
        f'execute unless data entity {C} data.sgs.prompt.targets[0] run return run '+msg('请先Q选择目标，再按F确认。'),
        f'data modify storage sanguosha:ui picked.seat set from entity {C} data.sgs.prompt.targets[0]',
        f'execute if data entity {C} data.sgs.prompt{{prompt_kind:"collateral_target"}} run return run function sanguosha:ui/collateral_target with storage sanguosha:ui picked',
        f'execute if data entity {C} data.sgs.prompt{{prompt_kind:"team_unit"}} run function sanguosha:team/choose_unit with storage sanguosha:ui picked',
    ])
    put('targeting/cancel',[
        'scoreboard players set @s sgs_headmode 0',f'data remove entity {A} data.sgs.pending',
        f'execute if score {C} sgs_wait matches 1 if score @s sgs_seat = {C} sgs_need run function sanguosha:prompt/pass',
        'function sanguosha:input/sync',
    ])
    put('targeting/head_hint',[
        'data modify storage sanguosha:ui head_hint set value {text:"已选：",color:"yellow",extra:[]}',
        f'data modify storage sanguosha:ui selected_targets set from entity {A} data.sgs.pending.targets',
        f'execute if score {C} sgs_wait matches 1 run data modify storage sanguosha:ui selected_targets set from entity {C} data.sgs.prompt.targets',
        f'execute as {B} run function sanguosha:targeting/hint_name',
        'data modify storage sanguosha:ui head_hint.extra append value '+js({'text':' · Q选择／取消 · F确认 · 第9格Q取消','color':'white'}),
        'title @s actionbar {nbt:"head_hint",storage:"sanguosha:ui",interpret:true}',
    ])
    put('targeting/hint_name',[
        'execute store result storage sanguosha:ui hint_seat.seat int 1 run scoreboard players get @s sgs_seat',
        'function sanguosha:targeting/hint_selected with storage sanguosha:ui hint_seat',
    ])
    # NBT integer membership is expressed via a short object list, not a list
    # index: actual sparse seat numbers are never compressed.
    put('targeting/hint_selected',[
        f'$execute if data entity {A} data.sgs.pending.target_objects[{{seat:$(seat)}}] run data modify storage sanguosha:ui head_hint.extra append from entity @s data.sgs.name',
        f'$execute if data entity {C} data.sgs.prompt.target_objects[{{seat:$(seat)}}] run data modify storage sanguosha:ui head_hint.extra append from entity @s data.sgs.name',
        f'$execute if data entity {A} data.sgs.pending.target_objects[{{seat:$(seat)}}] run data modify storage sanguosha:ui head_hint.extra append value {{text:" "}}',
        f'$execute if data entity {C} data.sgs.prompt.target_objects[{{seat:$(seat)}}] run data modify storage sanguosha:ui head_hint.extra append value {{text:" "}}',
    ])
    edit('input/tick','scoreboard players add @s sgs_step 1','execute if score @s sgs_headmode matches 1 run function sanguosha:targeting/head_hint\nscoreboard players add @s sgs_step 1')
    edit('prompt/close',f'data remove entity {C} data.sgs.prompt',f'execute as {U} if score @s sgs_seat = {C} sgs_need run scoreboard players set @s sgs_headmode 0\n'+f'data remove entity {C} data.sgs.prompt')
    edit('ui/cancel_selection',f'data remove entity {A} data.sgs.pending','scoreboard players set @s sgs_headmode 0\n'+f'data remove entity {A} data.sgs.pending')
    edit('ui/cancel_selection','scoreboard players set @s sgs_cast 0','scoreboard players set @s sgs_cast 0\nscoreboard players set @s sgs_pick 0')


RESPONSE_KINDS=('jink','slash','duel','nullification','rescue','guicai','fire_show','fire_cost','collateral_slash','blade_slash','double_sword')


def responses():
    put('response/available',[
        'scoreboard players set #response_known sgs_ctx 0','scoreboard players set #can_respond sgs_ctx 0',
        'scoreboard players set #lord_available sgs_ctx 0',
        f'data modify storage sanguosha:runtime frame set from entity {C} data.sgs.prompt',
        'function sanguosha:queue/context with storage sanguosha:runtime frame',
        *[f'execute if data storage sanguosha:runtime frame{{prompt_kind:"{kind}"}} run scoreboard players set #response_known sgs_ctx 1' for kind in RESPONSE_KINDS],
        'execute unless score #response_known sgs_ctx matches 1 run return 0',
        'data modify storage sanguosha:response cards set value []','data modify storage sanguosha:response equipment set value []',
        'scoreboard players set #collect_response sgs_ctx 1','function sanguosha:response/scan_part',
        'function sanguosha:response/noncard',
    ])
    for kind in ('rescue','slash','duel'):
        path=ROOT/'function'/f'ui/prompt_{kind}.mcfunction'
        lines=path.read_text(encoding='utf8').splitlines()
        put(f'ui/prompt_{kind}',[line for line in lines if not line.endswith('run function sanguosha:ui/equipment')])
    put('response/scan_part',[
        f'data modify storage sanguosha:response scan set from entity {A} data.sgs.hand',
        'function sanguosha:response/scan_loop',
        *[f'execute if data entity {A} data.sgs.equipment.{slot}.id run function sanguosha:response/scan_equipment {{slot:"{slot}"}}' for slot in ('weapon','armor','offhorse','defhorse')],
        'function sanguosha:response/spear_possible',
    ])
    put('response/scan_loop',[
        'execute unless data storage sanguosha:response scan[0] run return 0',
        'data modify storage sanguosha:runtime response set from storage sanguosha:response scan[0]',
        'data modify storage sanguosha:runtime response.zone set value "hand"',
        'data remove storage sanguosha:response scan[0]','scoreboard players set #eligible sgs_ctx 0','function sanguosha:response/eligibility',
        'execute if score #eligible sgs_ctx matches 1 run scoreboard players set #can_respond sgs_ctx 1',
        'execute if score #eligible sgs_ctx matches 1 if score #collect_response sgs_ctx matches 1 run data modify storage sanguosha:response cards append from storage sanguosha:runtime response',
        'function sanguosha:response/scan_loop',
    ])
    put('response/scan_equipment',[
        f'$data modify storage sanguosha:runtime response set from entity {A} data.sgs.equipment.$(slot)',
        '$data modify storage sanguosha:runtime response.zone set value "$(slot)"',
        'scoreboard players set #eligible sgs_ctx 0','function sanguosha:response/eligibility',
        # Ordinary printed jink/slash/peach are never equipment. Only explicit
        # zone-capable conversion skills can spend an equipment card here.
        'execute if score #eligible sgs_ctx matches 1 run scoreboard players set #can_respond sgs_ctx 1',
        'execute if score #eligible sgs_ctx matches 1 if score #collect_response sgs_ctx matches 1 run data modify storage sanguosha:response equipment append from storage sanguosha:runtime response',
    ])
    put('response/spear_possible',[
        f'execute unless data entity {A} data.sgs.equipment.weapon{{key:"spear"}} run return 0',
        f'execute unless data entity {A} data.sgs.hand[1] run return 0',
        *[f'execute if data storage sanguosha:runtime frame{{prompt_kind:"{kind}"}} run scoreboard players set #can_respond sgs_ctx 1' for kind in ('slash','duel','collateral_slash','blade_slash')],
    ])
    put('response/noncard',[
        f'execute if data storage sanguosha:runtime frame{{prompt_kind:"jink",ignore_armor:0}} unless data storage sanguosha:runtime frame{{diagram_used:1}} if data entity {A} data.sgs.equipment.armor{{key:"eight_diagram"}} run scoreboard players set #can_respond sgs_ctx 1',
        f'execute unless score {C} sgs_mode matches 0 run return 0',
        f'execute unless score {A} sgs_role matches 1 run return 0',
        'execute if data storage sanguosha:runtime frame{lord_used:1} run return 0',
        'data remove storage sanguosha:response kingdom',
        f'execute if data storage sanguosha:runtime frame{{prompt_kind:"jink"}} if score {A} sgs_hero matches 1 run data modify storage sanguosha:response kingdom set value "wei"',
        *[f'execute if data storage sanguosha:runtime frame{{prompt_kind:"{kind}"}} if score {A} sgs_hero matches 8 run data modify storage sanguosha:response kingdom set value "shu"' for kind in ('slash','duel')],
        'execute unless data storage sanguosha:response kingdom run return 0',
        'data modify storage sanguosha:response parent set from storage sanguosha:runtime frame',
        f'execute store result score #response_owner sgs_ctx run scoreboard players get {A} sgs_seat',
        'scoreboard players set #collect_response sgs_ctx 0',
        'scoreboard players operation #own_response sgs_ctx = #can_respond sgs_ctx','scoreboard players set #can_respond sgs_ctx 0',
        f'execute as {B} if score @s sgs_alive matches 1 unless score @s sgs_seat = #response_owner sgs_ctx run function sanguosha:response/helper_candidate with storage sanguosha:response',
        'scoreboard players operation #lord_available sgs_ctx = #can_respond sgs_ctx','scoreboard players operation #can_respond sgs_ctx > #own_response sgs_ctx',
        'data modify storage sanguosha:runtime frame set from storage sanguosha:response parent',
        'function sanguosha:queue/context with storage sanguosha:runtime frame',
    ])
    put('response/helper_candidate',[
        '$execute unless data entity @s data.sgs.kingdom{key:"$(kingdom)"} run return 0',
        f'tag {A} remove sgs.actor','tag @s add sgs.actor','function sanguosha:response/scan_part',
        # lord/ask creates a fresh response window with ignore_armor=0 for
        # the helper, even when Qinggang ignored the lord's own armor.
        f'execute if data storage sanguosha:runtime frame{{prompt_kind:"jink"}} if data entity {A} data.sgs.equipment.armor{{key:"eight_diagram"}} run scoreboard players set #can_respond sgs_ctx 1',
    ])
    put('input/prepare_prompt',[
        'function sanguosha:response/available',
        'execute if score #response_known sgs_ctx matches 1 if score #can_respond sgs_ctx matches 0 run return run function sanguosha:response/unavailable',
        'function sanguosha:ui/open',
    ])
    put('response/unavailable',[
        'scoreboard players set #delay_response sgs_ctx 0',
        *[f'execute if data storage sanguosha:runtime frame{{prompt_kind:"{kind}"}} run scoreboard players set #delay_response sgs_ctx 1' for kind in ('jink','slash','duel','collateral_slash','blade_slash')],
        'execute unless score #delay_response sgs_ctx matches 1 run return run function sanguosha:response/auto_pass',
        f'execute unless data entity {C} data.sgs.prompt.auto_pass_ticks run data modify entity {C} data.sgs.prompt.auto_pass_ticks set value 20',
        f'scoreboard players operation @s sgs_prompt_epoch = {C} sgs_epoch',
        'dialog clear @s',
    ])
    edit('engine/tick','function sanguosha:system/context',
         'function sanguosha:system/context\n'+f'execute if score {C} sgs_wait matches 1 if data entity {C} data.sgs.prompt.auto_pass_ticks run function sanguosha:response/delay_tick')
    put('response/delay_tick',[
        f'execute store result score #auto_pass_ticks sgs_ctx run data get entity {C} data.sgs.prompt.auto_pass_ticks',
        'scoreboard players remove #auto_pass_ticks sgs_ctx 1',
        f'execute store result entity {C} data.sgs.prompt.auto_pass_ticks int 1 run scoreboard players get #auto_pass_ticks sgs_ctx',
        f'execute if score #auto_pass_ticks sgs_ctx matches ..0 as {U} if score @s sgs_seat = {C} sgs_need run function sanguosha:response/delay_finish',
    ])
    put('response/delay_finish',[
        # The current prompt owns the timer. Recheck conversions/armour before
        # declining so a new legal response can still open its normal window.
        'function sanguosha:response/available',
        'execute if score #can_respond sgs_ctx matches 0 run return run function sanguosha:response/auto_pass',
        f'data remove entity {C} data.sgs.prompt.auto_pass_ticks',
        'function sanguosha:ui/open',
    ])
    # Prompt continuations often create another prompt. Timer metadata belongs
    # only to the original response and must not reach damage, rescue or skills.
    edit('prompt/close',f'data modify storage sanguosha:runtime prompt set from entity {C} data.sgs.prompt',
         f'data modify storage sanguosha:runtime prompt set from entity {C} data.sgs.prompt\ndata remove storage sanguosha:runtime prompt.auto_pass_ticks')
    put('response/auto_pass',['dialog clear @s','function sanguosha:prompt/pass','function sanguosha:input/sync'])
    edit('input/tick',f'unless score @s sgs_prompt_epoch = {C} sgs_epoch run function sanguosha:ui/open',f'unless score @s sgs_prompt_epoch = {C} sgs_epoch run function sanguosha:input/prepare_prompt')
    edit('ui/hand','function sanguosha:ui/card_grid',
        f'execute if score {C} sgs_wait matches 1 if score @s sgs_seat = {C} sgs_need run function sanguosha:ui/response_hand\nfunction sanguosha:ui/card_grid')
    put('ui/response_hand',[
        'function sanguosha:response/available',
        'execute if score #response_known sgs_ctx matches 1 run data modify storage sanguosha:ui cards set from storage sanguosha:response cards',
    ])
    for kind in RESPONSE_KINDS:
        path=ROOT/'function'/f'ui/prompt_{kind}.mcfunction'
        text=path.read_text(encoding='utf8')
        text=text.replace(f'if data entity {A} data.sgs.equipment.weapon{{key:"spear"}} run',f'if data entity {A} data.sgs.equipment.weapon{{key:"spear"}} if data entity {A} data.sgs.hand[1] run')
        text=text.replace(f'unless data entity {C} data.sgs.prompt{{lord_used:1}} run',f'unless data entity {C} data.sgs.prompt{{lord_used:1}} if score #lord_available sgs_ctx matches 1 run')
        put('ui/prompt_'+kind,text)
        append('ui/prompt_'+kind,[
            'function sanguosha:response/available',
            'data modify storage sanguosha:ui response_equipment set from storage sanguosha:response equipment',
            'function sanguosha:ui/response_equipment',
        ])
    put('ui/response_equipment',[
        'execute unless data storage sanguosha:ui response_equipment[0] run return 0',
        'data modify storage sanguosha:ui equipped set from storage sanguosha:ui response_equipment[0]',
        'data remove storage sanguosha:ui response_equipment[0]',
        'function sanguosha:ui/equipment_label with storage sanguosha:ui equipped','function sanguosha:ui/response_equipment',
    ])


def feedback():
    put('feedback/prompt_notice',[
        'title @s times 0 70 10','$title @s subtitle $(prompt_text)','title @s title {text:" "}',
    ])
    # Respect the local zero music slider without changing the user's client
    # settings; the game's optional BGM uses the records channel at low volume.
    edit('audio/start_music','music @s ~ ~ ~ 0.22','record @s ~ ~ ~ 0.16')
    edit('audio/stop_music','stopsound @s music card:sanguosha.system.background','stopsound @s music card:sanguosha.system.background\nstopsound @s record card:sanguosha.system.background')
    # Normal UI/session refresh also restores players; it must not restart BGM.
    # Reload recovery owns the explicit audio restart instead.
    append('system/restore',[f'execute as {U} run function sanguosha:audio/stop_music',f'execute as {U} run function sanguosha:audio/tick'])
    append('feedback/card',['function sanguosha:fx/card'])
    append('feedback/skill',[
        f'execute if entity {T} run function sanguosha:feedback/skill_target',
    ])
    edit('combat/offer_liuli',f'execute unless data entity {T} data.sgs.hand[0]',
         f'scoreboard players set #redirect_candidates sgs_ctx 0\nexecute as {B} if score @s sgs_alive matches 1 unless score @s sgs_seat = {T} sgs_seat unless score @s sgs_seat = {S} sgs_seat run scoreboard players add #redirect_candidates sgs_ctx 1\nexecute if score #redirect_candidates sgs_ctx matches 0 run return 0\nexecute unless data entity {T} data.sgs.hand[0]')
    put('feedback/skill_target',[
        f'scoreboard players operation #victim sgs_ctx = {T} sgs_seat',
        'data modify storage sanguosha:fx subtitle set value {text:"你被技能选中：",color:"light_purple",extra:[]}',
        'data modify storage sanguosha:fx subtitle.extra append value {nbt:"announced_skill.name",storage:"sanguosha:runtime"}',
        f'execute as {U} if score @s sgs_seat = #victim sgs_ctx at @s run function sanguosha:feedback/target_player',
    ])
    put('feedback/target_player',[
        'title @s times 0 60 10','title @s subtitle {nbt:"subtitle",storage:"sanguosha:fx",interpret:true}','title @s title {text:" "}',
        'particle minecraft:enchanted_hit ~ ~1 ~ 0.25 0.4 0.25 0.02 12 force',
        'playsound minecraft:block.note_block.chime master @s ~ ~ ~ 0.25 1.4',
    ])
    append('feedback/damage',[
        'data modify storage sanguosha:fx damage set from storage sanguosha:runtime frame',
        'data modify storage sanguosha:fx subtitle set value {text:"受到伤害",color:"red"}',
        f'execute as {U} if score @s sgs_seat = #effect_seat sgs_ctx at @s run function sanguosha:feedback/element_damage with storage sanguosha:fx damage',
    ])
    put('feedback/element_damage',[
        'title @s times 0 45 10','$title @s subtitle {text:"受到 $(amount) 点伤害",color:"red"}','title @s title {text:" "}',
        'particle minecraft:crit ~ ~1 ~ 0.3 0.4 0.3 0.06 18 force',
        'execute if data storage sanguosha:fx damage{element:"fire"} run particle minecraft:flame ~ ~1 ~ 0.3 0.5 0.3 0.025 24 force',
        'execute if data storage sanguosha:fx damage{element:"thunder"} run particle minecraft:electric_spark ~ ~1 ~ 0.35 0.5 0.35 0.12 30 force',
    ])
    # A particle bolt cannot ignite the table, hurt Minecraft entities or mutate
    # villagers. Vanilla lightning has no visualOnly NBT deserializer in 26.2.
    bolt=[]
    for i in range(51):
        y=8-i*.14;x=(.23 if i//6%2 else -.23)*(1-i/55)
        bolt.append(f'particle minecraft:dust{{color:[0.65,0.85,1.0],scale:0.7}} ~{x:.3f} ~{y:.3f} ~ 0.015 0.015 0.015 0 2 force')
    put('feedback/lightning_player',bolt+['playsound minecraft:entity.lightning_bolt.thunder master @s ~ ~ ~ 0.3 1.3','particle minecraft:end_rod ~ ~1 ~ 0.2 0.3 0.2 0.1 12 force'])
    edit('judge/lightning','data modify storage sanguosha:runtime frame.amount set value 3',f'scoreboard players operation #victim sgs_ctx = {A} sgs_seat\nexecute as {U} if score @s sgs_seat = #victim sgs_ctx at @s run function sanguosha:feedback/lightning_player\ndata modify storage sanguosha:runtime frame.amount set value 3')
    append('trick/iron_chain',[
        f'scoreboard players operation #victim sgs_ctx = {T} sgs_seat',
        f'execute as {U} if score @s sgs_seat = #victim sgs_ctx at @s run function sanguosha:feedback/chain_player',
    ])
    ring=[]
    for i in range(24):
        a=i*math.tau/24;ring.append(f'particle minecraft:dust{{color:[0.4,0.7,0.8],scale:0.65}} ~{.45*math.cos(a):.3f} ~0.9 ~{.45*math.sin(a):.3f} 0 0 0 0 1 force')
    put('feedback/chain_player',ring+['playsound minecraft:block.chain.place master @s ~ ~ ~ 0.5 0.8'])


def flights():
    # Relative seat coordinates and bounded trajectories are persistent data;
    # no schedule callback or shared across-tick scratch record is needed.
    load=['data modify storage sanguosha:fx models set value '+js({**{f'p{c["id"]}':f'public/{c["id"]:03}' for c in deck()},**{f'k{c["kind"]}':'cards/'+c['key'] for c in CARDS.values()}})]
    for cap,seats in SEATS.items():
        positions={0:(0,0),**{i:(x,z) for i,(x,z,yaw) in enumerate(seats,1)}}
        for seat,(x,z) in positions.items():load.append(f'data modify storage sanguosha:fx c{cap}.s{seat} set value '+js({'x':x,'z':z}))
        for source,(sx,sz) in positions.items():
            for target,(tx,tz) in positions.items():
                points=[]
                for i in range(17):
                    t=i/16;s=t*t*(3-2*t)
                    points.append(dict(x=round(sx+(tx-sx)*s,5),z=round(sz+(tz-sz)*s,5),y=round(1.35+.25*math.sin(math.pi*t),5),scale=round(.28+.2*s,5)))
                points += [points[-1]]*8
                load.append(f'data modify storage sanguosha:fx c{cap}.f{source}.t{target} set value '+js(points))
    put('fx/load',load)
    append('system/load',['function sanguosha:fx/load'])
    edit('engine/tick','function sanguosha:targeting/tick','function sanguosha:fx/tick\nfunction sanguosha:targeting/tick')
    put('fx/card',[
        'execute if data storage sanguosha:runtime frame{kind:15} run return 0',
        'function sanguosha:fx/prepare',
        'data modify storage sanguosha:fx args.targets set from storage sanguosha:runtime frame.targets',
        'execute unless data storage sanguosha:fx args.targets[0] if data storage sanguosha:runtime frame.target run function sanguosha:fx/single_target with storage sanguosha:runtime frame',
        *[f'execute if data storage sanguosha:runtime frame{{kind:{kind}}} run data modify storage sanguosha:fx args.targets set value [0]' for kind in (11,12,13,14)],
        'function sanguosha:fx/start',
    ])
    put('fx/single_target',[
        '$execute if predicate {condition:"minecraft:value_check",value:$(target),range:{min:1}} run data modify storage sanguosha:fx args.targets append value $(target)',
    ])
    put('fx/prepare',[
        'data modify storage sanguosha:fx args set value {targets:[],model:"back",source:0,from:0,cap:4}',
        'data modify storage sanguosha:fx args.source set from storage sanguosha:runtime frame.source',
        'data modify storage sanguosha:fx args.from set from storage sanguosha:runtime frame.source',
        'data modify storage sanguosha:fx args.kind set from storage sanguosha:runtime frame.kind',
        f'execute store result storage sanguosha:fx args.cap int 1 run scoreboard players get {C} ct_capacity',
        'function sanguosha:fx/model with storage sanguosha:runtime frame',
        'data modify storage sanguosha:fx args.subtitle set value {text:"有人向你使用了牌",color:"yellow",extra:[]}',
        'execute store result score #fx_source sgs_ctx run data get storage sanguosha:fx args.source',
        f'execute as {B} if score @s sgs_seat = #fx_source sgs_ctx run data modify storage sanguosha:fx args.subtitle set from entity @s data.sgs.name',
        'data modify storage sanguosha:fx args.subtitle.extra set value [{text:" → 你：",color:"yellow"}]',
        'function sanguosha:fx/card_name with storage sanguosha:runtime frame',
    ])
    put('fx/model',[
        '$data modify storage sanguosha:fx args.model set from storage sanguosha:fx models.k$(kind)',
        '$execute if data storage sanguosha:fx models.p$(card) run data modify storage sanguosha:fx args.model set from storage sanguosha:fx models.p$(card)',
    ])
    put('fx/card_name',[
        f'$execute if data storage sanguosha:catalog card_types[{{kind:$(kind)}}] run data modify storage sanguosha:fx args.subtitle.extra append value {{text:""}}',
        '$data modify storage sanguosha:fx args.subtitle.extra[-1].text set from storage sanguosha:catalog card_types[{kind:$(kind)}].name',
    ])
    put('fx/collateral',[
        'function sanguosha:fx/prepare',
        'data modify storage sanguosha:fx args.targets append from storage sanguosha:runtime frame.target',
        'data modify storage sanguosha:fx args.targets append from storage sanguosha:runtime frame.offered_card',
        'function sanguosha:fx/start',
    ])
    edit('collateral/chosen','data modify storage sanguosha:runtime frame.lender','function sanguosha:fx/collateral\ndata modify storage sanguosha:runtime frame.lender')
    edit('collateral/response','data modify storage sanguosha:runtime frame.source set from storage sanguosha:runtime frame.actor',
         'data modify storage sanguosha:runtime frame.source set from storage sanguosha:runtime frame.actor\n'+
         'data modify storage sanguosha:runtime frame.kind set from storage sanguosha:runtime offered.kind\n'+
         'execute if data storage sanguosha:runtime offered.effective_kind run data modify storage sanguosha:runtime frame.kind set from storage sanguosha:runtime offered.effective_kind\n'+
         'data modify storage sanguosha:runtime frame.targets set value []\nfunction sanguosha:fx/card')
    put('fx/start',[
        'execute unless data storage sanguosha:fx args.targets[0] run return 0',
        'scoreboard players add #flight_serial sgs_ctx 1',
        'execute store result storage sanguosha:fx args.id int 1 run scoreboard players get #flight_serial sgs_ctx',
        f'execute store result storage sanguosha:fx args.table int 1 run scoreboard players get {C} ct_id',
        f'execute at {C} summon minecraft:marker run function sanguosha:fx/init',
    ])
    put('fx/init',[
        'tag @s add sgs.visual','tag @s add sgs.flight',
        'data modify entity @s data.fx set from storage sanguosha:fx args',
        'scoreboard players operation @s sgs_fxid = #flight_serial sgs_ctx',
        'execute store result score @s ct_id run data get storage sanguosha:fx args.table',
        'function sanguosha:fx/source with storage sanguosha:fx args',
        'data modify storage sanguosha:fx spawn set from entity @s data.fx',
        'data modify storage sanguosha:fx spawn.x set from entity @s data.fx.source_position.x',
        'data modify storage sanguosha:fx spawn.z set from entity @s data.fx.source_position.z',
        'function sanguosha:fx/spawn_display with storage sanguosha:fx spawn',
        'function sanguosha:fx/advance',
    ])
    put('fx/source',[
        '$data modify entity @s data.fx.source_position set from storage sanguosha:fx c$(cap).s$(source)',
    ])
    put('fx/spawn_display','$execute positioned ~$(x) ~1.35 ~$(z) summon minecraft:item_display run function sanguosha:fx/init_display with storage sanguosha:fx spawn')
    put('fx/init_display',[
        'tag @s add sgs.visual','tag @s add sgs.flight',
        '$scoreboard players set @s ct_id $(table)','$scoreboard players set @s sgs_fxid $(id)',
        '$data merge entity @s {item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"card:sanguosha/$(model)"}},item_display:"none",brightness:{block:15,sky:15},view_range:1f,shadow_radius:0f,teleport_duration:1,interpolation_duration:1,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[0.28f,0.28f,0.28f]}}',
    ])
    put('fx/tick',[
        f'scoreboard players operation #fx_table sgs_ctx = {C} ct_id',
        'execute as @e[type=minecraft:marker,tag=sgs.flight] if score @s ct_id = #fx_table sgs_ctx at @s run function sanguosha:fx/step',
    ])
    put('fx/find',[
        'tag @e[tag=sgs.fx_display] remove sgs.fx_display',
        'scoreboard players operation #fx_table sgs_ctx = @s ct_id','scoreboard players operation #fx_id sgs_ctx = @s sgs_fxid',
        'execute as @e[type=minecraft:item_display,tag=sgs.flight] if score @s ct_id = #fx_table sgs_ctx if score @s sgs_fxid = #fx_id sgs_ctx run tag @s add sgs.fx_display',
    ])
    put('fx/advance',[
        'execute unless data entity @s data.fx.targets[0] run return run function sanguosha:fx/finish',
        'data modify entity @s data.fx.target set from entity @s data.fx.targets[0]',
        'data remove entity @s data.fx.targets[0]',
        'function sanguosha:fx/segment with entity @s data.fx',
        'data modify entity @s data.fx.from set from entity @s data.fx.target',
        'execute store result score #victim sgs_ctx run data get entity @s data.fx.target',
        'data modify storage sanguosha:fx subtitle set from entity @s data.fx.subtitle',
        f'execute as {U} if score @s sgs_seat = #victim sgs_ctx at @s run function sanguosha:feedback/target_player',
        'execute if score #victim sgs_ctx matches 0 run function sanguosha:fx/notify_mass',
    ])
    put('fx/notify_mass',[
        'execute store result score #fx_kind sgs_ctx run data get entity @s data.fx.kind',
        'execute store result score #fx_source sgs_ctx run data get entity @s data.fx.source',
        f'execute if score #fx_kind sgs_ctx matches 11..12 as {U} unless score @s sgs_seat = #fx_source sgs_ctx at @s run function sanguosha:feedback/target_player',
        f'execute if score #fx_kind sgs_ctx matches 13..14 as {U} at @s run function sanguosha:feedback/target_player',
    ])
    put('fx/segment',[
        '$data modify entity @s data.fx.path set from storage sanguosha:fx c$(cap).f$(from).t$(target)',
    ])
    put('fx/step',[
        'function sanguosha:fx/find',
        'execute unless data entity @s data.fx.path[0] run return run function sanguosha:fx/advance',
        'data modify storage sanguosha:fx point set from entity @s data.fx.path[0]',
        'data modify storage sanguosha:fx point.sx set from entity @s data.fx.source_position.x',
        'data modify storage sanguosha:fx point.sz set from entity @s data.fx.source_position.z',
        'function sanguosha:fx/move with storage sanguosha:fx point',
        'data remove entity @s data.fx.path[0]',
    ])
    put('fx/move',[
        '$tp @e[type=minecraft:item_display,tag=sgs.fx_display,limit=1] ~$(x) ~$(y) ~$(z) facing ~$(sx) ~1.35 ~$(sz)',
        '$data merge entity @e[type=minecraft:item_display,tag=sgs.fx_display,limit=1] {start_interpolation:0,transformation:{scale:[$(scale)f,$(scale)f,$(scale)f]}}',
    ])
    put('fx/finish',['function sanguosha:fx/find','kill @e[type=minecraft:item_display,tag=sgs.fx_display]','kill @s'])


def spectators():
    # Read-only inspection keeps table/session validation but permits dead
    # participants. Action callbacks still use the living-only input/context.
    context=(ROOT/'function/input/context.mcfunction').read_text(encoding='utf8')
    gate=f'execute unless score {A} sgs_alive matches 1 run return 0'
    assert gate in context
    put('inspect/context',context.replace(gate,''))
    edit('inspect/open','function sanguosha:input/context','function sanguosha:inspect/context')
    own='execute if score @s sgs_seat = @e[type=minecraft:marker,tag=sgs.inspect_target,limit=1] sgs_seat'
    edit('inspect/hero',own,own+f' if score {A} sgs_alive matches 1')
    edit('input/sync',f'execute unless score {A} sgs_alive matches 1 run return run clear @s *[minecraft:custom_data~{{sanguosha:{{mirror:1b}}}}]',
         f'execute unless score {A} sgs_alive matches 1 run return run function sanguosha:spectator/sync')
    edit('input/tick','execute unless score #input_ok sgs_ctx matches 1 run return 0',
         f'execute if entity @s[tag=sgs.player,tag=ct.player] if score {A} sgs_alive matches 0 run function sanguosha:spectator/sync\nexecute unless score #input_ok sgs_ctx matches 1 run return 0')
    path=ROOT/'function/input/dropped.mcfunction'
    put('input/dropped','execute if data storage sanguosha:input dropped{spectator_exit:1b} run return run function sanguosha:spectator/exit with storage sanguosha:input dropped\n'+path.read_text(encoding='utf8'))
    put('spectator/sync',[
        f'execute unless score {A} sgs_alive matches 0 run return 0',
        'execute unless entity @s[tag=sgs.player,tag=ct.player] run return 0',
        f'execute unless score @s ct_id = {C} ct_id run return 0',
        f'execute unless score @s ct_session = {C} ct_session run return 0',
        *[f'execute if items entity @s {slot} *[minecraft:custom_data~{{sanguosha:{{spectator_exit:1b}}}}] run return 0' for slot in ('hotbar.*','inventory.*','weapon.offhand')],
        'clear @s *[minecraft:custom_data~{sanguosha:{mirror:1b}}]',
        'execute store result storage sanguosha:input spectator.table int 1 run scoreboard players get @s ct_id',
        'execute store result storage sanguosha:input spectator.owner int 1 run scoreboard players get @s sgs_seat',
        'execute store result storage sanguosha:input spectator.session int 1 run scoreboard players get @s ct_session',
        'function sanguosha:spectator/item with storage sanguosha:input spectator',
    ])
    stack='minecraft:paper[minecraft:item_model="card:sanguosha/back",minecraft:max_stack_size=1,minecraft:custom_name='+js({'text':'已阵亡，按Q退出对局','color':'yellow','italic':False})+',minecraft:lore='+js([
        {'text':'仍可右键查看桌面公开牌，不能发动技能。','color':'white','italic':False},
        {'text':'退出后不再接收本局信息与音乐，可加入其他牌桌。','color':'white','italic':False},
        {'text':'','color':'yellow','italic':False,'extra':[{'keybind':'key.drop'},{'text':' 退出对局'}]},
    ])+',minecraft:custom_data={sanguosha:{mirror:1b,spectator_exit:1b,table:$(table),owner:$(owner),session:$(session)}}]'
    put('spectator/item',[
        '$execute unless items entity @s hotbar.8 * run return run item replace entity @s hotbar.8 with '+stack,
        '$give @s '+stack,
    ])
    put('spectator/exit',[
        'function sanguosha:inspect/context','execute unless score #input_ok sgs_ctx matches 1 run return 0',
        f'execute unless score {A} sgs_alive matches 0 run return 0',
        '$execute unless score @s ct_id matches $(table) run return 0',
        '$execute unless score @s ct_session matches $(session) run return 0',
        '$execute unless score @s sgs_seat matches $(owner) run return 0',
        'dialog clear @s','title @s clear','title @s actionbar {text:""}',
        'function sanguosha:player/clear_state',
        'function cardtable:seat/remove_player',
        f'execute as {C} at @s run function cardtable:session/check_table',
        msg('已退出本局三国杀，可以加入其他牌桌。','yellow'),
    ])


def build():
    controls();zone_cards();targets();responses();feedback();flights();spectators()


if __name__=='__main__':build()
