# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
scoreboard players operation #value av_ctx = #action av_ctx
scoreboard players remove #value av_ctx 19
scoreboard players operation @a[tag=av.actor,limit=1] av_vote = #value av_ctx
clear @a[tag=av.actor,limit=1] *[minecraft:custom_data~{avalon:{ballot:1b}}]
# 原中文：["表决已提交，请等待其他玩家。"]
tellraw @a[tag=av.actor,limit=1] {"translate":"fimel_card.game.16.avalon.input.vote.text_001","fallback":"表决已提交，请等待其他玩家。",color:"green"}
scoreboard players set #done av_ctx 0
execute as @a[tag=av.audience,scores={av_vote=1..2}] run scoreboard players add #done av_ctx 1
execute if score #done av_ctx = @s av_players run function avalon:game/vote_result
