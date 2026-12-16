function sanguosha:inspect/context
execute unless score #input_ok sgs_ctx matches 1 run return 0
execute unless score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_alive matches 0 run return 0
$execute unless score @s ct_id matches $(table) run return 0
$execute unless score @s ct_session matches $(session) run return 0
$execute unless score @s sgs_seat matches $(owner) run return 0
dialog clear @s
title @s clear
title @s actionbar {text:""}
function sanguosha:player/clear_state
function cardtable:seat/remove_player
execute as @e[type=minecraft:marker,tag=sgs.current,limit=1] at @s run function cardtable:session/check_table
# 原中文：["已退出本局三国杀，可以加入其他牌桌。"]
function sanguosha:feedback/notice {"text":{"translate":"fimel_card.game.24.sanguosha.spectator.exit.text_001","fallback":"已退出本局三国杀，可以加入其他牌桌。","color":"yellow"}}
