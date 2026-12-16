# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["选择这张牌"]
$execute if predicate {type:"minecraft:int_value_check",value:$(slice),test:0} run data modify storage sanguosha:ui grid.extra append value {"text":"","font":"card:sanguosha/back_dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":"trigger sgs_ui set $(command)"},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.back_fragment.text_001","fallback":"选择这张牌","color":"yellow"}}}
# 原中文：["选择这张牌"]
$execute if predicate {type:"minecraft:int_value_check",value:$(slice),test:1} run data modify storage sanguosha:ui grid.extra append value {"text":"","font":"card:sanguosha/back_dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":"trigger sgs_ui set $(command)"},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.back_fragment.text_001","fallback":"选择这张牌","color":"yellow"}}}
# 原中文：["选择这张牌"]
$execute if predicate {type:"minecraft:int_value_check",value:$(slice),test:2} run data modify storage sanguosha:ui grid.extra append value {"text":"","font":"card:sanguosha/back_dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":"trigger sgs_ui set $(command)"},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.back_fragment.text_001","fallback":"选择这张牌","color":"yellow"}}}
# 原中文：["选择这张牌"]
$execute if predicate {type:"minecraft:int_value_check",value:$(slice),test:3} run data modify storage sanguosha:ui grid.extra append value {"text":"","font":"card:sanguosha/back_dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":"trigger sgs_ui set $(command)"},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.back_fragment.text_001","fallback":"选择这张牌","color":"yellow"}}}
# 原中文：["选择这张牌"]
$execute if predicate {type:"minecraft:int_value_check",value:$(slice),test:4} run data modify storage sanguosha:ui grid.extra append value {"text":"","font":"card:sanguosha/back_dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":"trigger sgs_ui set $(command)"},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.back_fragment.text_001","fallback":"选择这张牌","color":"yellow"}}}
# 原中文：["选择这张牌"]
$execute if predicate {type:"minecraft:int_value_check",value:$(slice),test:5} run data modify storage sanguosha:ui grid.extra append value {"text":"","font":"card:sanguosha/back_dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":"trigger sgs_ui set $(command)"},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.back_fragment.text_001","fallback":"选择这张牌","color":"yellow"}}}
# 原中文：["选择这张牌"]
$execute if predicate {type:"minecraft:int_value_check",value:$(slice),test:6} run data modify storage sanguosha:ui grid.extra append value {"text":"","font":"card:sanguosha/back_dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":"trigger sgs_ui set $(command)"},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.back_fragment.text_001","fallback":"选择这张牌","color":"yellow"}}}
# 原中文：["选择这张牌"]
$execute if predicate {type:"minecraft:int_value_check",value:$(slice),test:7} run data modify storage sanguosha:ui grid.extra append value {"text":"","font":"card:sanguosha/back_dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":"trigger sgs_ui set $(command)"},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.back_fragment.text_001","fallback":"选择这张牌","color":"yellow"}}}
