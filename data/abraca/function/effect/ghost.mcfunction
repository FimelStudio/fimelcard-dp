scoreboard players operation #ctx ab_ctx = @s ab_id
execute as @a[tag=ab.player,tag=!ab.actor] if score @s ab_id = #ctx ab_ctx run scoreboard players remove @s ab_hp 1
# 原中文：["[黑暗幽灵] ","失去1点生命。"]
execute as @a[tag=ab.player,tag=!ab.actor] if score @s ab_id = #ctx ab_ctx run tellraw @a[tag=ab.audience] [{"translate":"fimel_card.game.04.abraca.effect.ghost.text_001","fallback":"[黑暗幽灵] ",color:'dark_gray'},{selector:'@s',color:'gold'},{"translate":"fimel_card.game.04.abraca.effect.ghost.text_003","fallback":"失去1点生命。",color:'red'}]
scoreboard players add @a[tag=ab.actor,limit=1] ab_hp 1
# 原中文：["[黑暗幽灵] ","其他玩家失去1点生命，施法者回复1点生命。"]
tellraw @a[tag=ab.player] [{"translate":"fimel_card.game.04.abraca.effect.ghost.text_001","fallback":"[黑暗幽灵] ",color:'dark_gray'},{"translate":"fimel_card.game.04.abraca.effect.ghost.text_002","fallback":"其他玩家失去1点生命，施法者回复1点生命。",color:'gray'}]
