execute store result score #voice sgs_ctx run random value 1..2
execute if score #voice sgs_ctx matches 1 as @a[tag=sgs.audience] at @s run playsound card:sanguosha.skill.sunce_yinghun1 master @s ~ ~ ~ 0.65
execute if score #voice sgs_ctx matches 2 as @a[tag=sgs.audience] at @s run playsound card:sanguosha.skill.sunce_yinghun2 master @s ~ ~ ~ 0.65
