scoreboard players add @a[tag=ab.actor,limit=1] ab_hp 1
# 原中文：["[魔法药水] ","回复1点生命。"]
tellraw @a[tag=ab.actor,limit=1] [{"translate":"fimel_card.game.04.abraca.effect.potion.text_001","fallback":"[魔法药水] ",color:'green'},{"translate":"fimel_card.game.04.abraca.effect.potion.text_002","fallback":"回复1点生命。",color:'gray'}]
