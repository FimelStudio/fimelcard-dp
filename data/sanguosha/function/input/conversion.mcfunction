# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
scoreboard players set #conversion_bad sgs_ctx 0
execute unless score @s sgs_cast matches 1.. run return 0
scoreboard players set #conversion_ok sgs_ctx 0
execute if score @s sgs_cast matches 1 if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_hero matches 9 if data storage sanguosha:runtime response{red:1} run scoreboard players set #conversion_ok sgs_ctx 1
execute if score @s sgs_cast matches 1 if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_hero matches 12 if data storage sanguosha:runtime response{key:"jink"} run scoreboard players set #conversion_ok sgs_ctx 1
execute if score @s sgs_cast matches 8 if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_hero matches 16 if data storage sanguosha:runtime response{red:0} run scoreboard players set #conversion_ok sgs_ctx 1
execute if score @s sgs_cast matches 19 if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_hero matches 20 if data storage sanguosha:runtime response{suit:3} run scoreboard players set #conversion_ok sgs_ctx 1
execute unless score #conversion_ok sgs_ctx matches 1 run scoreboard players set #conversion_bad sgs_ctx 1
# 原中文：["这张牌不符合已启用技能的转换条件；可以在手牌窗口取消转换。"]
execute unless score #conversion_ok sgs_ctx matches 1 run return run function sanguosha:feedback/notice {"text":{"translate":"fimel_card.game.24.sanguosha.input.conversion.text_001","fallback":"这张牌不符合已启用技能的转换条件；可以在手牌窗口取消转换。","color":"red"}}
execute store result storage sanguosha:runtime frame.kind int 1 run scoreboard players get @s sgs_cast
execute if score @s sgs_cast matches 1 if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_hero matches 9 run data modify storage sanguosha:runtime frame.skill set value "wusheng"
execute if score @s sgs_cast matches 1 if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_hero matches 12 run data modify storage sanguosha:runtime frame.skill set value "longdan"
execute if score @s sgs_cast matches 8 run data modify storage sanguosha:runtime frame.skill set value "qixi"
execute if score @s sgs_cast matches 19 run data modify storage sanguosha:runtime frame.skill set value "guose"
