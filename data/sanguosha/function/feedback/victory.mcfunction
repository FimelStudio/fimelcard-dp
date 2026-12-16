# 原中文：["本局结束"]
data modify storage sanguosha:runtime outcome set value {name:{"translate":"fimel_card.game.24.sanguosha.feedback.victory.name_001","fallback":"本局结束"}}
# 原中文：["红队获胜"]
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_win matches 1 run data modify storage sanguosha:runtime outcome.name set value {"translate":"fimel_card.game.24.sanguosha.feedback.victory.value_001","fallback":"红队获胜"}
# 原中文：["蓝队获胜"]
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_win matches 2 run data modify storage sanguosha:runtime outcome.name set value {"translate":"fimel_card.game.24.sanguosha.feedback.victory.value_002","fallback":"蓝队获胜"}
# 原中文：["反贼获胜"]
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_win matches 3 run data modify storage sanguosha:runtime outcome.name set value {"translate":"fimel_card.game.24.sanguosha.feedback.victory.value_003","fallback":"反贼获胜"}
# 原中文：["主公与忠臣获胜"]
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_win matches 4 run data modify storage sanguosha:runtime outcome.name set value {"translate":"fimel_card.game.24.sanguosha.feedback.victory.value_004","fallback":"主公与忠臣获胜"}
# 原中文：["内奸独自获胜"]
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_win matches 5 run data modify storage sanguosha:runtime outcome.name set value {"translate":"fimel_card.game.24.sanguosha.feedback.victory.value_005","fallback":"内奸独自获胜"}
# 原中文：["地主获胜"]
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_mode matches 2 if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_win matches 1 run data modify storage sanguosha:runtime outcome.name set value {"translate":"fimel_card.game.24.sanguosha.feedback.victory.value_006","fallback":"地主获胜"}
# 原中文：["农民获胜"]
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_mode matches 2 if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_win matches 2 run data modify storage sanguosha:runtime outcome.name set value {"translate":"fimel_card.game.24.sanguosha.feedback.victory.value_007","fallback":"农民获胜"}
# 原中文：["[三国杀] "]
tellraw @a[tag=sgs.audience] [{"translate":"fimel_card.game.24.sanguosha.feedback.victory.text_001","fallback":"[三国杀] ",color:"gold"},{nbt:"outcome.name",storage:"sanguosha:runtime",interpret:true,color:"green"}]
execute as @e[type=minecraft:marker,tag=sgs.board] run function sanguosha:feedback/reveal_role
execute as @a[tag=sgs.audience] run function sanguosha:feedback/result_player
