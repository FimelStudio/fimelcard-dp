# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:0} run data modify entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.allowed append value {code:205}
scoreboard players operation #ui_code sgs_ctx = #ui_base sgs_ctx
scoreboard players add #ui_code sgs_ctx 205
execute store result storage sanguosha:ui cell.command int 1 run scoreboard players get #ui_code sgs_ctx
# 原中文：["闪电(♥Q)\n放入自己的判定区；黑桃2至9判定造成3点雷电伤害，否则传给下一个可接收闪电的存活角色。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:0} run data modify storage sanguosha:ui fragment set value {"text":"좠탨퓨","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_105.text_001","fallback":"闪电(♥Q)\n放入自己的判定区；黑桃2至9判定造成3点雷电伤害，否则传给下一个可接收闪电的存活角色。","color":"yellow"}}}
# 原中文：["闪电(♥Q)\n放入自己的判定区；黑桃2至9判定造成3点雷电伤害，否则传给下一个可接收闪电的存活角色。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:1} run data modify storage sanguosha:ui fragment set value {"text":"좡탩퓩","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_105.text_001","fallback":"闪电(♥Q)\n放入自己的判定区；黑桃2至9判定造成3点雷电伤害，否则传给下一个可接收闪电的存活角色。","color":"yellow"}}}
# 原中文：["闪电(♥Q)\n放入自己的判定区；黑桃2至9判定造成3点雷电伤害，否则传给下一个可接收闪电的存活角色。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:2} run data modify storage sanguosha:ui fragment set value {"text":"좢탪퓪","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_105.text_001","fallback":"闪电(♥Q)\n放入自己的判定区；黑桃2至9判定造成3点雷电伤害，否则传给下一个可接收闪电的存活角色。","color":"yellow"}}}
# 原中文：["闪电(♥Q)\n放入自己的判定区；黑桃2至9判定造成3点雷电伤害，否则传给下一个可接收闪电的存活角色。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:3} run data modify storage sanguosha:ui fragment set value {"text":"좣탫퓫","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_105.text_001","fallback":"闪电(♥Q)\n放入自己的判定区；黑桃2至9判定造成3点雷电伤害，否则传给下一个可接收闪电的存活角色。","color":"yellow"}}}
# 原中文：["闪电(♥Q)\n放入自己的判定区；黑桃2至9判定造成3点雷电伤害，否则传给下一个可接收闪电的存活角色。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:4} run data modify storage sanguosha:ui fragment set value {"text":"좤탬퓬","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_105.text_001","fallback":"闪电(♥Q)\n放入自己的判定区；黑桃2至9判定造成3点雷电伤害，否则传给下一个可接收闪电的存活角色。","color":"yellow"}}}
# 原中文：["闪电(♥Q)\n放入自己的判定区；黑桃2至9判定造成3点雷电伤害，否则传给下一个可接收闪电的存活角色。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:5} run data modify storage sanguosha:ui fragment set value {"text":"좥탭퓭","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_105.text_001","fallback":"闪电(♥Q)\n放入自己的判定区；黑桃2至9判定造成3点雷电伤害，否则传给下一个可接收闪电的存活角色。","color":"yellow"}}}
# 原中文：["闪电(♥Q)\n放入自己的判定区；黑桃2至9判定造成3点雷电伤害，否则传给下一个可接收闪电的存活角色。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:6} run data modify storage sanguosha:ui fragment set value {"text":"좦탮퓮","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_105.text_001","fallback":"闪电(♥Q)\n放入自己的判定区；黑桃2至9判定造成3点雷电伤害，否则传给下一个可接收闪电的存活角色。","color":"yellow"}}}
# 原中文：["闪电(♥Q)\n放入自己的判定区；黑桃2至9判定造成3点雷电伤害，否则传给下一个可接收闪电的存活角色。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:7} run data modify storage sanguosha:ui fragment set value {"text":"좧탯퓯","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_105.text_001","fallback":"闪电(♥Q)\n放入自己的判定区；黑桃2至9判定造成3点雷电伤害，否则传给下一个可接收闪电的存活角色。","color":"yellow"}}}
function sanguosha:ui/fragment_command with storage sanguosha:ui cell
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_wait matches 0 if score @s sgs_selected matches 105 run data modify storage sanguosha:ui fragment.color set value "yellow"
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_wait matches 1 if score @s sgs_seat = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_need if data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt.selected[{id:105,zone:"hand"}] run data modify storage sanguosha:ui fragment.color set value "yellow"
data modify storage sanguosha:ui grid.extra append from storage sanguosha:ui fragment
