execute unless score @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_alive matches 1 run return 0
scoreboard players set @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_alive 0
scoreboard players set @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_dying 0
function sanguosha:feedback/death with storage sanguosha:runtime frame
function sanguosha:ext/on_death
execute as @e[type=minecraft:marker,tag=sgs.target,limit=1] run function sanguosha:death/discard_all
scoreboard players operation #dead_seat sgs_ctx = @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_seat
execute as @a[tag=sgs.audience] if score @s sgs_seat = #dead_seat sgs_ctx run function sanguosha:death/player
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_mode matches 2 if score @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_team matches 2 run function sanguosha:ddz/gongku_schedule
function sanguosha:game/check_win
execute unless score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_state matches 2 run return 0
function sanguosha:death/reward with storage sanguosha:runtime frame
execute if score @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_seat = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_turn run function sanguosha:turn/dead_advance with storage sanguosha:runtime frame
function sanguosha:system/bump
