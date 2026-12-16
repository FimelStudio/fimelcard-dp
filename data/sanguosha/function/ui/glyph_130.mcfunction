# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:0} run data modify entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.allowed append value {code:230}
scoreboard players operation #ui_code sgs_ctx = #ui_base sgs_ctx
scoreboard players add #ui_code sgs_ctx 230
execute store result storage sanguosha:ui cell.command int 1 run scoreboard players get #ui_code sgs_ctx
# 原中文：["酒(♣9)\n出牌阶段限一次，令本回合下一张杀的伤害加1；自己濒死时可使用酒回复1点体力。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:0} run data modify storage sanguosha:ui fragment set value {"text":"젘큠푠","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_130.text_001","fallback":"酒(♣9)\n出牌阶段限一次，令本回合下一张杀的伤害加1；自己濒死时可使用酒回复1点体力。","color":"yellow"}}}
# 原中文：["酒(♣9)\n出牌阶段限一次，令本回合下一张杀的伤害加1；自己濒死时可使用酒回复1点体力。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:1} run data modify storage sanguosha:ui fragment set value {"text":"젙큡푡","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_130.text_001","fallback":"酒(♣9)\n出牌阶段限一次，令本回合下一张杀的伤害加1；自己濒死时可使用酒回复1点体力。","color":"yellow"}}}
# 原中文：["酒(♣9)\n出牌阶段限一次，令本回合下一张杀的伤害加1；自己濒死时可使用酒回复1点体力。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:2} run data modify storage sanguosha:ui fragment set value {"text":"젚큢푢","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_130.text_001","fallback":"酒(♣9)\n出牌阶段限一次，令本回合下一张杀的伤害加1；自己濒死时可使用酒回复1点体力。","color":"yellow"}}}
# 原中文：["酒(♣9)\n出牌阶段限一次，令本回合下一张杀的伤害加1；自己濒死时可使用酒回复1点体力。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:3} run data modify storage sanguosha:ui fragment set value {"text":"젛큣푣","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_130.text_001","fallback":"酒(♣9)\n出牌阶段限一次，令本回合下一张杀的伤害加1；自己濒死时可使用酒回复1点体力。","color":"yellow"}}}
# 原中文：["酒(♣9)\n出牌阶段限一次，令本回合下一张杀的伤害加1；自己濒死时可使用酒回复1点体力。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:4} run data modify storage sanguosha:ui fragment set value {"text":"제큤푤","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_130.text_001","fallback":"酒(♣9)\n出牌阶段限一次，令本回合下一张杀的伤害加1；自己濒死时可使用酒回复1点体力。","color":"yellow"}}}
# 原中文：["酒(♣9)\n出牌阶段限一次，令本回合下一张杀的伤害加1；自己濒死时可使用酒回复1点体力。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:5} run data modify storage sanguosha:ui fragment set value {"text":"젝큥푥","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_130.text_001","fallback":"酒(♣9)\n出牌阶段限一次，令本回合下一张杀的伤害加1；自己濒死时可使用酒回复1点体力。","color":"yellow"}}}
# 原中文：["酒(♣9)\n出牌阶段限一次，令本回合下一张杀的伤害加1；自己濒死时可使用酒回复1点体力。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:6} run data modify storage sanguosha:ui fragment set value {"text":"젞큦푦","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_130.text_001","fallback":"酒(♣9)\n出牌阶段限一次，令本回合下一张杀的伤害加1；自己濒死时可使用酒回复1点体力。","color":"yellow"}}}
# 原中文：["酒(♣9)\n出牌阶段限一次，令本回合下一张杀的伤害加1；自己濒死时可使用酒回复1点体力。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:7} run data modify storage sanguosha:ui fragment set value {"text":"젟큧푧","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_130.text_001","fallback":"酒(♣9)\n出牌阶段限一次，令本回合下一张杀的伤害加1；自己濒死时可使用酒回复1点体力。","color":"yellow"}}}
function sanguosha:ui/fragment_command with storage sanguosha:ui cell
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_wait matches 0 if score @s sgs_selected matches 130 run data modify storage sanguosha:ui fragment.color set value "yellow"
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_wait matches 1 if score @s sgs_seat = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_need if data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt.selected[{id:130,zone:"hand"}] run data modify storage sanguosha:ui fragment.color set value "yellow"
data modify storage sanguosha:ui grid.extra append from storage sanguosha:ui fragment
