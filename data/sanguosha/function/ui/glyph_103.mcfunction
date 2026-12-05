# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:0} run data modify entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.allowed append value {code:203}
scoreboard players operation #ui_code sgs_ctx = #ui_base sgs_ctx
scoreboard players add #ui_code sgs_ctx 203
execute store result storage sanguosha:ui cell.command int 1 run scoreboard players get #ui_code sgs_ctx
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:0} run data modify storage sanguosha:ui fragment set value {"text":"조퀠퐠","font":"card:sanguosha/dialog","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"text":"借刀杀人(♣K)\n先选有武器的另一角色，再选其攻击范围内的角色；前者需向后者使用杀，否则将武器交给你。","color":"yellow"}}}
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:1} run data modify storage sanguosha:ui fragment set value {"text":"족퀡퐡","font":"card:sanguosha/dialog","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"text":"借刀杀人(♣K)\n先选有武器的另一角色，再选其攻击范围内的角色；前者需向后者使用杀，否则将武器交给你。","color":"yellow"}}}
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:2} run data modify storage sanguosha:ui fragment set value {"text":"졲퀢퐢","font":"card:sanguosha/dialog","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"text":"借刀杀人(♣K)\n先选有武器的另一角色，再选其攻击范围内的角色；前者需向后者使用杀，否则将武器交给你。","color":"yellow"}}}
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:3} run data modify storage sanguosha:ui fragment set value {"text":"졳퀣퐣","font":"card:sanguosha/dialog","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"text":"借刀杀人(♣K)\n先选有武器的另一角色，再选其攻击范围内的角色；前者需向后者使用杀，否则将武器交给你。","color":"yellow"}}}
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:4} run data modify storage sanguosha:ui fragment set value {"text":"존퀤퐤","font":"card:sanguosha/dialog","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"text":"借刀杀人(♣K)\n先选有武器的另一角色，再选其攻击范围内的角色；前者需向后者使用杀，否则将武器交给你。","color":"yellow"}}}
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:5} run data modify storage sanguosha:ui fragment set value {"text":"졵퀥퐥","font":"card:sanguosha/dialog","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"text":"借刀杀人(♣K)\n先选有武器的另一角色，再选其攻击范围内的角色；前者需向后者使用杀，否则将武器交给你。","color":"yellow"}}}
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:6} run data modify storage sanguosha:ui fragment set value {"text":"졶퀦퐦","font":"card:sanguosha/dialog","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"text":"借刀杀人(♣K)\n先选有武器的另一角色，再选其攻击范围内的角色；前者需向后者使用杀，否则将武器交给你。","color":"yellow"}}}
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:7} run data modify storage sanguosha:ui fragment set value {"text":"졷퀧퐧","font":"card:sanguosha/dialog","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"text":"借刀杀人(♣K)\n先选有武器的另一角色，再选其攻击范围内的角色；前者需向后者使用杀，否则将武器交给你。","color":"yellow"}}}
function sanguosha:ui/fragment_command with storage sanguosha:ui cell
execute if score @s sgs_selected matches 103 run data modify storage sanguosha:ui fragment.color set value "yellow"
data modify storage sanguosha:ui grid.extra append from storage sanguosha:ui fragment
