# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["好人只能提交任务成功，请丢出绿色染料。"]
execute if score #action av_ctx matches 31 unless score @a[tag=av.actor,limit=1] av_role matches 4..7 run return run tellraw @a[tag=av.actor,limit=1] {"translate":"fimel_card.game.16.avalon.input.mission.text_001","fallback":"好人只能提交任务成功，请丢出绿色染料。",color:"red"}
scoreboard players operation #value av_ctx = #action av_ctx
scoreboard players remove #value av_ctx 29
scoreboard players operation @a[tag=av.actor,limit=1] av_mission = #value av_ctx
clear @a[tag=av.actor,limit=1] *[minecraft:custom_data~{avalon:{ballot:1b}}]
# 原中文：["表决已提交，请等待其他玩家。"]
tellraw @a[tag=av.actor,limit=1] {"translate":"fimel_card.game.16.avalon.input.mission.text_002","fallback":"表决已提交，请等待其他玩家。",color:"green"}
scoreboard players set #done av_ctx 0
execute as @a[tag=av.audience,scores={av_selected=1,av_mission=1..2}] run scoreboard players add #done av_ctx 1
execute if score #done av_ctx = @s av_need run function avalon:game/mission_result
