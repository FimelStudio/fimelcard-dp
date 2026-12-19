# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
scoreboard players set #error ca_ctx 0
function catan:ui/submit
execute unless score #error ca_ctx matches 6 unless score #error ca_ctx matches 8 run return run function cardtable:dialog/close
data modify storage catan:ui trade_error set from storage catan:runtime error
execute if score @s ca_panel matches 3 run function catan:ui/editor
execute if score @s ca_panel matches 5 run function catan:ui/trade_response
data remove storage catan:ui trade_error
