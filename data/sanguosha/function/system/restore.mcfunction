execute if score @s ct_state matches 0 if score @s ct_game matches 24 at @s run return run function sanguosha:visual/lobby
execute unless score @s ct_state matches 1 run return 0
function sanguosha:system/context
function sanguosha:system/bump
function sanguosha:visual/clear
function sanguosha:visual/refresh
execute as @a[tag=sgs.audience] run function sanguosha:player/restore

execute as @a[tag=sgs.audience] run function sanguosha:audio/stop_music
execute as @a[tag=sgs.audience] run function sanguosha:audio/tick
