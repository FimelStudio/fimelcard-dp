scoreboard players operation #ctx ab_ctx = @s ab_id
execute as @a[tag=ab.target] if score @s ab_id = #ctx ab_ctx run tag @s remove ab.target
function abraca:effect/target_right
execute as @a[tag=ab.target] if score @s ab_id = #ctx ab_ctx run scoreboard players remove @s ab_hp 1
# 原中文：["[火球] ","失去1点生命。"]
execute as @a[tag=ab.target] if score @s ab_id = #ctx ab_ctx run tellraw @a[tag=ab.audience] [{"translate":"fimel_card.game.04.abraca.effect.fireball.text_001","fallback":"[火球] ",color:'red'},{selector:'@s',color:'gold'},{"translate":"fimel_card.game.04.abraca.effect.fireball.text_003","fallback":"失去1点生命。",color:'red'}]
execute as @a[tag=ab.target] if score @s ab_id = #ctx ab_ctx run tag @s remove ab.target
# 原中文：["[火球] ","右侧相邻玩家失去1点生命。"]
tellraw @a[tag=ab.player] [{"translate":"fimel_card.game.04.abraca.effect.fireball.text_001","fallback":"[火球] ",color:'red'},{"translate":"fimel_card.game.04.abraca.effect.fireball.text_002","fallback":"右侧相邻玩家失去1点生命。",color:'gray'}]
