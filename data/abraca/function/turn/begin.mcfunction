scoreboard players operation #ctx ab_ctx = @s ab_id
execute as @a[tag=ab.player] if score @s ab_id = #ctx ab_ctx run function abraca:input/clear_tools
# 不能假设座位连续；2人或有人离座时必须跳过空座位。
execute as @a[tag=ab.turn] if score @s ab_id = #ctx ab_ctx run tag @s remove ab.turn
scoreboard players set #found ab_ctx 0
function abraca:turn/scan_once
execute if score #found ab_ctx matches 0 run function abraca:turn/scan_once
execute if score #found ab_ctx matches 0 run function abraca:turn/scan_once
execute if score #found ab_ctx matches 0 run function abraca:turn/scan_once
execute if score #found ab_ctx matches 0 run function abraca:turn/scan_once
execute if score #found ab_ctx matches 0 run function abraca:turn/scan_once
execute if score #found ab_ctx matches 0 run function abraca:turn/scan_once
execute if score #found ab_ctx matches 0 run function abraca:turn/scan_once
execute unless score #found ab_ctx matches 1 run function abraca:game/abort
execute unless score #found ab_ctx matches 1 run return 0
execute as @a[tag=ab.turn] if score @s ab_id = #ctx ab_ctx run scoreboard players set @s ab_last 0
execute as @a[tag=ab.turn] if score @s ab_id = #ctx ab_ctx run scoreboard players set @s ab_action 0
execute as @a[tag=ab.turn] if score @s ab_id = #ctx ab_ctx run function abraca:ui/open_cast
execute store result storage abraca:debug id int 1 run scoreboard players get @s ab_id
execute store result storage abraca:debug seat int 1 run scoreboard players get @a[tag=ab.turn,limit=1] ab_seat
function abraca:debug/log_turn with storage abraca:debug
tag @a[tag=ab.announce] remove ab.announce
execute as @a[tag=ab.player] if score @s ab_id = #ctx ab_ctx run tag @s add ab.announce
# 原中文：["[出包魔法师] "," 正在施法。"]
execute as @a[tag=ab.turn] if score @s ab_id = #ctx ab_ctx run tellraw @a[tag=ab.announce] [{"translate":"fimel_card.game.04.abraca.turn.begin.text_002","fallback":"[出包魔法师] ",color:'dark_purple'},{selector:'@s',color:'gold'},{"translate":"fimel_card.game.04.abraca.turn.begin.text_001","fallback":" 正在施法。",color:'gray'}]
tag @a[tag=ab.announce] remove ab.announce

function abraca:hud/update
