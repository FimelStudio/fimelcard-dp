# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
scoreboard players operation #received sgs_ctx = @s sgs_ui
scoreboard players set @s sgs_ui 0
function sanguosha:input/context
execute unless score #input_ok sgs_ctx matches 1 run return 0
scoreboard players set #factor sgs_ctx 10000
scoreboard players operation #nonce sgs_ctx = #received sgs_ctx
scoreboard players operation #nonce sgs_ctx /= #factor sgs_ctx
scoreboard players operation #code sgs_ctx = #received sgs_ctx
scoreboard players operation #code sgs_ctx %= #factor sgs_ctx
execute unless score #nonce sgs_ctx = @s sgs_nonce run return run function sanguosha:ui/stale
execute unless score @s sgs_uiload = #load sgs_ctx run return run function sanguosha:ui/stale
execute unless score @s sgs_uitbl = @s sgs_table run return run function sanguosha:ui/stale
execute unless score @s sgs_uiepoch = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_epoch run return run function sanguosha:ui/stale
execute store result storage sanguosha:ui input.code int 1 run scoreboard players get #code sgs_ctx
scoreboard players set #offered sgs_ctx 0
function sanguosha:ui/offered with storage sanguosha:ui input
execute unless score #offered sgs_ctx matches 1 run return run function sanguosha:ui/stale
scoreboard players reset @s sgs_nonce
function sanguosha:ui/dispatch with storage sanguosha:ui input
execute unless score @s sgs_nonce matches 1.. run dialog clear @s
