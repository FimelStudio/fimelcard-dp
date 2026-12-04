execute store result score #roll ab_ctx run random value 1..3
scoreboard players operation #ctx ab_ctx = @s ab_id
# 原中文：["[古代巨龙] ","随机伤害为","点；除施法者外的所有玩家各失去该数值的生命。"]
execute as @a[tag=ab.player] if score @s ab_id = #ctx ab_ctx run tellraw @s [{"translate":"fimel_card.game.04.abraca.effect.dragon.text_005","fallback":"[古代巨龙] ",color:'red',bold:true},{"translate":"fimel_card.game.04.abraca.effect.dragon.text_001","fallback":"随机伤害为",color:'gray'},{score:{name:'#roll',objective:'ab_ctx'},color:'gold'},{"translate":"fimel_card.game.04.abraca.effect.dragon.text_002","fallback":"点；除施法者外的所有玩家各失去该数值的生命。",color:'gray'}]
execute as @a[tag=ab.player,tag=!ab.actor] if score @s ab_id = #ctx ab_ctx run scoreboard players operation @s ab_hp -= #roll ab_ctx
# 原中文：["[古代巨龙] ","受到 "," 点伤害。"]
execute as @a[tag=ab.player,tag=!ab.actor] if score @s ab_id = #ctx ab_ctx run tellraw @a[tag=ab.audience] [{"translate":"fimel_card.game.04.abraca.effect.dragon.text_005","fallback":"[古代巨龙] ",color:'red'},{selector:'@s',color:'gold'},{"translate":"fimel_card.game.04.abraca.effect.dragon.text_003","fallback":"受到 ",color:'gray'},{score:{name:'#roll',objective:'ab_ctx'},color:'gold'},{"translate":"fimel_card.game.04.abraca.effect.dragon.text_004","fallback":" 点伤害。",color:'red'}]
