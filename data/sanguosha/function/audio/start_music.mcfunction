function sanguosha:audio/stop_music
function sanguosha:audio/clock
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_state matches 2 at @s run playsound card:sanguosha.system.background record @s ~ ~ ~ 0.10
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_state matches 2 run scoreboard players set @s sgs_musicttl 4440
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_state matches 2 store result score @s sgs_musicat run stopwatch query sanguosha:music 20
