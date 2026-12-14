# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:0} run data modify entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.allowed append value {code:153}
scoreboard players operation #ui_code sgs_ctx = #ui_base sgs_ctx
scoreboard players add #ui_code sgs_ctx 153
execute store result storage sanguosha:ui cell.command int 1 run scoreboard players get #ui_code sgs_ctx
# 原中文：["诸葛连弩(♦A)\n装备后，自己的出牌阶段使用杀不受通常的一次限制。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:0} run data modify storage sanguosha:ui fragment set value {"text":"좨큨푨","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_53.text_001","fallback":"诸葛连弩(♦A)\n装备后，自己的出牌阶段使用杀不受通常的一次限制。","color":"yellow"}}}
# 原中文：["诸葛连弩(♦A)\n装备后，自己的出牌阶段使用杀不受通常的一次限制。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:1} run data modify storage sanguosha:ui fragment set value {"text":"좩큩푩","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_53.text_001","fallback":"诸葛连弩(♦A)\n装备后，自己的出牌阶段使用杀不受通常的一次限制。","color":"yellow"}}}
# 原中文：["诸葛连弩(♦A)\n装备后，自己的出牌阶段使用杀不受通常的一次限制。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:2} run data modify storage sanguosha:ui fragment set value {"text":"좪큪푪","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_53.text_001","fallback":"诸葛连弩(♦A)\n装备后，自己的出牌阶段使用杀不受通常的一次限制。","color":"yellow"}}}
# 原中文：["诸葛连弩(♦A)\n装备后，自己的出牌阶段使用杀不受通常的一次限制。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:3} run data modify storage sanguosha:ui fragment set value {"text":"좫큫푫","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_53.text_001","fallback":"诸葛连弩(♦A)\n装备后，自己的出牌阶段使用杀不受通常的一次限制。","color":"yellow"}}}
# 原中文：["诸葛连弩(♦A)\n装备后，自己的出牌阶段使用杀不受通常的一次限制。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:4} run data modify storage sanguosha:ui fragment set value {"text":"좬크푬","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_53.text_001","fallback":"诸葛连弩(♦A)\n装备后，自己的出牌阶段使用杀不受通常的一次限制。","color":"yellow"}}}
# 原中文：["诸葛连弩(♦A)\n装备后，自己的出牌阶段使用杀不受通常的一次限制。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:5} run data modify storage sanguosha:ui fragment set value {"text":"좭큭푭","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_53.text_001","fallback":"诸葛连弩(♦A)\n装备后，自己的出牌阶段使用杀不受通常的一次限制。","color":"yellow"}}}
# 原中文：["诸葛连弩(♦A)\n装备后，自己的出牌阶段使用杀不受通常的一次限制。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:6} run data modify storage sanguosha:ui fragment set value {"text":"좮큮푮","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_53.text_001","fallback":"诸葛连弩(♦A)\n装备后，自己的出牌阶段使用杀不受通常的一次限制。","color":"yellow"}}}
# 原中文：["诸葛连弩(♦A)\n装备后，自己的出牌阶段使用杀不受通常的一次限制。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:7} run data modify storage sanguosha:ui fragment set value {"text":"좯큯푯","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_53.text_001","fallback":"诸葛连弩(♦A)\n装备后，自己的出牌阶段使用杀不受通常的一次限制。","color":"yellow"}}}
function sanguosha:ui/fragment_command with storage sanguosha:ui cell
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_wait matches 0 if score @s sgs_selected matches 53 run data modify storage sanguosha:ui fragment.color set value "yellow"
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_wait matches 1 if score @s sgs_seat = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_need if data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt.selected[{id:53,zone:"hand"}] run data modify storage sanguosha:ui fragment.color set value "yellow"
data modify storage sanguosha:ui grid.extra append from storage sanguosha:ui fragment
