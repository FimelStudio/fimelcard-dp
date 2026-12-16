# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
execute unless score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_music matches 1 run return run function sanguosha:audio/stop_music
execute unless score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_state matches 2 run return run function sanguosha:audio/stop_music
execute unless score @s sgs_musicttl matches 1.. run return run function sanguosha:audio/start_music
execute unless score @s sgs_musicat = @s sgs_musicat run return run function sanguosha:audio/start_music
execute store result score #music_now sgs_ctx run stopwatch query sanguosha:music 20
scoreboard players operation #music_elapsed sgs_ctx = #music_now sgs_ctx
scoreboard players operation #music_elapsed sgs_ctx -= @s sgs_musicat
scoreboard players set @s sgs_musicttl 4440
scoreboard players operation @s sgs_musicttl -= #music_elapsed sgs_ctx
execute unless score @s sgs_musicttl matches 1.. run function sanguosha:audio/start_music
