# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
execute unless score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_alive matches 0 run return 0
execute unless entity @s[tag=sgs.player,tag=ct.player] run return 0
execute unless score @s ct_id = @e[type=minecraft:marker,tag=sgs.current,limit=1] ct_id run return 0
execute unless score @s ct_session = @e[type=minecraft:marker,tag=sgs.current,limit=1] ct_session run return 0
execute if items entity @s hotbar.* *[minecraft:custom_data~{sanguosha:{spectator_exit:1b}}] run return 0
execute if items entity @s inventory.* *[minecraft:custom_data~{sanguosha:{spectator_exit:1b}}] run return 0
execute if items entity @s weapon.offhand *[minecraft:custom_data~{sanguosha:{spectator_exit:1b}}] run return 0
clear @s *[minecraft:custom_data~{sanguosha:{mirror:1b}}]
execute store result storage sanguosha:input spectator.table int 1 run scoreboard players get @s ct_id
execute store result storage sanguosha:input spectator.owner int 1 run scoreboard players get @s sgs_seat
execute store result storage sanguosha:input spectator.session int 1 run scoreboard players get @s ct_session
function sanguosha:spectator/item with storage sanguosha:input spectator
