# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:0} run data modify entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.allowed append value {code:245}
scoreboard players operation #ui_code sgs_ctx = #ui_base sgs_ctx
scoreboard players add #ui_code sgs_ctx 245
execute store result storage sanguosha:ui cell.command int 1 run scoreboard players get #ui_code sgs_ctx
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:0} run data modify storage sanguosha:ui fragment set value {"text":"좈텈핈","font":"card:sanguosha/dialog","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"text":"铁索连环(♠J)\n选择一至两名角色，分别改变其横置状态；也可不选目标重铸此牌并摸一张。","color":"yellow"}}}
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:1} run data modify storage sanguosha:ui fragment set value {"text":"좉텉핉","font":"card:sanguosha/dialog","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"text":"铁索连环(♠J)\n选择一至两名角色，分别改变其横置状态；也可不选目标重铸此牌并摸一张。","color":"yellow"}}}
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:2} run data modify storage sanguosha:ui fragment set value {"text":"좊텊핊","font":"card:sanguosha/dialog","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"text":"铁索连环(♠J)\n选择一至两名角色，分别改变其横置状态；也可不选目标重铸此牌并摸一张。","color":"yellow"}}}
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:3} run data modify storage sanguosha:ui fragment set value {"text":"좋텋핋","font":"card:sanguosha/dialog","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"text":"铁索连环(♠J)\n选择一至两名角色，分别改变其横置状态；也可不选目标重铸此牌并摸一张。","color":"yellow"}}}
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:4} run data modify storage sanguosha:ui fragment set value {"text":"좌테핌","font":"card:sanguosha/dialog","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"text":"铁索连环(♠J)\n选择一至两名角色，分别改变其横置状态；也可不选目标重铸此牌并摸一张。","color":"yellow"}}}
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:5} run data modify storage sanguosha:ui fragment set value {"text":"좍텍핍","font":"card:sanguosha/dialog","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"text":"铁索连环(♠J)\n选择一至两名角色，分别改变其横置状态；也可不选目标重铸此牌并摸一张。","color":"yellow"}}}
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:6} run data modify storage sanguosha:ui fragment set value {"text":"좎텎핎","font":"card:sanguosha/dialog","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"text":"铁索连环(♠J)\n选择一至两名角色，分别改变其横置状态；也可不选目标重铸此牌并摸一张。","color":"yellow"}}}
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:7} run data modify storage sanguosha:ui fragment set value {"text":"좏텏핏","font":"card:sanguosha/dialog","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"text":"铁索连环(♠J)\n选择一至两名角色，分别改变其横置状态；也可不选目标重铸此牌并摸一张。","color":"yellow"}}}
function sanguosha:ui/fragment_command with storage sanguosha:ui cell
execute if score @s sgs_selected matches 145 run data modify storage sanguosha:ui fragment.color set value "yellow"
data modify storage sanguosha:ui grid.extra append from storage sanguosha:ui fragment
