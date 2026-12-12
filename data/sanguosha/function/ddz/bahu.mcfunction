execute as @e[type=minecraft:marker,tag=sgs.actor,limit=1] run function sanguosha:deck/draw {n:1}
tellraw @a[tag=sgs.audience] {"text":"[三国杀] 地主发动【跋扈】：准备阶段摸1张牌，本回合出牌阶段可额外使用1张杀。","color":"gold"}
