# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:0} run data modify entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.allowed append value {code:129}
scoreboard players operation #ui_code sgs_ctx = #ui_base sgs_ctx
scoreboard players add #ui_code sgs_ctx 129
execute store result storage sanguosha:ui cell.command int 1 run scoreboard players get #ui_code sgs_ctx
# 原中文：["雌雄双股剑(♠2)\n对异性角色使用杀时，可令其选择弃一张手牌，或让你摸一张。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:0} run data modify storage sanguosha:ui fragment set value {"text":"좰텠할","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_29.text_001","fallback":"雌雄双股剑(♠2)\n对异性角色使用杀时，可令其选择弃一张手牌，或让你摸一张。","color":"yellow"}}}
# 原中文：["雌雄双股剑(♠2)\n对异性角色使用杀时，可令其选择弃一张手牌，或让你摸一张。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:1} run data modify storage sanguosha:ui fragment set value {"text":"좱텡핡","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_29.text_001","fallback":"雌雄双股剑(♠2)\n对异性角色使用杀时，可令其选择弃一张手牌，或让你摸一张。","color":"yellow"}}}
# 原中文：["雌雄双股剑(♠2)\n对异性角色使用杀时，可令其选择弃一张手牌，或让你摸一张。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:2} run data modify storage sanguosha:ui fragment set value {"text":"좲텢핢","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_29.text_001","fallback":"雌雄双股剑(♠2)\n对异性角色使用杀时，可令其选择弃一张手牌，或让你摸一张。","color":"yellow"}}}
# 原中文：["雌雄双股剑(♠2)\n对异性角色使用杀时，可令其选择弃一张手牌，或让你摸一张。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:3} run data modify storage sanguosha:ui fragment set value {"text":"좳텣핣","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_29.text_001","fallback":"雌雄双股剑(♠2)\n对异性角色使用杀时，可令其选择弃一张手牌，或让你摸一张。","color":"yellow"}}}
# 原中文：["雌雄双股剑(♠2)\n对异性角色使用杀时，可令其选择弃一张手牌，或让你摸一张。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:4} run data modify storage sanguosha:ui fragment set value {"text":"좴텤핤","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_29.text_001","fallback":"雌雄双股剑(♠2)\n对异性角色使用杀时，可令其选择弃一张手牌，或让你摸一张。","color":"yellow"}}}
# 原中文：["雌雄双股剑(♠2)\n对异性角色使用杀时，可令其选择弃一张手牌，或让你摸一张。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:5} run data modify storage sanguosha:ui fragment set value {"text":"좵텥핥","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_29.text_001","fallback":"雌雄双股剑(♠2)\n对异性角色使用杀时，可令其选择弃一张手牌，或让你摸一张。","color":"yellow"}}}
# 原中文：["雌雄双股剑(♠2)\n对异性角色使用杀时，可令其选择弃一张手牌，或让你摸一张。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:6} run data modify storage sanguosha:ui fragment set value {"text":"좶텦핦","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_29.text_001","fallback":"雌雄双股剑(♠2)\n对异性角色使用杀时，可令其选择弃一张手牌，或让你摸一张。","color":"yellow"}}}
# 原中文：["雌雄双股剑(♠2)\n对异性角色使用杀时，可令其选择弃一张手牌，或让你摸一张。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:7} run data modify storage sanguosha:ui fragment set value {"text":"좷텧핧","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_29.text_001","fallback":"雌雄双股剑(♠2)\n对异性角色使用杀时，可令其选择弃一张手牌，或让你摸一张。","color":"yellow"}}}
function sanguosha:ui/fragment_command with storage sanguosha:ui cell
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_wait matches 0 if score @s sgs_selected matches 29 run data modify storage sanguosha:ui fragment.color set value "yellow"
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_wait matches 1 if score @s sgs_seat = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_need if data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt.selected[{id:29,zone:"hand"}] run data modify storage sanguosha:ui fragment.color set value "yellow"
data modify storage sanguosha:ui grid.extra append from storage sanguosha:ui fragment
