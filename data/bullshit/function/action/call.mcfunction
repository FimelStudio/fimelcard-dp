# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
execute if score @s bw_used matches 1 run return 0
scoreboard players operation #seat bw_ctx = #action bw_ctx
scoreboard players remove #seat bw_ctx 400
execute if score @s bw_seat = #seat bw_ctx run return 0
tag @a[tag=bw.call_target] remove bw.call_target
execute as @a[tag=bw.player] if score @s bw_id = #ctx bw_ctx if score @s bw_seat = #seat bw_ctx run tag @s add bw.call_target
# 原中文：["该座位没有玩家。"]
execute unless entity @a[tag=bw.call_target,limit=1] run tellraw @s {"translate":"fimel_card.game.05.bullshit.action.call.text_001","fallback":"该座位没有玩家。",color:"red"}
execute unless entity @a[tag=bw.call_target,limit=1] run return 0
function bullshit:player/mark_audience
scoreboard players set @a[tag=bw.audience] bw_bs 0
scoreboard players set @a[tag=bw.call_target,limit=1] bw_bs 1
scoreboard players set @s bw_used 1
clear @s minecraft:paper[minecraft:custom_data~{bullshit:{card:1b,kind:'call'}}]
# 原中文：["[净他喵扯淡！] ","质疑了 ","，将在结算时揭晓。"]
tellraw @a[tag=bw.audience] [{"translate":"fimel_card.game.05.bullshit.action.call.text_002","fallback":"[净他喵扯淡！] ",color:'red'},{selector:'@s',color:'gold'},{"translate":"fimel_card.game.05.bullshit.action.call.text_003","fallback":"质疑了 ",color:'gray'},{selector:'@a[tag=bw.call_target,limit=1]',color:'yellow'},{"translate":"fimel_card.game.05.bullshit.action.call.text_004","fallback":"，将在结算时揭晓。",color:'gray'}]
tag @a[tag=bw.call_target] remove bw.call_target
tag @a[tag=bw.audience] remove bw.audience
