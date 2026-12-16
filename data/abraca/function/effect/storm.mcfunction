scoreboard players operation #ctx ab_ctx = @s ab_id
execute as @a[tag=ab.hit] if score @s ab_id = #ctx ab_ctx run tag @s remove ab.hit
execute as @a[tag=ab.target] if score @s ab_id = #ctx ab_ctx run tag @s remove ab.target
function abraca:effect/target_right
execute as @a[tag=ab.target] if score @s ab_id = #ctx ab_ctx run scoreboard players remove @s ab_hp 1
# 原中文：["[闪电暴风雨] ","失去1点生命。"]
execute as @a[tag=ab.target] if score @s ab_id = #ctx ab_ctx run tellraw @a[tag=ab.audience] [{"translate":"fimel_card.game.04.abraca.effect.storm.text_001","fallback":"[闪电暴风雨] ",color:'aqua'},{selector:'@s',color:'gold'},{"translate":"fimel_card.game.04.abraca.effect.storm.text_003","fallback":"失去1点生命。",color:'red'}]
execute as @a[tag=ab.target] if score @s ab_id = #ctx ab_ctx run tag @s add ab.hit
execute as @a[tag=ab.target] if score @s ab_id = #ctx ab_ctx run tag @s remove ab.target
function abraca:effect/target_left
execute as @a[tag=ab.target,tag=!ab.hit] if score @s ab_id = #ctx ab_ctx run scoreboard players remove @s ab_hp 1
# 原中文：["[闪电暴风雨] ","失去1点生命。"]
execute as @a[tag=ab.target,tag=!ab.hit] if score @s ab_id = #ctx ab_ctx run tellraw @a[tag=ab.audience] [{"translate":"fimel_card.game.04.abraca.effect.storm.text_001","fallback":"[闪电暴风雨] ",color:'aqua'},{selector:'@s',color:'gold'},{"translate":"fimel_card.game.04.abraca.effect.storm.text_003","fallback":"失去1点生命。",color:'red'}]
execute as @a[tag=ab.target] if score @s ab_id = #ctx ab_ctx run tag @s remove ab.target
execute as @a[tag=ab.hit] if score @s ab_id = #ctx ab_ctx run tag @s remove ab.hit
# 原中文：["[闪电暴风雨] ","左右相邻玩家各失去1点生命。"]
tellraw @a[tag=ab.player] [{"translate":"fimel_card.game.04.abraca.effect.storm.text_001","fallback":"[闪电暴风雨] ",color:'aqua'},{"translate":"fimel_card.game.04.abraca.effect.storm.text_002","fallback":"左右相邻玩家各失去1点生命。",color:'gray'}]
