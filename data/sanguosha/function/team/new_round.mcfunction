scoreboard players set @e[type=minecraft:marker,tag=sgs.board] sgs_acted 0
scoreboard players add @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_round 1
tellraw @a[tag=sgs.audience] {"text":"[三国杀] 双方存活角色均已行动，重置行动标记，开始下一轮。","color":"gold"}
