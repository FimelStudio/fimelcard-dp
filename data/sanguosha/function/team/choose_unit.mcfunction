scoreboard players operation #unit_team sgs_ctx = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_unit_team
scoreboard players set #unit_valid sgs_ctx 0
$execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_seat matches $(seat) if score @s sgs_team = #unit_team sgs_ctx if score @s sgs_alive matches 1 if score @s sgs_acted matches 0 run scoreboard players set #unit_valid sgs_ctx 1
# 原中文：["请选择本方尚未行动且仍存活的角色。"]
execute unless score #unit_valid sgs_ctx matches 1 run return run function sanguosha:feedback/notice {"text":{"translate":"fimel_card.game.24.sanguosha.team.choose_unit.text_001","fallback":"请选择本方尚未行动且仍存活的角色。","color":"red"}}
data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.unit_remaining set value []
$data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.unit_remaining append value $(seat)
$scoreboard players set #unit_first sgs_ctx $(seat)
scoreboard players set #unit_leader sgs_ctx 0
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_seat = #unit_first sgs_ctx if score @s sgs_leader matches 1 run scoreboard players set #unit_leader sgs_ctx 1
execute if score #unit_leader sgs_ctx matches 0 as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_team = #unit_team sgs_ctx unless score @s sgs_seat = #unit_first sgs_ctx if score @s sgs_leader matches 0 if score @s sgs_alive matches 1 if score @s sgs_acted matches 0 run function sanguosha:team/append_vanguard
function sanguosha:prompt/close
function sanguosha:team/continue_unit
