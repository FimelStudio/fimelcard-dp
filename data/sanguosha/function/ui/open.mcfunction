# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
function sanguosha:input/context
execute unless score #input_ok sgs_ctx matches 1 run return 0
function sanguosha:targeting/maybe_heads
execute if score #heads_handled sgs_ctx matches 1 run return 1
function sanguosha:ui/nonce
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_wait matches 1 if score @s sgs_seat = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_need run return run function sanguosha:ui/prompt
function sanguosha:ui/hand
function sanguosha:ui/normal_controls
function sanguosha:ui/show with storage sanguosha:ui dialog
