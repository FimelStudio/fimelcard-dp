# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:0} run data modify entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.allowed append value {code:221}
scoreboard players operation #ui_code sgs_ctx = #ui_base sgs_ctx
scoreboard players add #ui_code sgs_ctx 221
execute store result storage sanguosha:ui cell.command int 1 run scoreboard players get #ui_code sgs_ctx
# 原中文：["无懈可击(♥K)\n抵消锦囊对一个目标的效果，也可抵消上一张无懈可击；不抵消整张群体锦囊对其他人的效果。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:0} run data modify storage sanguosha:ui fragment set value {"text":"졸탰퓰","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_121.text_001","fallback":"无懈可击(♥K)\n抵消锦囊对一个目标的效果，也可抵消上一张无懈可击；不抵消整张群体锦囊对其他人的效果。","color":"yellow"}}}
# 原中文：["无懈可击(♥K)\n抵消锦囊对一个目标的效果，也可抵消上一张无懈可击；不抵消整张群体锦囊对其他人的效果。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:1} run data modify storage sanguosha:ui fragment set value {"text":"졹탱퓱","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_121.text_001","fallback":"无懈可击(♥K)\n抵消锦囊对一个目标的效果，也可抵消上一张无懈可击；不抵消整张群体锦囊对其他人的效果。","color":"yellow"}}}
# 原中文：["无懈可击(♥K)\n抵消锦囊对一个目标的效果，也可抵消上一张无懈可击；不抵消整张群体锦囊对其他人的效果。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:2} run data modify storage sanguosha:ui fragment set value {"text":"졺탲퓲","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_121.text_001","fallback":"无懈可击(♥K)\n抵消锦囊对一个目标的效果，也可抵消上一张无懈可击；不抵消整张群体锦囊对其他人的效果。","color":"yellow"}}}
# 原中文：["无懈可击(♥K)\n抵消锦囊对一个目标的效果，也可抵消上一张无懈可击；不抵消整张群体锦囊对其他人的效果。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:3} run data modify storage sanguosha:ui fragment set value {"text":"졻탳퓳","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_121.text_001","fallback":"无懈可击(♥K)\n抵消锦囊对一个目标的效果，也可抵消上一张无懈可击；不抵消整张群体锦囊对其他人的效果。","color":"yellow"}}}
# 原中文：["无懈可击(♥K)\n抵消锦囊对一个目标的效果，也可抵消上一张无懈可击；不抵消整张群体锦囊对其他人的效果。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:4} run data modify storage sanguosha:ui fragment set value {"text":"졼탴퓴","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_121.text_001","fallback":"无懈可击(♥K)\n抵消锦囊对一个目标的效果，也可抵消上一张无懈可击；不抵消整张群体锦囊对其他人的效果。","color":"yellow"}}}
# 原中文：["无懈可击(♥K)\n抵消锦囊对一个目标的效果，也可抵消上一张无懈可击；不抵消整张群体锦囊对其他人的效果。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:5} run data modify storage sanguosha:ui fragment set value {"text":"졽탵퓵","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_121.text_001","fallback":"无懈可击(♥K)\n抵消锦囊对一个目标的效果，也可抵消上一张无懈可击；不抵消整张群体锦囊对其他人的效果。","color":"yellow"}}}
# 原中文：["无懈可击(♥K)\n抵消锦囊对一个目标的效果，也可抵消上一张无懈可击；不抵消整张群体锦囊对其他人的效果。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:6} run data modify storage sanguosha:ui fragment set value {"text":"졾탶퓶","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_121.text_001","fallback":"无懈可击(♥K)\n抵消锦囊对一个目标的效果，也可抵消上一张无懈可击；不抵消整张群体锦囊对其他人的效果。","color":"yellow"}}}
# 原中文：["无懈可击(♥K)\n抵消锦囊对一个目标的效果，也可抵消上一张无懈可击；不抵消整张群体锦囊对其他人的效果。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:7} run data modify storage sanguosha:ui fragment set value {"text":"졿탷퓷","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_121.text_001","fallback":"无懈可击(♥K)\n抵消锦囊对一个目标的效果，也可抵消上一张无懈可击；不抵消整张群体锦囊对其他人的效果。","color":"yellow"}}}
function sanguosha:ui/fragment_command with storage sanguosha:ui cell
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_wait matches 0 if score @s sgs_selected matches 121 run data modify storage sanguosha:ui fragment.color set value "yellow"
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_wait matches 1 if score @s sgs_seat = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_need if data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt.selected[{id:121,zone:"hand"}] run data modify storage sanguosha:ui fragment.color set value "yellow"
data modify storage sanguosha:ui grid.extra append from storage sanguosha:ui fragment
