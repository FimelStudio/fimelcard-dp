function sanguosha:visual/refresh
execute as @a[tag=sgs.audience] run function sanguosha:input/sync
execute as @a[tag=sgs.audience] run function sanguosha:hud/build
scoreboard players set @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_dirty 0
