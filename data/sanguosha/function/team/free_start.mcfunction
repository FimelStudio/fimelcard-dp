execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_team matches 1 if score @s sgs_leader matches 1 run scoreboard players operation @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_turn = @s sgs_seat
tellraw @a[tag=sgs.audience] {"text":"[三国杀] 本局采用自选武将：各玩家依次从所有未选武将中选择，选完后由蓝方主帅选择先手方。","color":"gold"}
function sanguosha:setup/hero_next
