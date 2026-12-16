# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
scoreboard players add #ui_serial sgs_ctx 1
execute if score #ui_serial sgs_ctx matches 200001.. run scoreboard players set #ui_serial sgs_ctx 1
scoreboard players operation @s sgs_nonce = #ui_serial sgs_ctx
scoreboard players operation @s sgs_uiepoch = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_epoch
scoreboard players operation @s sgs_uitbl = @s sgs_table
scoreboard players operation @s sgs_uiload = #load sgs_ctx
scoreboard players set #ui_factor sgs_ctx 10000
scoreboard players operation #ui_base sgs_ctx = @s sgs_nonce
scoreboard players operation #ui_base sgs_ctx *= #ui_factor sgs_ctx
scoreboard players set @s sgs_ui 0
scoreboard players enable @s sgs_ui
# 原中文：["三国杀 · 手牌与行动"]
data modify storage sanguosha:ui dialog set value {title:{"translate":"fimel_card.game.24.sanguosha.ui.nonce.text_001","fallback":"三国杀 · 手牌与行动",color:"gold"},body:[],actions:[]}
data modify storage sanguosha:ui grid set value {text:"",extra:[]}
data modify entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.options set value []
data modify entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.allowed set value []
