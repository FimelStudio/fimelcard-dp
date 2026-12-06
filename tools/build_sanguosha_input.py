"""快捷栏镜像、Q／F、宽容指向和头颅精准选人。

扣牌只能走后台牌区，物品必须同时匹配桌号、持有人、当前版本及牌号。
普通物品不会被清空；玩家挪走镜像、丢出非法牌或使用旧物品均会重新同步。
"""
from sanguosha_codegen import *
from sanguosha_catalog import deck,CARDS
from textwrap import wrap


def notice(text):return msg(text,'red')


def build():
    put('input/context',[
        'function sanguosha:system/player_context',
        'execute unless score #found sgs_ctx matches 1 run return 0',
        f'tag {O} remove sgs.operator','tag @s add sgs.operator',
        f'tag {A} remove sgs.actor',
        'scoreboard players operation #input_seat sgs_ctx = @s sgs_seat',
        f'execute as {B} if score @s sgs_seat = #input_seat sgs_ctx run tag @s add sgs.actor',
        'scoreboard players set #input_ok sgs_ctx 0',
        f'execute unless score {A} sgs_alive matches 1 run return 0',
        'execute unless entity @s[tag=ct.player] run return 0',
        f'execute unless score @s ct_id = {C} ct_id run return 0',
        f'execute unless score @s ct_session = {C} ct_session run return 0',
        f'execute unless score {C} ct_state matches 1 run return 0',
        f'execute if score {C} ct_paused matches 1 run return run '+notice('本桌因玩家离线而暂停，请等待重新加入。'),
        'scoreboard players set #input_ok sgs_ctx 1',
    ])
    put('input/tick',[
        'function sanguosha:input/context',
        'execute unless score #input_ok sgs_ctx matches 1 run return 0',
        'execute if score @s sgs_notice matches 1.. run scoreboard players remove @s sgs_notice 1',
        'execute if score @s sgs_aimttl matches 1.. run scoreboard players remove @s sgs_aimttl 1',
        'execute unless score @s sgs_aimttl matches 1.. run scoreboard players set @s sgs_aim 0',
        'execute if items entity @s weapon.offhand *[minecraft:custom_data~{sanguosha:{mirror:1b}}] run function sanguosha:input/f',
        f'execute if score {C} sgs_wait matches 1 if score @s sgs_seat = {C} sgs_need unless score @s sgs_prompt_epoch = {C} sgs_epoch run function sanguosha:ui/open',
        'scoreboard players add @s sgs_step 1',
        'execute if score @s sgs_step matches 10.. run function sanguosha:input/sync',
        'execute if score @s sgs_step matches 10.. run scoreboard players set @s sgs_step 0',
    ])
    put('input/sync',[
        'function sanguosha:system/player_context',
        'execute unless score #found sgs_ctx matches 1 run return 0',
        f'tag {O} remove sgs.operator','tag @s add sgs.operator',
        'scoreboard players operation #input_seat sgs_ctx = @s sgs_seat',
        f'tag {A} remove sgs.actor',
        f'execute as {B} if score @s sgs_seat = #input_seat sgs_ctx run tag @s add sgs.actor',
        f'execute unless score {A} sgs_alive matches 1 run return run clear @s *[minecraft:custom_data~{{sanguosha:{{mirror:1b}}}}]',
        # Only misplaced mirrors are removed. Correct hotbar stacks retain
        # their object identity, so idle synchronization causes no pickup bob.
        *[f'execute if items entity @s inventory.{i} *[minecraft:custom_data~{{sanguosha:{{mirror:1b}}}}] run item replace entity @s inventory.{i} with minecraft:air' for i in range(27)],
        'execute store result storage sanguosha:input table int 1 run scoreboard players get @s sgs_table',
        'execute store result storage sanguosha:input owner int 1 run scoreboard players get @s sgs_seat',
        f'execute store result storage sanguosha:input epoch int 1 run scoreboard players get {C} sgs_epoch',
        f'execute if data entity {A} data.sgs.pending.id run return run function sanguosha:targeting/heads',
        f'execute store result score #hand_count sgs_ctx run data get entity {A} data.sgs.hand',
        *[f'execute if score #hand_count sgs_ctx matches {i+1}.. run function sanguosha:input/give_slot {{slot:{i},index:{i}}}' for i in range(8)],
        *[f'execute if score #hand_count sgs_ctx matches ..{i} if items entity @s hotbar.{i} *[minecraft:custom_data~{{sanguosha:{{mirror:1b}}}}] run item replace entity @s hotbar.{i} with minecraft:air' for i in range(8)],
        'execute if score #hand_count sgs_ctx matches 9 run function sanguosha:input/give_slot {slot:8,index:8}',
        'execute unless score #hand_count sgs_ctx matches 9 run function sanguosha:input/menu_item with storage sanguosha:input',
    ])
    put('input/give_slot',[
        f'$data modify storage sanguosha:input item set from entity {A} data.sgs.hand[$(index)]',
        '$data modify storage sanguosha:input slot set value $(slot)',
        'function sanguosha:input/choose_stack with storage sanguosha:input item',
        'function sanguosha:input/place with storage sanguosha:input',
    ])
    put('input/choose_stack','$function sanguosha:input/stack_$(id) with storage sanguosha:input')
    for card in deck():
        stack='minecraft:paper[minecraft:item_model="card:sanguosha/hand/'+f'{card["id"]:03}'+'",minecraft:max_stack_size=1,minecraft:custom_name='+js({'text':card['label'],'color':'red' if card['red'] else 'white','italic':False,'font':'card:sanguosha/hud'})+',minecraft:lore='+js([
            *[description_component(line,'gray',italic=False) for line in wrap(card['description'],26)],
            {'text':'','italic':False,'color':'yellow','extra':[{'keybind':'key.drop'},{'text':' 使用／响应 · '},{'keybind':'key.swapOffhand'},{'text':' 弃牌（仅限合法时机）'}]},
            {'text':'潜行并使用出牌键可打开完整手牌窗口。','color':'dark_gray','italic':False},
        ])+',minecraft:custom_data={sanguosha:{mirror:1b,hand:1b,id:'+str(card['id'])+',table:$(table),owner:$(owner),epoch:$(epoch)}}]'
        put('input/stack_'+str(card['id']),['$data modify storage sanguosha:input stack set value '+js(stack)])
    put('input/place',[
        '$execute if items entity @s hotbar.$(slot) $(stack) run return 0',
        '$execute if items entity @s hotbar.$(slot) * unless items entity @s hotbar.$(slot) *[minecraft:custom_data~{sanguosha:{mirror:1b}}] run return 0',
        '$item replace entity @s hotbar.$(slot) with $(stack)',
    ])
    control='minecraft:paper[minecraft:item_model="card:sanguosha/back",minecraft:max_stack_size=1,minecraft:custom_name='+js({'text':'对局菜单','color':'gold','italic':False})+',minecraft:lore='+js([{'text':'','color':'yellow','italic':False,'extra':[{'keybind':'key.drop'},{'text':' 打开手牌窗口，使用技能、响应或结束回合。'}]}])+',minecraft:custom_data={sanguosha:{mirror:1b,menu:1b,table:$(table),owner:$(owner),epoch:$(epoch)}}]'
    put('input/menu_item',[
        '$execute if items entity @s hotbar.8 '+control+' run return 0',
        'execute if items entity @s hotbar.8 * unless items entity @s hotbar.8 *[minecraft:custom_data~{sanguosha:{mirror:1b}}] run return 0',
        '$item replace entity @s hotbar.8 with '+control,
    ])
    put('input/drop',[
        'data modify storage sanguosha:input dropped set from entity @s Item.components."minecraft:custom_data".sanguosha',
        'execute on origin if entity @s[tag=sgs.player] at @s run function sanguosha:input/dropped with storage sanguosha:input dropped',
        'kill @s',
    ])
    put('input/dropped',[
        'function sanguosha:input/context',
        'execute unless score #input_ok sgs_ctx matches 1 run return 0',
        'function sanguosha:input/validate_mirror with storage sanguosha:input dropped',
        'execute unless score #mirror_ok sgs_ctx matches 1 run return run function sanguosha:input/sync',
        'execute if predicate {condition:"minecraft:entity_properties",entity:"this",predicate:{flags:{is_sneaking:true}}} run return run function sanguosha:ui/open',
        'execute if data storage sanguosha:input dropped{menu:1b} run return run function sanguosha:ui/open',
        'execute if data storage sanguosha:input dropped{head:1b} run return run function sanguosha:targeting/confirm with storage sanguosha:input dropped',
        'function sanguosha:input/play with storage sanguosha:input dropped',
        'function sanguosha:input/sync',
    ])
    put('input/validate_mirror',[
        'scoreboard players set #mirror_ok sgs_ctx 0',
        '$execute unless score @s sgs_table matches $(table) run return 0',
        '$execute unless score @s sgs_seat matches $(owner) run return 0',
        f'$execute unless score {C} sgs_epoch matches $(epoch) run return 0',
        'scoreboard players set #mirror_ok sgs_ctx 1',
    ])
    put('input/f',[
        'data remove storage sanguosha:input dropped',
        'data modify storage sanguosha:input dropped set from entity @s equipment.offhand.components."minecraft:custom_data".sanguosha',
        # Older compatibility branches serialized the offhand in Inventory.
        # Always clear the previous Q/F record before either read is attempted.
        'execute unless data storage sanguosha:input dropped run data modify storage sanguosha:input dropped set from entity @s Inventory[{Slot:-106b}].components."minecraft:custom_data".sanguosha',
        # F has already exchanged the two hands. Restore the player's ordinary
        # offhand before recreating the authoritative hand mirror.
        'item replace entity @s weapon.offhand from entity @s weapon.mainhand',
        'item replace entity @s weapon.mainhand with minecraft:air',
        'scoreboard players set #mirror_ok sgs_ctx 0',
        'execute if data storage sanguosha:input dropped{hand:1b} run function sanguosha:input/validate_mirror with storage sanguosha:input dropped',
        'execute unless data storage sanguosha:input dropped{hand:1b} run '+notice('请手持一张手牌再弃置；玩家头颅和手牌窗口道具不能当作手牌弃掉。'),
        'execute if score #mirror_ok sgs_ctx matches 1 run function sanguosha:input/discard with storage sanguosha:input dropped',
        'function sanguosha:input/sync',
    ])
    put('input/read_card',[
        'scoreboard players set #owned sgs_ctx 0',
        f'$execute unless data entity {A} data.sgs.hand[{{id:$(id)}}] run return 0',
        f'$data modify storage sanguosha:runtime response set from entity {A} data.sgs.hand[{{id:$(id)}}]',
        'data modify storage sanguosha:runtime response.zone set value "hand"',
        'scoreboard players set #owned sgs_ctx 1',
    ])
    put('input/play',[
        'function sanguosha:input/read_card with storage sanguosha:input dropped',
        'execute unless score #owned sgs_ctx matches 1 run return run '+notice('这张牌不在你的手牌中；已同步当前手牌。'),
        'function sanguosha:input/use_owned',
    ])
    put('input/use_owned',[
        f'execute if score {C} sgs_wait matches 1 unless score @s sgs_seat = {C} sgs_need run return run '+notice('当前正在等待另一名玩家响应，请稍候。'),
        f'execute if score {C} sgs_wait matches 1 run return run function sanguosha:response/card',
        'function sanguosha:input/prepare',
        'execute if score #conversion_bad sgs_ctx matches 1 run return 0',
        'execute if data storage sanguosha:runtime frame{kind:18} run return run function sanguosha:trick/chain_selection',
        f'execute if score {C} sgs_aimmode matches 1 if score #needs_target sgs_ctx matches 1 run return run function sanguosha:targeting/start',
        'function sanguosha:action/commit with storage sanguosha:runtime frame',
    ])
    put('input/prepare',[
        'data modify storage sanguosha:runtime frame set value '+js(FRAME),
        'data modify storage sanguosha:runtime frame merge from storage sanguosha:runtime response',
        'data modify storage sanguosha:runtime frame.card set from storage sanguosha:runtime response.id',
        'data modify storage sanguosha:runtime cost set from storage sanguosha:runtime response',
        'execute store result storage sanguosha:runtime frame.actor int 1 run scoreboard players get @s sgs_seat',
        'execute store result storage sanguosha:runtime frame.source int 1 run scoreboard players get @s sgs_seat',
        'execute store result storage sanguosha:runtime frame.target int 1 run scoreboard players get @s sgs_aim',
        'function sanguosha:input/conversion',
        'execute if score #conversion_bad sgs_ctx matches 1 run return 0',
        'scoreboard players set #needs_target sgs_ctx 0',
        *[f'execute if data storage sanguosha:runtime frame{{kind:{c["kind"]}}} run scoreboard players set #needs_target sgs_ctx 1' for c in CARDS.values() if c['target'] in ('attack','other','zone','hand','collateral')],
        *[f'execute if data storage sanguosha:runtime frame{{kind:{c["kind"]}}} run data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.actor' for c in CARDS.values() if c['target'] in ('self','heal')],
        'function sanguosha:queue/context with storage sanguosha:runtime frame',
    ])
    put('input/conversion',[
        'scoreboard players set #conversion_bad sgs_ctx 0',
        'execute unless score @s sgs_cast matches 1.. run return 0',
        'scoreboard players set #conversion_ok sgs_ctx 0',
        f'execute if score @s sgs_cast matches 1 if score {A} sgs_hero matches 9 if data storage sanguosha:runtime response{{red:1}} run scoreboard players set #conversion_ok sgs_ctx 1',
        f'execute if score @s sgs_cast matches 1 if score {A} sgs_hero matches 12 if data storage sanguosha:runtime response{{key:"jink"}} run scoreboard players set #conversion_ok sgs_ctx 1',
        f'execute if score @s sgs_cast matches 8 if score {A} sgs_hero matches 16 if data storage sanguosha:runtime response{{red:0}} run scoreboard players set #conversion_ok sgs_ctx 1',
        f'execute if score @s sgs_cast matches 19 if score {A} sgs_hero matches 20 if data storage sanguosha:runtime response{{suit:3}} run scoreboard players set #conversion_ok sgs_ctx 1',
        'execute unless score #conversion_ok sgs_ctx matches 1 run scoreboard players set #conversion_bad sgs_ctx 1',
        'execute unless score #conversion_ok sgs_ctx matches 1 run return run '+notice('这张牌不符合已启用技能的转换条件；可以在手牌窗口取消转换。'),
        'execute store result storage sanguosha:runtime frame.kind int 1 run scoreboard players get @s sgs_cast',
        f'execute if score @s sgs_cast matches 1 if score {A} sgs_hero matches 9 run data modify storage sanguosha:runtime frame.skill set value "wusheng"',
        f'execute if score @s sgs_cast matches 1 if score {A} sgs_hero matches 12 run data modify storage sanguosha:runtime frame.skill set value "longdan"',
        'execute if score @s sgs_cast matches 8 run data modify storage sanguosha:runtime frame.skill set value "qixi"',
        'execute if score @s sgs_cast matches 19 run data modify storage sanguosha:runtime frame.skill set value "guose"',
    ])
    put('input/discard',[
        f'$execute unless data entity {A} data.sgs.hand[{{id:$(id)}}] run return 0',
        f'execute if score {C} sgs_wait matches 1 run return run '+notice('当前为响应或技能选择；请出牌或在选择窗口确认，不能直接弃置。'),
        f'execute unless score {A} sgs_seat = {C} sgs_turn run return run '+notice('只有自己的弃牌阶段才能主动弃牌。'),
        f'execute unless score {C} sgs_phase matches 5 run return run '+notice('现在不是弃牌阶段。结束出牌后，超出体力值的手牌才需要弃置。'),
        f'execute as {A} run function sanguosha:card/discard with storage sanguosha:input dropped',
        'data modify storage sanguosha:runtime frame set value '+js(FRAME),
        f'execute store result storage sanguosha:runtime frame.actor int 1 run scoreboard players get {A} sgs_seat',
        'data modify storage sanguosha:runtime frame.fn set value "sanguosha:turn/discard_check"','function sanguosha:queue/copy',
    ])
    put('targeting/scan',[
        'scoreboard players set #aim_found sgs_ctx 0',
        f'scoreboard players operation #ray_table sgs_ctx = {C} ct_id',
        'kill @e[type=minecraft:marker,tag=sgs.ray]',
        'execute anchored eyes positioned ^ ^ ^ run summon minecraft:marker ~ ~ ~ {Tags:["sgs.ray"]}',
        'function sanguosha:targeting/project',
        # Keep exact tabletop hits; otherwise allow the same character's body.
        'execute if score #aim_found sgs_ctx matches 0 run function sanguosha:targeting/players',
        'kill @e[type=minecraft:marker,tag=sgs.ray]',
        # Steep downward views may hit one's own hero. Clear only after a miss.
        'execute store result score #pitch sgs_ctx run data get entity @s Rotation[1]',
        'execute if score #aim_found sgs_ctx matches 0 if score #pitch sgs_ctx matches 80.. run scoreboard players set @s sgs_aim 0',
        'execute if score #aim_found sgs_ctx matches 0 if score #pitch sgs_ctx matches 80.. run scoreboard players set @s sgs_aimttl 0',
        'scoreboard players set #aim_legal sgs_ctx 0',
        f'execute as {B} if score @s sgs_seat = #aim_found sgs_ctx if score @s sgs_alive matches 1 run scoreboard players set #aim_legal sgs_ctx 1',
        'execute if score #aim_found sgs_ctx matches 1.. unless score #aim_legal sgs_ctx matches 1 run scoreboard players set @s sgs_aim 0',
        'execute if score #aim_found sgs_ctx matches 1.. unless score #aim_legal sgs_ctx matches 1 run scoreboard players set @s sgs_aimttl 0',
        'execute unless score #aim_legal sgs_ctx matches 1 run scoreboard players set #aim_found sgs_ctx 0',
        'execute if score #aim_found sgs_ctx matches 1.. run scoreboard players operation @s sgs_aim = #aim_found sgs_ctx',
        'execute if score #aim_found sgs_ctx matches 1.. run scoreboard players set @s sgs_aimttl 50',
        'scoreboard players operation #remember sgs_ctx = @s sgs_aim',
        'scoreboard players set #remember_legal sgs_ctx 0',
        f'execute as {B} if score @s sgs_seat = #remember sgs_ctx if score @s sgs_alive matches 1 run scoreboard players set #remember_legal sgs_ctx 1',
        'execute unless score #remember_legal sgs_ctx matches 1 run scoreboard players set @s sgs_aim 0',
        'execute unless score @s sgs_aimttl matches 1.. run scoreboard players set @s sgs_aim 0',
    ])
    put('targeting/tick',[
        'scoreboard players set #highlight sgs_ctx 0',
        f'scoreboard players operation #highlight_table sgs_ctx = {C} ct_id',
        f'execute if score {C} sgs_state matches 2 if score {C} sgs_wait matches 0 if score {C} sgs_phase matches 4 as {U} if score @s sgs_seat = {C} sgs_turn at @s run function sanguosha:targeting/preview',
        f'execute as {U} if entity @s[tag=sgs.aim_preview] unless score @s sgs_seat = #highlight sgs_ctx run effect clear @s minecraft:glowing',
        f'execute as {U} if entity @s[tag=sgs.aim_preview] unless score @s sgs_seat = #highlight sgs_ctx run tag @s remove sgs.aim_preview',
        f'execute as {U} if score @s sgs_seat = #highlight sgs_ctx run tag @s add sgs.aim_preview',
        f'execute as {U} if entity @s[tag=sgs.aim_preview] run effect give @s minecraft:glowing 1 0 true',
        'execute as @e[type=minecraft:item_display,tag=sgs.aim_card] if score @s ct_id = #highlight_table sgs_ctx unless score @s sgs_vseat = #highlight sgs_ctx run data merge entity @s {Glowing:0b}',
        'execute as @e[type=minecraft:item_display,tag=sgs.aim_card] if score @s ct_id = #highlight_table sgs_ctx unless score @s sgs_vseat = #highlight sgs_ctx run tag @s remove sgs.aim_card',
        'execute as @e[type=minecraft:item_display,tag=sgs.visual,tag=!sgs.aim_card,scores={sgs_vslot=0}] if score @s ct_id = #highlight_table sgs_ctx if score @s sgs_vseat = #highlight sgs_ctx run function sanguosha:targeting/highlight_card',
    ])
    put('targeting/highlight_card',[
        'tag @s add sgs.aim_card','data merge entity @s {Glowing:1b,glow_color_override:16777045}',
    ])
    put('targeting/preview',[
        f'execute if score {C} sgs_aimmode matches 0 run function sanguosha:targeting/scan',
        f'execute if score {C} sgs_aimmode matches 0 run scoreboard players operation #highlight sgs_ctx = @s sgs_aim',
        'data remove storage sanguosha:input preview',
        'scoreboard players operation #preview_seat sgs_ctx = @s sgs_seat',
        'scoreboard players set #preview_pending sgs_ctx 0',
        f'execute as {B} if score @s sgs_seat = #preview_seat sgs_ctx if data entity @s data.sgs.pending.id run scoreboard players set #preview_pending sgs_ctx 1',
        f'execute if score {C} sgs_aimmode matches 1 if score #preview_pending sgs_ctx matches 1 run data modify storage sanguosha:input preview set from entity @s SelectedItem.components."minecraft:custom_data".sanguosha',
        'execute if data storage sanguosha:input preview{head:1b} run function sanguosha:targeting/preview_head with storage sanguosha:input preview',
    ])
    put('targeting/preview_head',[
        '$execute unless score @s sgs_table matches $(table) run return 0',
        '$execute unless score @s sgs_seat matches $(owner) run return 0',
        f'$execute unless score {C} sgs_epoch matches $(epoch) run return 0',
        f'$execute as {B} if score @s sgs_seat matches $(target) if score @s sgs_alive matches 1 run scoreboard players set #highlight sgs_ctx $(target)',
    ])
    put('targeting/project',[
        # Intersect the view ray with the card plane, rather than stepping over
        # the thin card. Only height uses 1/10000 units; X/Z below use 1/64 to
        # remain within scoreboard range throughout the vanilla world border.
        'execute store result score #ray_eye_y sgs_ctx run data get entity @e[type=minecraft:marker,tag=sgs.ray,limit=1] Pos[1] 10000',
        'execute anchored eyes positioned ^ ^ ^1 run tp @e[type=minecraft:marker,tag=sgs.ray,limit=1] ~ ~ ~',
        'execute store result score #ray_dy sgs_ctx run data get entity @e[type=minecraft:marker,tag=sgs.ray,limit=1] Pos[1] 10000',
        'scoreboard players operation #ray_dy sgs_ctx -= #ray_eye_y sgs_ctx',
        'execute if score #ray_dy sgs_ctx matches 0 run return 0',
        f'execute store result score #ray_distance sgs_ctx run data get entity {C} Pos[1] 10000',
        'scoreboard players add #ray_distance sgs_ctx 10650',
        'scoreboard players operation #ray_distance sgs_ctx -= #ray_eye_y sgs_ctx',
        'execute unless score #ray_distance sgs_ctx matches -100000..100000 run return 0',
        'scoreboard players set #ray_scale sgs_ctx 10000',
        'scoreboard players operation #ray_distance sgs_ctx *= #ray_scale sgs_ctx',
        'scoreboard players operation #ray_distance sgs_ctx /= #ray_dy sgs_ctx',
        'execute unless score #ray_distance sgs_ctx matches 0..96000 run return 0',
        'execute store result storage sanguosha:input ray.distance double 0.0001 run scoreboard players get #ray_distance sgs_ctx',
        'function sanguosha:targeting/raypoint with storage sanguosha:input ray',
    ])
    put('targeting/raypoint',[
        '$execute anchored eyes positioned ^ ^ ^$(distance) run tp @e[type=minecraft:marker,tag=sgs.ray,limit=1] ~ ~ ~',
        'execute store result score #ray_x sgs_ctx run data get entity @e[type=minecraft:marker,tag=sgs.ray,limit=1] Pos[0] 64',
        'execute store result score #ray_z sgs_ctx run data get entity @e[type=minecraft:marker,tag=sgs.ray,limit=1] Pos[2] 64',
        f'execute as @e[type=minecraft:item_display,tag=sgs.visual,scores={{sgs_vslot=0}}] if score @s ct_id = #ray_table sgs_ctx if data entity @s item at @s run function sanguosha:targeting/card',
    ])
    put('targeting/card',[
        'execute unless score #aim_found sgs_ctx matches 0 run return 0',
        'execute store result score #card_dx sgs_ctx run data get entity @s Pos[0] 64',
        'execute store result score #card_dz sgs_ctx run data get entity @s Pos[2] 64',
        'scoreboard players operation #card_dx sgs_ctx -= #ray_x sgs_ctx',
        'scoreboard players operation #card_dz sgs_ctx -= #ray_z sgs_ctx',
        'execute store result score #card_half_x sgs_ctx run data get entity @s transformation.scale[0] 20',
        'execute store result score #card_half_z sgs_ctx run data get entity @s transformation.scale[0] 32',
        'scoreboard players add #card_half_x sgs_ctx 1','scoreboard players add #card_half_z sgs_ctx 1',
        'execute store result score #card_yaw sgs_ctx run data get entity @s Rotation[0]',
        'execute if score #card_yaw sgs_ctx matches 90 run scoreboard players operation #card_half_x sgs_ctx >< #card_half_z sgs_ctx',
        'execute if score #card_yaw sgs_ctx matches -90 run scoreboard players operation #card_half_x sgs_ctx >< #card_half_z sgs_ctx',
        'execute if score #card_dx sgs_ctx > #card_half_x sgs_ctx run return 0',
        'execute if score #card_dz sgs_ctx > #card_half_z sgs_ctx run return 0',
        'scoreboard players set #card_min_x sgs_ctx 0','scoreboard players set #card_min_z sgs_ctx 0',
        'scoreboard players operation #card_min_x sgs_ctx -= #card_half_x sgs_ctx',
        'scoreboard players operation #card_min_z sgs_ctx -= #card_half_z sgs_ctx',
        'execute if score #card_dx sgs_ctx < #card_min_x sgs_ctx run return 0',
        'execute if score #card_dz sgs_ctx < #card_min_z sgs_ctx run return 0',
        'scoreboard players operation #card_seat sgs_ctx = @s sgs_vseat',
        f'execute as {B} if score @s sgs_seat = #card_seat sgs_ctx if score @s sgs_alive matches 1 run scoreboard players operation #aim_found sgs_ctx = @s sgs_seat',
    ])
    put('targeting/players',[
        'scoreboard players operation #ray_actor sgs_ctx = @s sgs_seat',
        'scoreboard players set #ray_step sgs_ctx 0',
        'execute anchored eyes positioned ^ ^ ^ anchored feet run function sanguosha:targeting/player_ray',
    ])
    put('targeting/player_ray',[
        'tp @e[type=minecraft:marker,tag=sgs.ray,limit=1] ~ ~ ~',
        # Sample from the actual eyes so riding and crouching retain their
        # correct height. The caller remains the caster during recursion.
        'execute as @a[tag=sgs.audience,distance=..2.1] if score @s sgs_table = #ray_table sgs_ctx unless score @s sgs_seat = #ray_actor sgs_ctx at @s anchored eyes positioned ^ ^ ^ run function sanguosha:targeting/body',
        'scoreboard players add #ray_step sgs_ctx 1',
        'execute if score #aim_found sgs_ctx matches 0 if score #ray_step sgs_ctx matches ..48 positioned ^ ^ ^0.2 run function sanguosha:targeting/player_ray',
    ])
    put('targeting/body',[
        'execute unless score #aim_found sgs_ctx matches 0 run return 0',
        *[f'execute if score #aim_found sgs_ctx matches 0 positioned ~ ~{-offset:g} ~ if entity @e[type=minecraft:marker,tag=sgs.ray,distance=..0.38,limit=1] run scoreboard players operation #aim_found sgs_ctx = @s sgs_seat' for offset in (0,.5,1,1.5)],
    ])
    put('targeting/start',[
        f'data modify entity {A} data.sgs.pending set from storage sanguosha:runtime frame',
        'function sanguosha:input/sync',
        msg('手持玩家头颅可查看姓名，使用出牌键确认目标；手牌尚未扣除。'),
    ])
    put('targeting/heads',[
        *[line for i in range(8) for line in (
            'scoreboard players set #head_present sgs_ctx 0',
            f'execute as {B} if score @s sgs_alive matches 1 if score @s sgs_order matches {i} run function sanguosha:targeting/head {{slot:{i}}}',
            f'execute if score #head_present sgs_ctx matches 0 if items entity @s hotbar.{i} *[minecraft:custom_data~{{sanguosha:{{mirror:1b}}}}] run item replace entity @s hotbar.{i} with minecraft:air')],
        'function sanguosha:input/menu_item with storage sanguosha:input',
    ])
    put('targeting/head',[
        'scoreboard players set #head_present sgs_ctx 1',
        'data modify storage sanguosha:input head set value {}',
        *[f'data modify storage sanguosha:input head.{key} set from storage sanguosha:input {key}' for key in ('table','owner','epoch')],
        '$data modify storage sanguosha:input head.slot set value $(slot)',
        'execute store result storage sanguosha:input head.target int 1 run scoreboard players get @s sgs_seat',
        'data modify storage sanguosha:input head.profile set from entity @s data.sgs.profile',
        'data modify storage sanguosha:input head.name set from entity @s data.sgs.name',
        f'execute as {O} run function sanguosha:targeting/head_item with storage sanguosha:input head',
    ])
    put('targeting/head_item',[
        '$execute if items entity @s hotbar.$(slot) minecraft:player_head[minecraft:custom_data~{sanguosha:{mirror:1b,head:1b,target:$(target),owner:$(owner),table:$(table),epoch:$(epoch)}}] run return 0',
        '$execute if items entity @s hotbar.$(slot) * unless items entity @s hotbar.$(slot) *[minecraft:custom_data~{sanguosha:{mirror:1b}}] run return 0',
        '$item replace entity @s hotbar.$(slot) with minecraft:player_head[minecraft:profile=$(profile),minecraft:custom_name=$(name),minecraft:custom_data={sanguosha:{mirror:1b,head:1b,target:$(target),owner:$(owner),table:$(table),epoch:$(epoch)}}]',
    ])
    put('targeting/confirm',[
        f'execute unless data entity {A} data.sgs.pending.id run return 0',
        f'data modify storage sanguosha:runtime frame set from entity {A} data.sgs.pending',
        '$data modify storage sanguosha:runtime frame.target set value $(target)',
        'function sanguosha:queue/context with storage sanguosha:runtime frame',
        f'data remove entity {A} data.sgs.pending',
        'function sanguosha:action/commit with storage sanguosha:runtime frame',
        'function sanguosha:input/sync',
    ])


if __name__=='__main__':build()
