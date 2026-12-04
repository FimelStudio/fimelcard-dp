execute store result score #roll ab_ctx run random value 1..3
scoreboard players operation @a[tag=ab.actor,limit=1] ab_hp += #roll ab_ctx
# 原中文：["[甜蜜的梦] ","随机回复为","点；你回复该数值的生命（最多6点）。"]
tellraw @a[tag=ab.actor,limit=1] [{"translate":"fimel_card.game.04.abraca.effect.dream.text_001","fallback":"[甜蜜的梦] ",color:'light_purple',bold:true},{"translate":"fimel_card.game.04.abraca.effect.dream.text_002","fallback":"随机回复为",color:'gray'},{score:{name:'#roll',objective:'ab_ctx'},color:'gold'},{"translate":"fimel_card.game.04.abraca.effect.dream.text_003","fallback":"点；你回复该数值的生命（最多6点）。",color:'gray'}]
