# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_mode matches 2 run return run function sanguosha:ddz/hero_identity
execute if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_role matches 1 run function sanguosha:ui/text {"text":{"text":"你的身份：主公。你先选将，体力上限额外增加1。","color":"gold"}}
execute if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_role matches 2 run function sanguosha:ui/text {"text":{"text":"你的身份：忠臣。请勿向其他玩家透露你的身份。","color":"yellow"}}
execute if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_role matches 3 run function sanguosha:ui/text {"text":{"text":"你的身份：反贼。请勿向其他玩家透露你的身份。","color":"red"}}
execute if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_role matches 4 run function sanguosha:ui/text {"text":{"text":"你的身份：内奸。请勿向其他玩家透露你的身份。","color":"light_purple"}}
