# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
data modify storage sanguosha:ui target_entry set value {seat:0,profile:{},name:{text:""}}
execute store result storage sanguosha:ui target_entry.seat int 1 run scoreboard players get @s sgs_seat
data modify storage sanguosha:ui target_entry.profile set from entity @s data.sgs.profile
data modify storage sanguosha:ui target_entry.name set from entity @s data.sgs.name
execute as @a[tag=sgs.operator,limit=1] run function sanguosha:i18n/call {"fn":"sanguosha:ui/target_component","source":"storage","target":"sanguosha:ui","path":"target_entry","prefix":"target_entry.","label":0,"line_count":0,"count_text":0,"name":1,"estimate_note":0,"description":0,"public_label":0}
