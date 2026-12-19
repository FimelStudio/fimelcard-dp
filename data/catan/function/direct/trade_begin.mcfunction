execute if data entity @e[tag=ca.current,limit=1] data.catan.trade run return run function catan:ui/trade_response
execute if entity @e[tag=ca.current,scores={ca_anim=1..},limit=1] run return run function catan:direct/busy
execute if entity @e[tag=ca.current,scores={ca_vtimer=1..},limit=1] run return run function catan:direct/busy
execute unless entity @e[tag=ca.current,scores={ca_state=4},limit=1] run return run function catan:direct/phase_note
function catan:direct/look
execute if score #look_side ca_ctx matches 1..4 run return run function catan:direct/look_trade
scoreboard players set @s ca_edit 0
function catan:ui/partners
