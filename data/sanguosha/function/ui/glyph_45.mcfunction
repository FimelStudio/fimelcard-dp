# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:0} run data modify entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.allowed append value {code:145}
scoreboard players operation #ui_code sgs_ctx = #ui_base sgs_ctx
scoreboard players add #ui_code sgs_ctx 145
execute store result storage sanguosha:ui cell.command int 1 run scoreboard players get #ui_code sgs_ctx
# 原中文：["杀(♠10)\n出牌阶段限一次，对攻击范围内一名其他角色使用；其需打出闪，否则受到1点普通伤害。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:0} run data modify storage sanguosha:ui fragment set value {"text":"저텀핀","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_45.text_001","fallback":"杀(♠10)\n出牌阶段限一次，对攻击范围内一名其他角色使用；其需打出闪，否则受到1点普通伤害。","color":"yellow"}}}
# 原中文：["杀(♠10)\n出牌阶段限一次，对攻击范围内一名其他角色使用；其需打出闪，否则受到1点普通伤害。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:1} run data modify storage sanguosha:ui fragment set value {"text":"적텁핁","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_45.text_001","fallback":"杀(♠10)\n出牌阶段限一次，对攻击范围内一名其他角色使用；其需打出闪，否则受到1点普通伤害。","color":"yellow"}}}
# 原中文：["杀(♠10)\n出牌阶段限一次，对攻击范围内一名其他角色使用；其需打出闪，否则受到1点普通伤害。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:2} run data modify storage sanguosha:ui fragment set value {"text":"젂텂핂","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_45.text_001","fallback":"杀(♠10)\n出牌阶段限一次，对攻击范围内一名其他角色使用；其需打出闪，否则受到1点普通伤害。","color":"yellow"}}}
# 原中文：["杀(♠10)\n出牌阶段限一次，对攻击范围内一名其他角色使用；其需打出闪，否则受到1点普通伤害。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:3} run data modify storage sanguosha:ui fragment set value {"text":"젃텃핃","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_45.text_001","fallback":"杀(♠10)\n出牌阶段限一次，对攻击范围内一名其他角色使用；其需打出闪，否则受到1点普通伤害。","color":"yellow"}}}
# 原中文：["杀(♠10)\n出牌阶段限一次，对攻击范围内一名其他角色使用；其需打出闪，否则受到1点普通伤害。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:4} run data modify storage sanguosha:ui fragment set value {"text":"전텄필","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_45.text_001","fallback":"杀(♠10)\n出牌阶段限一次，对攻击范围内一名其他角色使用；其需打出闪，否则受到1点普通伤害。","color":"yellow"}}}
# 原中文：["杀(♠10)\n出牌阶段限一次，对攻击范围内一名其他角色使用；其需打出闪，否则受到1点普通伤害。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:5} run data modify storage sanguosha:ui fragment set value {"text":"젅텅핅","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_45.text_001","fallback":"杀(♠10)\n出牌阶段限一次，对攻击范围内一名其他角色使用；其需打出闪，否则受到1点普通伤害。","color":"yellow"}}}
# 原中文：["杀(♠10)\n出牌阶段限一次，对攻击范围内一名其他角色使用；其需打出闪，否则受到1点普通伤害。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:6} run data modify storage sanguosha:ui fragment set value {"text":"젆텆핆","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_45.text_001","fallback":"杀(♠10)\n出牌阶段限一次，对攻击范围内一名其他角色使用；其需打出闪，否则受到1点普通伤害。","color":"yellow"}}}
# 原中文：["杀(♠10)\n出牌阶段限一次，对攻击范围内一名其他角色使用；其需打出闪，否则受到1点普通伤害。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:7} run data modify storage sanguosha:ui fragment set value {"text":"젇텇핇","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_45.text_001","fallback":"杀(♠10)\n出牌阶段限一次，对攻击范围内一名其他角色使用；其需打出闪，否则受到1点普通伤害。","color":"yellow"}}}
function sanguosha:ui/fragment_command with storage sanguosha:ui cell
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_wait matches 0 if score @s sgs_selected matches 45 run data modify storage sanguosha:ui fragment.color set value "yellow"
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_wait matches 1 if score @s sgs_seat = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_need if data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt.selected[{id:45,zone:"hand"}] run data modify storage sanguosha:ui fragment.color set value "yellow"
data modify storage sanguosha:ui grid.extra append from storage sanguosha:ui fragment
