"""按观看者排列、身份保密的双列状态及超量手牌 HUD。"""
from sanguosha_codegen import *


V='@a[tag=sgs.viewer,limit=1]'


def build():
    put('hud/activate',[
        'execute unless data storage fimel_title:io panels run function fimel_title:code/load',
        'execute if entity @s[tag=sgs.hud] run return 0',
        'scoreboard players set @s sgs_prevpanel 0',
        'execute if score @s fbt_panel matches 1.. run scoreboard players operation @s sgs_prevpanel = @s fbt_panel',
        'function fimel_title:new_panel {id:"@s sgs_panel"}','tag @s add sgs.hud',
    ])
    put('hud/store_notice','$data modify storage sanguosha:hud notices.p$(panel) set from storage sanguosha:hud incoming')
    put('hud/read_notice','$data modify storage fimel_title:io text set from storage sanguosha:hud notices.p$(panel)')
    put('hud/deactivate',[
        'execute unless entity @s[tag=sgs.hud] run return 0',
        'data modify storage fimel_title:io panel_buffer set value []',
        'scoreboard players operation panel_id fbt_io = @s sgs_panel','function fimel_title:replace_panel',
        'execute if score @s fbt_panel = @s sgs_panel run scoreboard players operation @s fbt_panel = @s sgs_prevpanel',
        'execute store result storage sanguosha:hud panel int 1 run scoreboard players get @s sgs_panel',
        'function sanguosha:hud/forget with storage sanguosha:hud',
        'tag @s remove sgs.hud','title @s actionbar {text:""}',
    ])
    put('hud/forget','$data remove storage sanguosha:hud notices.p$(panel)')
    put('hud/build',[
        'function sanguosha:system/player_context','execute unless score #found sgs_ctx matches 1 run return 0',
        'function sanguosha:hud/activate',
        'tag @a[tag=sgs.viewer] remove sgs.viewer','tag @s add sgs.viewer',
        'scoreboard players operation #viewer_seat sgs_ctx = @s sgs_seat',
        f'execute as {B} if score @s sgs_seat = #viewer_seat sgs_ctx run scoreboard players operation #viewer_order sgs_ctx = @s sgs_order',
        f'execute as {B} if score @s sgs_seat = #viewer_seat sgs_ctx run scoreboard players operation #viewer_team sgs_ctx = @s sgs_team',
        'scoreboard players set #hud_left sgs_ctx 0','scoreboard players set #hud_right sgs_ctx 0',
        'data modify storage fimel_title:io panel_buffer set value []',
        'data modify storage fimel_title:io text_buffer set value []','data modify storage fimel_title:io neg_text_buffer set value []',
        'scoreboard players set #hud_offset sgs_ctx 0','function sanguosha:hud/rows',
        'function sanguosha:hud/overflow',
        'execute if score @s sgs_notice matches 1.. run function sanguosha:hud/notice',
        'execute unless score @s sgs_notice matches 1.. run function sanguosha:hud/status',
        'scoreboard players operation panel_id fbt_io = @s sgs_panel','function fimel_title:replace_panel',
        'scoreboard players operation @s fbt_panel = @s sgs_panel',
    ])
    put('hud/rows',[
        f'execute if score #hud_offset sgs_ctx >= {C} sgs_count run return 0',
        'scoreboard players operation #hud_order sgs_ctx = #viewer_order sgs_ctx',
        'scoreboard players operation #hud_order sgs_ctx += #hud_offset sgs_ctx',
        f'scoreboard players operation #hud_order sgs_ctx %= {C} sgs_count',
        f'execute as {B} if score @s sgs_order = #hud_order sgs_ctx run function sanguosha:hud/row',
        'scoreboard players add #hud_offset sgs_ctx 1','function sanguosha:hud/rows',
    ])
    put('hud/row',[
        'scoreboard players set #hud_side sgs_ctx 0',
        f'execute if score {C} sgs_mode matches 0 if score #hud_offset sgs_ctx matches 4.. run scoreboard players set #hud_side sgs_ctx 1',
        f'execute if score {C} sgs_mode matches 1 unless score @s sgs_team = #viewer_team sgs_ctx run scoreboard players set #hud_side sgs_ctx 1',
        'data modify storage sanguosha:hud anchor set value {x:8,y:-20,origin:"up-left",align:"left"}',
        'scoreboard players operation #hud_index sgs_ctx = #hud_left sgs_ctx',
        'execute if score #hud_side sgs_ctx matches 1 run data modify storage sanguosha:hud anchor set value {x:-8,y:-20,origin:"up-right",align:"right"}',
        'execute if score #hud_side sgs_ctx matches 1 run scoreboard players operation #hud_index sgs_ctx = #hud_right sgs_ctx',
        'scoreboard players set #row_height sgs_ctx -34','scoreboard players operation #hud_index sgs_ctx *= #row_height sgs_ctx',
        'scoreboard players remove #hud_index sgs_ctx 20',
        'execute store result storage sanguosha:hud anchor.y int 1 run scoreboard players get #hud_index sgs_ctx',
        'execute if score #hud_side sgs_ctx matches 0 run scoreboard players add #hud_left sgs_ctx 1',
        'execute if score #hud_side sgs_ctx matches 1 run scoreboard players add #hud_right sgs_ctx 1',
        'data modify storage sanguosha:hud header set value {text:"",color:"white",shadow_color:0,bold:false,extra:[{object:"player",player:{},hat:true},{text:" "},{text:""},{text:" · "},{text:"选将中",color:"white"},{text:" · "},{text:"?",color:"yellow"},{text:" "}]}',
        'data modify storage sanguosha:hud header.extra[0].player set from entity @s data.sgs.profile',
        'data modify storage sanguosha:hud header.extra[2] set from entity @s data.sgs.name',
        'execute if data entity @s data.sgs.hero.name run data modify storage sanguosha:hud header.extra[4].text set from entity @s data.sgs.hero.name',
        'scoreboard players set #show_role sgs_ctx 0',
        f'execute if score @s sgs_seat = #viewer_seat sgs_ctx run scoreboard players set #show_role sgs_ctx 1',
        'execute if score @s sgs_role matches 1 run scoreboard players set #show_role sgs_ctx 1',
        'execute if score @s sgs_alive matches 0 run scoreboard players set #show_role sgs_ctx 1',
        f'execute if score {C} sgs_state matches 3 run scoreboard players set #show_role sgs_ctx 1',
        *[f'execute if score #show_role sgs_ctx matches 1 if score @s sgs_role matches {role} run data modify storage sanguosha:hud header.extra[6] set value '+js({'text':name,'color':color}) for role,name,color in ((1,'主公','red'),(2,'忠臣','yellow'),(3,'反贼','green'),(4,'内奸','blue'))],
        *[f'execute if score {C} sgs_mode matches 1 if score @s sgs_team matches {team} run data modify storage sanguosha:hud header.extra[6] set value '+js({'text':name,'color':color}) for team,name,color in ((1,'红队','red'),(2,'蓝队','aqua'))],
        f'execute if score #hud_side sgs_ctx matches 0 if score {C} sgs_mode matches 1 if score {C} sgs_count matches 6 if score @s sgs_leader matches 1 run data modify storage sanguosha:hud header.extra append value {{text:"·主帅",color:"gold"}}',
        f'execute if score #hud_side sgs_ctx matches 1 if score {C} sgs_mode matches 1 if score {C} sgs_count matches 6 if score @s sgs_leader matches 1 run data modify storage sanguosha:hud header.extra[6].extra set value [{{text:"·主帅",color:"gold"}}]',
        'execute if score @s sgs_chain matches 1 run data modify storage sanguosha:hud header.extra append value {text:"\uEA02"}',
        *[f'execute if data entity @s data.sgs.judges[{{as_key:"{key}"}}] run data modify storage sanguosha:hud header.extra append value {{text:"{chr(code)}"}}' for key,code in (('lightning',0xEA03),('indulgence',0xEA04),('supply_shortage',0xEA05))],
        'execute if score @s sgs_face matches 1 run data modify storage sanguosha:hud header.extra append value {text:" 翻面",color:"aqua"}',
        'execute if score @s sgs_alive matches 0 run data modify storage sanguosha:hud header.extra append value {text:" 阵亡",color:"red"}',
        f'scoreboard players operation #active_seat sgs_ctx = {C} sgs_turn',
        f'execute if score {C} sgs_wait matches 1 run scoreboard players operation #active_seat sgs_ctx = {C} sgs_need',
        f'execute if score @s sgs_seat = #active_seat sgs_ctx if score {C} sgs_state matches 2 run data modify storage sanguosha:hud header.extra append value {{text:" ◀",color:"yellow"}}',
        f'execute if score #hud_side sgs_ctx matches 1 if score @s sgs_seat = #active_seat sgs_ctx if score {C} sgs_state matches 2 run data modify storage sanguosha:hud header.extra[-1].text set value "▶ "',
        'data modify storage fimel_title:io text set from storage sanguosha:hud header',
        'execute if score #hud_side sgs_ctx matches 1 run function sanguosha:hud/mirror',
        'function sanguosha:hud/line',
        'scoreboard players remove #hud_index sgs_ctx 13',
        'execute store result storage sanguosha:hud anchor.y int 1 run scoreboard players get #hud_index sgs_ctx',
        'data modify storage fimel_title:io text set value {text:"",shadow_color:0,bold:false,extra:[]}',
        *[f'execute if score @s sgs_maxhp matches {i}.. if score @s sgs_hp matches {i}.. run data modify storage fimel_title:io text.extra append value {{text:"\uEA00"}}' for i in range(1,6)],
        *[f'execute if score @s sgs_maxhp matches {i}.. unless score @s sgs_hp matches {i}.. run data modify storage fimel_title:io text.extra append value {{text:"\uEA01"}}' for i in range(1,6)],
        'execute store result storage sanguosha:hud count int 1 run data get entity @s data.sgs.hand',
        'function sanguosha:hud/hand_count with storage sanguosha:hud',
        *[f'execute if data entity @s data.sgs.equipment.{slot}.id run function sanguosha:hud/equipment {{slot:"{slot}"}}' for slot in ('weapon','armor','offhorse','defhorse')],
        'execute if score #hud_side sgs_ctx matches 1 run function sanguosha:hud/mirror',
        'function sanguosha:hud/line',
    ])
    # 仅镜像元素的排列，单个姓名、装备名及其子组件始终正常从左往右读。
    put('hud/mirror',[
        'data modify storage sanguosha:hud mirror_source set from storage fimel_title:io text.extra',
        'data modify storage fimel_title:io text.extra set value []',
        'function sanguosha:hud/mirror_next',
    ])
    put('hud/mirror_next',[
        'execute unless data storage sanguosha:hud mirror_source[0] run return 0',
        'data modify storage fimel_title:io text.extra prepend from storage sanguosha:hud mirror_source[0]',
        'data remove storage sanguosha:hud mirror_source[0]',
        'function sanguosha:hud/mirror_next',
    ])
    put('hud/hand_count','$data modify storage fimel_title:io text.extra append value {text:" 手牌$(count)",color:"white"}')
    put('hud/equipment',[
        'data modify storage fimel_title:io text.extra append value {text:" · ",color:"white"}',
        'data modify storage fimel_title:io text.extra append value {text:"",color:"aqua"}',
        '$data modify storage fimel_title:io text.extra[-1].text set from entity @s data.sgs.equipment.$(slot).name',
    ])
    put('hud/line',[
        'data modify storage fimel_title:io font set value "card:sanguosha/hud"',
        'data modify storage fimel_title:io neg_font set value "card:sanguosha/hud_neg"',
        'function sanguosha:hud/line_at with storage sanguosha:hud anchor',
    ])
    put('hud/line_at',[
        '$data modify storage fimel_title:io x set value $(x)d','$data modify storage fimel_title:io y set value $(y)d',
        '$data modify storage fimel_title:io origin set value "$(origin)"','$data modify storage fimel_title:io align set value "$(align)"',
        'data modify storage fimel_title:io dx set value 0d','data modify storage fimel_title:io dy set value 0d',
        # Native player objects are not glyphs: substitute half-width spacing
        # in BOTH invisible alignment copies instead of drawing three heads.
        'function fimel_title:new_part',
        'data modify storage fimel_title:io neg_text_buffer[-1].extra[0].extra[{object:"player"}] set value {text:"\uEA06"}',
        'data modify storage fimel_title:io text set value {text:""}',
        'function fimel_title:new_text',
    ])
    put('hud/notice',[
        'execute store result storage sanguosha:hud panel int 1 run scoreboard players get @s sgs_panel',
        'function sanguosha:hud/read_notice with storage sanguosha:hud','function sanguosha:hud/center',
    ])
    put('hud/center',[
        'data modify storage sanguosha:hud anchor set value {x:0,y:0,origin:"default",align:"middle"}',
        'function sanguosha:hud/line',
    ])
    put('hud/status',[
        'data modify storage fimel_title:io text set value {text:"等待行动",color:"yellow",extra:[]}',
        f'scoreboard players operation #active_seat sgs_ctx = {C} sgs_turn',
        f'execute if score {C} sgs_wait matches 1 run scoreboard players operation #active_seat sgs_ctx = {C} sgs_need',
        f'execute as {B} if score @s sgs_seat = #active_seat sgs_ctx run data modify storage fimel_title:io text.extra append from entity @s data.sgs.name',
        f'execute if score {C} sgs_phase matches 4 run data modify storage fimel_title:io text.text set value "出牌阶段 · "',
        f'execute if score {C} sgs_phase matches 5 run data modify storage fimel_title:io text.text set value "弃牌阶段：弃至手牌数不大于体力 · "',
        f'execute if score {C} sgs_wait matches 1 run data modify storage fimel_title:io text.text set value "等待响应／选择 · "',
        f'execute if score {C} sgs_phase matches 0 if score {C} sgs_wait matches 1 run data modify storage fimel_title:io text.text set value "等待选将 · "',
        'scoreboard players operation #aim_seat sgs_ctx = @s sgs_aim',
        f'execute if score {C} sgs_wait matches 0 if score @s sgs_seat = {C} sgs_turn if score #aim_seat sgs_ctx matches 1.. run function sanguosha:hud/aim',
        'execute if items entity @s weapon.mainhand *[minecraft:custom_data~{sanguosha:{head:1b}}] run function sanguosha:hud/held_head',
        'function sanguosha:hud/center',
    ])
    put('hud/aim',[
        'data modify storage fimel_title:io text set value {text:"已选中：",color:"yellow",extra:[]}',
        f'execute as {B} if score @s sgs_seat = #aim_seat sgs_ctx run data modify storage fimel_title:io text.extra append from entity @s data.sgs.name',
    ])
    put('hud/held_head',[
        'execute store result score #aim_seat sgs_ctx run data get entity @s SelectedItem.components."minecraft:custom_data".sanguosha.target',
        'function sanguosha:hud/aim',
    ])
    put('hud/overflow',[
        'scoreboard players operation #viewer_seat sgs_ctx = @s sgs_seat',
        f'tag @e[tag=sgs.view_part] remove sgs.view_part',
        f'execute as {B} if score @s sgs_seat = #viewer_seat sgs_ctx run tag @s add sgs.view_part',
        'execute store result score #hand_count sgs_ctx run data get entity @e[tag=sgs.view_part,limit=1] data.sgs.hand',
        'execute unless score #hand_count sgs_ctx matches 10.. run return 0',
        'scoreboard players set #hand_index sgs_ctx 8','scoreboard players set #hand_row sgs_ctx 0',
        'scoreboard players set #hand_size sgs_ctx 40','scoreboard players set #hand_columns sgs_ctx 12',
        'execute if score #hand_count sgs_ctx matches 21.. run scoreboard players set #hand_size sgs_ctx 32',
        'execute if score #hand_count sgs_ctx matches 21.. run scoreboard players set #hand_columns sgs_ctx 16',
        'execute if score #hand_count sgs_ctx matches 41.. run scoreboard players set #hand_size sgs_ctx 26',
        'execute if score #hand_count sgs_ctx matches 41.. run scoreboard players set #hand_columns sgs_ctx 24',
        'execute if score #hand_count sgs_ctx matches 81.. run scoreboard players set #hand_size sgs_ctx 22',
        'execute if score #hand_count sgs_ctx matches 81.. run scoreboard players set #hand_columns sgs_ctx 38',
        'function sanguosha:hud/overflow_row',
    ])
    put('hud/overflow_row',[
        'data modify storage fimel_title:io text set value {text:"",extra:[],shadow_color:0}',
        'scoreboard players set #hand_column sgs_ctx 0','function sanguosha:hud/overflow_cells',
        'execute store result storage sanguosha:hud hand_style.size int 1 run scoreboard players get #hand_size sgs_ctx',
        'function sanguosha:hud/hand_font with storage sanguosha:hud hand_style',
        'scoreboard players operation #hand_y sgs_ctx = #hand_row sgs_ctx','scoreboard players operation #hand_y sgs_ctx *= #hand_size sgs_ctx',
        # The bottom row ends at the hotbar, over the XP bar. Additional rows
        # stack upward, leaving the actionbar's text band clear.
        'scoreboard players remove #hand_y sgs_ctx 40',
        'execute if score #hand_row sgs_ctx matches 1.. run scoreboard players operation #hand_y sgs_ctx -= #hand_size sgs_ctx',
        'execute if score #hand_row sgs_ctx matches 1.. run scoreboard players add #hand_y sgs_ctx 54',
        'execute store result storage sanguosha:hud hand_style.y int 1 run scoreboard players get #hand_y sgs_ctx',
        'function sanguosha:hud/hand_line with storage sanguosha:hud hand_style',
        'scoreboard players add #hand_row sgs_ctx 1',
        'execute if score #hand_index sgs_ctx < #hand_count sgs_ctx run function sanguosha:hud/overflow_row',
    ])
    put('hud/hand_font',[
        '$data modify storage fimel_title:io font set value "card:sanguosha/hand_$(size)"',
        '$data modify storage fimel_title:io neg_font set value "card:sanguosha/hand_$(size)_neg"',
    ])
    put('hud/hand_line',[
        'data modify storage sanguosha:hud anchor set value {x:0,y:-40,origin:"default",align:"middle"}',
        '$data modify storage sanguosha:hud anchor.y set value $(y)',
        'function sanguosha:hud/line_at with storage sanguosha:hud anchor',
    ])
    put('hud/overflow_cells',[
        'execute if score #hand_column sgs_ctx >= #hand_columns sgs_ctx run return 0',
        'execute if score #hand_index sgs_ctx >= #hand_count sgs_ctx run return 0',
        'execute store result storage sanguosha:hud cell.index int 1 run scoreboard players get #hand_index sgs_ctx',
        'function sanguosha:hud/overflow_read with storage sanguosha:hud cell',
        'scoreboard players add #hand_column sgs_ctx 1','scoreboard players add #hand_index sgs_ctx 1',
        'function sanguosha:hud/overflow_cells',
    ])
    put('hud/overflow_read',[
        '$data modify storage sanguosha:hud card set from entity @e[tag=sgs.view_part,limit=1] data.sgs.hand[$(index)]',
        'function sanguosha:hud/overflow_glyph with storage sanguosha:hud card',
    ])
    put('hud/overflow_glyph','$function sanguosha:hud/glyph_$(id)')
    for i in range(160):put('hud/glyph_'+str(i+1),'data modify storage fimel_title:io text.extra append value '+js({'text':chr(0xE000+i)+chr(0xF000+i)}))


if __name__=='__main__':build()
