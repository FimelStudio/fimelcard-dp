execute store result score #voice sgs_ctx run random value 1..3
execute if score #voice sgs_ctx matches 1 as @a[tag=sgs.audience] at @s run playsound card:sanguosha.skill.longdan1 master @s ~ ~ ~ 0.65
execute if score #voice sgs_ctx matches 2 as @a[tag=sgs.audience] at @s run playsound card:sanguosha.skill.longdan2 master @s ~ ~ ~ 0.65
execute if score #voice sgs_ctx matches 3 as @a[tag=sgs.audience] at @s run playsound card:sanguosha.skill.longdan3 master @s ~ ~ ~ 0.65
