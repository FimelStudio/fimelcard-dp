scoreboard players set #hud_side sgs_ctx 0
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_mode matches 0 if score #hud_offset sgs_ctx matches 4.. run scoreboard players set #hud_side sgs_ctx 1
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_mode matches 1..2 unless score @s sgs_team = #viewer_team sgs_ctx run scoreboard players set #hud_side sgs_ctx 1
data modify storage sanguosha:hud anchor set value {x:8,y:-20,origin:"up-left",align:"left"}
scoreboard players operation #hud_index sgs_ctx = #hud_left sgs_ctx
execute if score #hud_side sgs_ctx matches 1 run data modify storage sanguosha:hud anchor set value {x:-8,y:-20,origin:"up-right",align:"right"}
execute if score #hud_side sgs_ctx matches 1 run scoreboard players operation #hud_index sgs_ctx = #hud_right sgs_ctx
scoreboard players set #row_height sgs_ctx -34
scoreboard players operation #hud_index sgs_ctx *= #row_height sgs_ctx
scoreboard players remove #hud_index sgs_ctx 20
execute store result storage sanguosha:hud anchor.y int 1 run scoreboard players get #hud_index sgs_ctx
execute if score #hud_side sgs_ctx matches 0 run scoreboard players add #hud_left sgs_ctx 1
execute if score #hud_side sgs_ctx matches 1 run scoreboard players add #hud_right sgs_ctx 1
# 原中文：["选将中"]
data modify storage sanguosha:hud header set value {text:"",color:"white",shadow_color:0,bold:false,extra:[{object:"player",player:{},hat:true},{text:" "},{text:""},{text:" · "},{"translate":"fimel_card.game.24.sanguosha.hud.row.text_001","fallback":"选将中",color:"white"},{text:" · "},{text:"?",color:"yellow"},{text:" "}]}
data modify storage sanguosha:hud header.extra[0].player set from entity @s data.sgs.profile
data modify storage sanguosha:hud header.extra[2] set from entity @s data.sgs.name
execute if data entity @s data.sgs.hero.name run data modify storage cardtable:i18n value set from entity @s data.sgs.hero.name
execute if data entity @s data.sgs.hero.name run function sanguosha:i18n/coerce
execute if data entity @s data.sgs.hero.name run function cardtable:i18n/clear_content {"source":"storage","target":"sanguosha:hud","path":"header.extra[4]"}
execute if data entity @s data.sgs.hero.name run data modify storage sanguosha:hud header.extra[4] merge from storage cardtable:i18n component
scoreboard players set #show_role sgs_ctx 0
execute if score @s sgs_seat = #viewer_seat sgs_ctx run scoreboard players set #show_role sgs_ctx 1
execute if score @s sgs_role matches 1 run scoreboard players set #show_role sgs_ctx 1
execute if score @s sgs_alive matches 0 run scoreboard players set #show_role sgs_ctx 1
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_state matches 3 run scoreboard players set #show_role sgs_ctx 1
# 原中文：["主公"]
execute if score #show_role sgs_ctx matches 1 if score @s sgs_role matches 1 run data modify storage sanguosha:hud header.extra[6] set value {"translate":"fimel_card.game.24.sanguosha.hud.row.text_002","fallback":"主公","color":"red"}
# 原中文：["忠臣"]
execute if score #show_role sgs_ctx matches 1 if score @s sgs_role matches 2 run data modify storage sanguosha:hud header.extra[6] set value {"translate":"fimel_card.game.24.sanguosha.hud.row.text_003","fallback":"忠臣","color":"yellow"}
# 原中文：["反贼"]
execute if score #show_role sgs_ctx matches 1 if score @s sgs_role matches 3 run data modify storage sanguosha:hud header.extra[6] set value {"translate":"fimel_card.game.24.sanguosha.hud.row.text_004","fallback":"反贼","color":"green"}
# 原中文：["内奸"]
execute if score #show_role sgs_ctx matches 1 if score @s sgs_role matches 4 run data modify storage sanguosha:hud header.extra[6] set value {"translate":"fimel_card.game.24.sanguosha.hud.row.text_005","fallback":"内奸","color":"blue"}
# 原中文：["红队"]
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_mode matches 1..2 if score @s sgs_team matches 1 run data modify storage sanguosha:hud header.extra[6] set value {"translate":"fimel_card.game.24.sanguosha.hud.row.text_006","fallback":"红队","color":"red"}
# 原中文：["蓝队"]
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_mode matches 1..2 if score @s sgs_team matches 2 run data modify storage sanguosha:hud header.extra[6] set value {"translate":"fimel_card.game.24.sanguosha.hud.row.text_007","fallback":"蓝队","color":"aqua"}
# 原中文：["·主帅"]
execute if score #hud_side sgs_ctx matches 0 if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_mode matches 1..2 if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_count matches 6 if score @s sgs_leader matches 1 run data modify storage sanguosha:hud header.extra append value {"translate":"fimel_card.game.24.sanguosha.hud.row.text_008","fallback":"·主帅",color:"gold"}
# 原中文：["·主帅"]
execute if score #hud_side sgs_ctx matches 1 if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_mode matches 1..2 if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_count matches 6 if score @s sgs_leader matches 1 run data modify storage sanguosha:hud header.extra[6].extra set value [{"translate":"fimel_card.game.24.sanguosha.hud.row.text_008","fallback":"·主帅",color:"gold"}]
execute if score @s sgs_chain matches 1 run data modify storage sanguosha:hud header.extra append value {text:""}
execute if data entity @s data.sgs.judges[{as_key:"lightning"}] run data modify storage sanguosha:hud header.extra append value {text:""}
execute if data entity @s data.sgs.judges[{as_key:"indulgence"}] run data modify storage sanguosha:hud header.extra append value {text:""}
execute if data entity @s data.sgs.judges[{as_key:"supply_shortage"}] run data modify storage sanguosha:hud header.extra append value {text:""}
# 原中文：[" 翻面"]
execute if score @s sgs_face matches 1 run data modify storage sanguosha:hud header.extra append value {"translate":"fimel_card.game.24.sanguosha.hud.row.text_009","fallback":" 翻面",color:"aqua"}
# 原中文：[" 阵亡"]
execute if score @s sgs_alive matches 0 run data modify storage sanguosha:hud header.extra append value {"translate":"fimel_card.game.24.sanguosha.hud.row.text_010","fallback":" 阵亡",color:"red"}
scoreboard players operation #active_seat sgs_ctx = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_turn
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_wait matches 1 run scoreboard players operation #active_seat sgs_ctx = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_need
execute if score @s sgs_seat = #active_seat sgs_ctx if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_state matches 2 run data modify storage sanguosha:hud header.extra append value {text:" ◀",color:"yellow"}
execute if score #hud_side sgs_ctx matches 1 if score @s sgs_seat = #active_seat sgs_ctx if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_state matches 2 run data modify storage sanguosha:hud header.extra[-1].text set value "▶ "
# 原中文：["地主"]
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_mode matches 2 if score @s sgs_team matches 1 run data modify storage sanguosha:hud header.extra[6] set value {"translate":"fimel_card.game.24.sanguosha.hud.row.text_011","fallback":"地主","color":"red"}
# 原中文：["农民"]
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_mode matches 2 if score @s sgs_team matches 2 run data modify storage sanguosha:hud header.extra[6] set value {"translate":"fimel_card.game.24.sanguosha.hud.row.text_012","fallback":"农民","color":"green"}
data modify storage fimel_title:io text set from storage sanguosha:hud header
execute if score #hud_side sgs_ctx matches 1 run function sanguosha:hud/mirror
function sanguosha:hud/line
scoreboard players remove #hud_index sgs_ctx 13
execute store result storage sanguosha:hud anchor.y int 1 run scoreboard players get #hud_index sgs_ctx
data modify storage fimel_title:io text set value {text:"",shadow_color:0,bold:false,extra:[]}
execute if score @s sgs_maxhp matches 1.. if score @s sgs_hp matches 1.. run data modify storage fimel_title:io text.extra append value {text:""}
execute if score @s sgs_maxhp matches 2.. if score @s sgs_hp matches 2.. run data modify storage fimel_title:io text.extra append value {text:""}
execute if score @s sgs_maxhp matches 3.. if score @s sgs_hp matches 3.. run data modify storage fimel_title:io text.extra append value {text:""}
execute if score @s sgs_maxhp matches 4.. if score @s sgs_hp matches 4.. run data modify storage fimel_title:io text.extra append value {text:""}
execute if score @s sgs_maxhp matches 5.. if score @s sgs_hp matches 5.. run data modify storage fimel_title:io text.extra append value {text:""}
execute if score @s sgs_maxhp matches 1.. unless score @s sgs_hp matches 1.. run data modify storage fimel_title:io text.extra append value {text:""}
execute if score @s sgs_maxhp matches 2.. unless score @s sgs_hp matches 2.. run data modify storage fimel_title:io text.extra append value {text:""}
execute if score @s sgs_maxhp matches 3.. unless score @s sgs_hp matches 3.. run data modify storage fimel_title:io text.extra append value {text:""}
execute if score @s sgs_maxhp matches 4.. unless score @s sgs_hp matches 4.. run data modify storage fimel_title:io text.extra append value {text:""}
execute if score @s sgs_maxhp matches 5.. unless score @s sgs_hp matches 5.. run data modify storage fimel_title:io text.extra append value {text:""}
execute store result storage sanguosha:hud count int 1 run data get entity @s data.sgs.hand
function sanguosha:hud/hand_count with storage sanguosha:hud
execute if data entity @s data.sgs.equipment.weapon.id run function sanguosha:hud/equipment {slot:"weapon"}
execute if data entity @s data.sgs.equipment.armor.id run function sanguosha:hud/equipment {slot:"armor"}
execute if data entity @s data.sgs.equipment.offhorse.id run function sanguosha:hud/equipment {slot:"offhorse"}
execute if data entity @s data.sgs.equipment.defhorse.id run function sanguosha:hud/equipment {slot:"defhorse"}
execute if score #hud_side sgs_ctx matches 1 run function sanguosha:hud/mirror
function sanguosha:hud/line
