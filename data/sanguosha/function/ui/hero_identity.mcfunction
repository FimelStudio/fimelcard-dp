# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_mode matches 2 run return run function sanguosha:ddz/hero_identity
# 原中文：["你的身份：主公。你先选将，体力上限额外增加1。"]
execute if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_role matches 1 run function sanguosha:ui/text {"text":{"translate":"fimel_card.game.24.sanguosha.ui.hero_identity.text_001","fallback":"你的身份：主公。你先选将，体力上限额外增加1。","color":"gold"}}
# 原中文：["你的身份：忠臣。请勿向其他玩家透露你的身份。"]
execute if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_role matches 2 run function sanguosha:ui/text {"text":{"translate":"fimel_card.game.24.sanguosha.ui.hero_identity.text_002","fallback":"你的身份：忠臣。请勿向其他玩家透露你的身份。","color":"yellow"}}
# 原中文：["你的身份：反贼。请勿向其他玩家透露你的身份。"]
execute if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_role matches 3 run function sanguosha:ui/text {"text":{"translate":"fimel_card.game.24.sanguosha.ui.hero_identity.text_003","fallback":"你的身份：反贼。请勿向其他玩家透露你的身份。","color":"red"}}
# 原中文：["你的身份：内奸。请勿向其他玩家透露你的身份。"]
execute if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_role matches 4 run function sanguosha:ui/text {"text":{"translate":"fimel_card.game.24.sanguosha.ui.hero_identity.text_004","fallback":"你的身份：内奸。请勿向其他玩家透露你的身份。","color":"light_purple"}}
