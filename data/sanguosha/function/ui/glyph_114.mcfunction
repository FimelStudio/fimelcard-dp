# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:0} run data modify entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.allowed append value {code:214}
scoreboard players operation #ui_code sgs_ctx = #ui_base sgs_ctx
scoreboard players add #ui_code sgs_ctx 214
execute store result storage sanguosha:ui cell.command int 1 run scoreboard players get #ui_code sgs_ctx
# 原中文：["桃(♥6)\n出牌阶段回复自己1点体力；有人濒死时可对其使用桃。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:0} run data modify storage sanguosha:ui fragment set value {"text":"점턘픘","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_114.text_001","fallback":"桃(♥6)\n出牌阶段回复自己1点体力；有人濒死时可对其使用桃。","color":"yellow"}}}
# 原中文：["桃(♥6)\n出牌阶段回复自己1点体力；有人濒死时可对其使用桃。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:1} run data modify storage sanguosha:ui fragment set value {"text":"접턙픙","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_114.text_001","fallback":"桃(♥6)\n出牌阶段回复自己1点体力；有人濒死时可对其使用桃。","color":"yellow"}}}
# 原中文：["桃(♥6)\n出牌阶段回复自己1点体力；有人濒死时可对其使用桃。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:2} run data modify storage sanguosha:ui fragment set value {"text":"젒턚픚","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_114.text_001","fallback":"桃(♥6)\n出牌阶段回复自己1点体力；有人濒死时可对其使用桃。","color":"yellow"}}}
# 原中文：["桃(♥6)\n出牌阶段回复自己1点体力；有人濒死时可对其使用桃。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:3} run data modify storage sanguosha:ui fragment set value {"text":"젓턛픛","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_114.text_001","fallback":"桃(♥6)\n出牌阶段回复自己1点体力；有人濒死时可对其使用桃。","color":"yellow"}}}
# 原中文：["桃(♥6)\n出牌阶段回复自己1点体力；有人濒死时可对其使用桃。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:4} run data modify storage sanguosha:ui fragment set value {"text":"젔턜픜","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_114.text_001","fallback":"桃(♥6)\n出牌阶段回复自己1点体力；有人濒死时可对其使用桃。","color":"yellow"}}}
# 原中文：["桃(♥6)\n出牌阶段回复自己1点体力；有人濒死时可对其使用桃。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:5} run data modify storage sanguosha:ui fragment set value {"text":"정턝픝","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_114.text_001","fallback":"桃(♥6)\n出牌阶段回复自己1点体力；有人濒死时可对其使用桃。","color":"yellow"}}}
# 原中文：["桃(♥6)\n出牌阶段回复自己1点体力；有人濒死时可对其使用桃。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:6} run data modify storage sanguosha:ui fragment set value {"text":"젖턞픞","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_114.text_001","fallback":"桃(♥6)\n出牌阶段回复自己1点体力；有人濒死时可对其使用桃。","color":"yellow"}}}
# 原中文：["桃(♥6)\n出牌阶段回复自己1点体力；有人濒死时可对其使用桃。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:7} run data modify storage sanguosha:ui fragment set value {"text":"젗턟픟","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_114.text_001","fallback":"桃(♥6)\n出牌阶段回复自己1点体力；有人濒死时可对其使用桃。","color":"yellow"}}}
function sanguosha:ui/fragment_command with storage sanguosha:ui cell
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_wait matches 0 if score @s sgs_selected matches 114 run data modify storage sanguosha:ui fragment.color set value "yellow"
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_wait matches 1 if score @s sgs_seat = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_need if data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt.selected[{id:114,zone:"hand"}] run data modify storage sanguosha:ui fragment.color set value "yellow"
data modify storage sanguosha:ui grid.extra append from storage sanguosha:ui fragment
