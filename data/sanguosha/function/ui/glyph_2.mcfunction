# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:0} run data modify entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.allowed append value {code:102}
scoreboard players operation #ui_code sgs_ctx = #ui_base sgs_ctx
scoreboard players add #ui_code sgs_ctx 102
execute store result storage sanguosha:ui cell.command int 1 run scoreboard players get #ui_code sgs_ctx
# 原中文：["万箭齐发(♥A)\n其他存活角色按行动顺序各打出一张闪，否则受到你造成的1点伤害。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:0} run data modify storage sanguosha:ui fragment set value {"text":"졘탐퓐","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_2.text_001","fallback":"万箭齐发(♥A)\n其他存活角色按行动顺序各打出一张闪，否则受到你造成的1点伤害。","color":"yellow"}}}
# 原中文：["万箭齐发(♥A)\n其他存活角色按行动顺序各打出一张闪，否则受到你造成的1点伤害。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:1} run data modify storage sanguosha:ui fragment set value {"text":"졙탑퓑","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_2.text_001","fallback":"万箭齐发(♥A)\n其他存活角色按行动顺序各打出一张闪，否则受到你造成的1点伤害。","color":"yellow"}}}
# 原中文：["万箭齐发(♥A)\n其他存活角色按行动顺序各打出一张闪，否则受到你造成的1点伤害。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:2} run data modify storage sanguosha:ui fragment set value {"text":"졚탒퓒","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_2.text_001","fallback":"万箭齐发(♥A)\n其他存活角色按行动顺序各打出一张闪，否则受到你造成的1点伤害。","color":"yellow"}}}
# 原中文：["万箭齐发(♥A)\n其他存活角色按行动顺序各打出一张闪，否则受到你造成的1点伤害。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:3} run data modify storage sanguosha:ui fragment set value {"text":"졛탓퓓","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_2.text_001","fallback":"万箭齐发(♥A)\n其他存活角色按行动顺序各打出一张闪，否则受到你造成的1点伤害。","color":"yellow"}}}
# 原中文：["万箭齐发(♥A)\n其他存活角色按行动顺序各打出一张闪，否则受到你造成的1点伤害。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:4} run data modify storage sanguosha:ui fragment set value {"text":"졜탔퓔","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_2.text_001","fallback":"万箭齐发(♥A)\n其他存活角色按行动顺序各打出一张闪，否则受到你造成的1点伤害。","color":"yellow"}}}
# 原中文：["万箭齐发(♥A)\n其他存活角色按行动顺序各打出一张闪，否则受到你造成的1点伤害。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:5} run data modify storage sanguosha:ui fragment set value {"text":"졝탕퓕","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_2.text_001","fallback":"万箭齐发(♥A)\n其他存活角色按行动顺序各打出一张闪，否则受到你造成的1点伤害。","color":"yellow"}}}
# 原中文：["万箭齐发(♥A)\n其他存活角色按行动顺序各打出一张闪，否则受到你造成的1点伤害。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:6} run data modify storage sanguosha:ui fragment set value {"text":"졞탖퓖","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_2.text_001","fallback":"万箭齐发(♥A)\n其他存活角色按行动顺序各打出一张闪，否则受到你造成的1点伤害。","color":"yellow"}}}
# 原中文：["万箭齐发(♥A)\n其他存活角色按行动顺序各打出一张闪，否则受到你造成的1点伤害。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:7} run data modify storage sanguosha:ui fragment set value {"text":"졟탗퓗","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_2.text_001","fallback":"万箭齐发(♥A)\n其他存活角色按行动顺序各打出一张闪，否则受到你造成的1点伤害。","color":"yellow"}}}
function sanguosha:ui/fragment_command with storage sanguosha:ui cell
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_wait matches 0 if score @s sgs_selected matches 2 run data modify storage sanguosha:ui fragment.color set value "yellow"
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_wait matches 1 if score @s sgs_seat = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_need if data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt.selected[{id:2,zone:"hand"}] run data modify storage sanguosha:ui fragment.color set value "yellow"
data modify storage sanguosha:ui grid.extra append from storage sanguosha:ui fragment
