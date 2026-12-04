scoreboard players operation #ctx ab_ctx = @s ab_id
execute as @a[tag=ab.target] if score @s ab_id = #ctx ab_ctx run tag @s remove ab.target
function abraca:effect/target_left
execute as @a[tag=ab.target] if score @s ab_id = #ctx ab_ctx run scoreboard players remove @s ab_hp 1
# 原中文：["[暴风雪] ","失去1点生命。"]
execute as @a[tag=ab.target] if score @s ab_id = #ctx ab_ctx run tellraw @a[tag=ab.audience] [{"translate":"fimel_card.game.04.abraca.effect.blizzard.text_001","fallback":"[暴风雪] ",color:'white'},{selector:'@s',color:'gold'},{"translate":"fimel_card.game.04.abraca.effect.blizzard.text_002","fallback":"失去1点生命。",color:'red'}]
execute as @a[tag=ab.target] if score @s ab_id = #ctx ab_ctx run tag @s remove ab.target
# 原中文：["[暴风雪] ","左侧相邻玩家失去1点生命。"]
tellraw @a[tag=ab.player] [{"translate":"fimel_card.game.04.abraca.effect.blizzard.text_001","fallback":"[暴风雪] ",color:'white'},{"translate":"fimel_card.game.04.abraca.effect.blizzard.text_003","fallback":"左侧相邻玩家失去1点生命。",color:'gray'}]
