# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:0} run data modify entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.allowed append value {code:179}
scoreboard players operation #ui_code sgs_ctx = #ui_base sgs_ctx
scoreboard players add #ui_code sgs_ctx 179
execute store result storage sanguosha:ui cell.command int 1 run scoreboard players get #ui_code sgs_ctx
# 原中文：["决斗(♣A)\n目标先开始，双方轮流打出杀，先无法打出者受到另一方造成的1点伤害。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:0} run data modify storage sanguosha:ui fragment set value {"text":"젰퀀퐀","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_79.text_001","fallback":"决斗(♣A)\n目标先开始，双方轮流打出杀，先无法打出者受到另一方造成的1点伤害。","color":"yellow"}}}
# 原中文：["决斗(♣A)\n目标先开始，双方轮流打出杀，先无法打出者受到另一方造成的1点伤害。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:1} run data modify storage sanguosha:ui fragment set value {"text":"젱퀁퐁","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_79.text_001","fallback":"决斗(♣A)\n目标先开始，双方轮流打出杀，先无法打出者受到另一方造成的1点伤害。","color":"yellow"}}}
# 原中文：["决斗(♣A)\n目标先开始，双方轮流打出杀，先无法打出者受到另一方造成的1点伤害。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:2} run data modify storage sanguosha:ui fragment set value {"text":"젲퀂퐂","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_79.text_001","fallback":"决斗(♣A)\n目标先开始，双方轮流打出杀，先无法打出者受到另一方造成的1点伤害。","color":"yellow"}}}
# 原中文：["决斗(♣A)\n目标先开始，双方轮流打出杀，先无法打出者受到另一方造成的1点伤害。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:3} run data modify storage sanguosha:ui fragment set value {"text":"젳퀃퐃","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_79.text_001","fallback":"决斗(♣A)\n目标先开始，双方轮流打出杀，先无法打出者受到另一方造成的1点伤害。","color":"yellow"}}}
# 原中文：["决斗(♣A)\n目标先开始，双方轮流打出杀，先无法打出者受到另一方造成的1点伤害。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:4} run data modify storage sanguosha:ui fragment set value {"text":"젴퀄퐄","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_79.text_001","fallback":"决斗(♣A)\n目标先开始，双方轮流打出杀，先无法打出者受到另一方造成的1点伤害。","color":"yellow"}}}
# 原中文：["决斗(♣A)\n目标先开始，双方轮流打出杀，先无法打出者受到另一方造成的1点伤害。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:5} run data modify storage sanguosha:ui fragment set value {"text":"젵퀅퐅","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_79.text_001","fallback":"决斗(♣A)\n目标先开始，双方轮流打出杀，先无法打出者受到另一方造成的1点伤害。","color":"yellow"}}}
# 原中文：["决斗(♣A)\n目标先开始，双方轮流打出杀，先无法打出者受到另一方造成的1点伤害。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:6} run data modify storage sanguosha:ui fragment set value {"text":"젶퀆퐆","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_79.text_001","fallback":"决斗(♣A)\n目标先开始，双方轮流打出杀，先无法打出者受到另一方造成的1点伤害。","color":"yellow"}}}
# 原中文：["决斗(♣A)\n目标先开始，双方轮流打出杀，先无法打出者受到另一方造成的1点伤害。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:7} run data modify storage sanguosha:ui fragment set value {"text":"젷퀇퐇","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_79.text_001","fallback":"决斗(♣A)\n目标先开始，双方轮流打出杀，先无法打出者受到另一方造成的1点伤害。","color":"yellow"}}}
function sanguosha:ui/fragment_command with storage sanguosha:ui cell
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_wait matches 0 if score @s sgs_selected matches 79 run data modify storage sanguosha:ui fragment.color set value "yellow"
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_wait matches 1 if score @s sgs_seat = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_need if data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt.selected[{id:79,zone:"hand"}] run data modify storage sanguosha:ui fragment.color set value "yellow"
data modify storage sanguosha:ui grid.extra append from storage sanguosha:ui fragment
