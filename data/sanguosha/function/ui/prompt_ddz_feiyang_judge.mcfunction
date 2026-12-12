# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
scoreboard players set #option sgs_ctx 0
data modify storage sanguosha:ui zone_name set value "judge"
data modify storage sanguosha:ui zone_cards set from entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.judges
function sanguosha:ui/zone_row {name:"你的判定区"}
function sanguosha:ui/button {"label":{"text":"放弃飞扬","color":"white"},"code":13}
