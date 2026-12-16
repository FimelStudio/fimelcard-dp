scoreboard players set @e[type=minecraft:marker,tag=sgs.board] sgs_acted 0
scoreboard players add @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_round 1
# 原中文：["[三国杀] 双方存活角色均已行动，重置行动标记，开始下一轮。"]
tellraw @a[tag=sgs.audience] {"translate":"fimel_card.game.24.sanguosha.team.new_round.text_001","fallback":"[三国杀] 双方存活角色均已行动，重置行动标记，开始下一轮。","color":"gold"}
