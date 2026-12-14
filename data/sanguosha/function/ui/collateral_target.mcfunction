# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
data modify storage sanguosha:runtime frame set from entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt
function sanguosha:queue/context with storage sanguosha:runtime frame
tag @e[type=minecraft:marker,tag=sgs.actor,limit=1] remove sgs.actor
tag @e[type=minecraft:marker,tag=sgs.target,limit=1] add sgs.actor
tag @e[type=minecraft:marker,tag=sgs.target,limit=1] remove sgs.target
$execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_alive matches 1 if score @s sgs_seat matches $(seat) run tag @s add sgs.target
scoreboard players set #legal sgs_ctx 1
function sanguosha:rules/other
function sanguosha:rules/distance
function sanguosha:rules/range
execute if score #distance sgs_ctx > #range sgs_ctx run scoreboard players set #legal sgs_ctx 0
execute if score @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_hero matches 11 unless data entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.hand[0] run scoreboard players set #legal sgs_ctx 0
# 原中文：["第二目标必须是持刀者攻击范围内可被杀的另一名角色。"]
execute unless score #legal sgs_ctx matches 1 run return run function sanguosha:feedback/notice {"text":{"translate":"fimel_card.game.24.sanguosha.ui.collateral_target.text_001","fallback":"第二目标必须是持刀者攻击范围内可被杀的另一名角色。","color":"red"}}
$data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt.offered_card set value $(seat)
function sanguosha:prompt/accept
