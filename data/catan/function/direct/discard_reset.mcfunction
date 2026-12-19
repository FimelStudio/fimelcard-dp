scoreboard players set @s ca_g0 0
scoreboard players set @s ca_g1 0
scoreboard players set @s ca_g2 0
scoreboard players set @s ca_g3 0
scoreboard players set @s ca_g4 0
execute if score @s ca_side matches 1 run data modify entity @e[tag=ca.current,limit=1] data.ca_discard.p1 set value []
execute if score @s ca_side matches 2 run data modify entity @e[tag=ca.current,limit=1] data.ca_discard.p2 set value []
execute if score @s ca_side matches 3 run data modify entity @e[tag=ca.current,limit=1] data.ca_discard.p3 set value []
execute if score @s ca_side matches 4 run data modify entity @e[tag=ca.current,limit=1] data.ca_discard.p4 set value []
