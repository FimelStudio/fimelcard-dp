# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:0} run data modify entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.allowed append value {code:259}
scoreboard players operation #ui_code sgs_ctx = #ui_base sgs_ctx
scoreboard players add #ui_code sgs_ctx 259
execute store result storage sanguosha:ui cell.command int 1 run scoreboard players get #ui_code sgs_ctx
# 原中文：["火攻(♦Q)\n目标展示一张手牌；你可弃一张同花色手牌，对其造成1点火焰伤害。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:0} run data modify storage sanguosha:ui fragment set value {"text":"좀킀풀","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_159.text_001","fallback":"火攻(♦Q)\n目标展示一张手牌；你可弃一张同花色手牌，对其造成1点火焰伤害。","color":"yellow"}}}
# 原中文：["火攻(♦Q)\n目标展示一张手牌；你可弃一张同花色手牌，对其造成1点火焰伤害。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:1} run data modify storage sanguosha:ui fragment set value {"text":"좁킁풁","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_159.text_001","fallback":"火攻(♦Q)\n目标展示一张手牌；你可弃一张同花色手牌，对其造成1点火焰伤害。","color":"yellow"}}}
# 原中文：["火攻(♦Q)\n目标展示一张手牌；你可弃一张同花色手牌，对其造成1点火焰伤害。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:2} run data modify storage sanguosha:ui fragment set value {"text":"좂킂풂","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_159.text_001","fallback":"火攻(♦Q)\n目标展示一张手牌；你可弃一张同花色手牌，对其造成1点火焰伤害。","color":"yellow"}}}
# 原中文：["火攻(♦Q)\n目标展示一张手牌；你可弃一张同花色手牌，对其造成1点火焰伤害。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:3} run data modify storage sanguosha:ui fragment set value {"text":"좃킃풃","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_159.text_001","fallback":"火攻(♦Q)\n目标展示一张手牌；你可弃一张同花色手牌，对其造成1点火焰伤害。","color":"yellow"}}}
# 原中文：["火攻(♦Q)\n目标展示一张手牌；你可弃一张同花色手牌，对其造成1点火焰伤害。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:4} run data modify storage sanguosha:ui fragment set value {"text":"좄킄풄","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_159.text_001","fallback":"火攻(♦Q)\n目标展示一张手牌；你可弃一张同花色手牌，对其造成1点火焰伤害。","color":"yellow"}}}
# 原中文：["火攻(♦Q)\n目标展示一张手牌；你可弃一张同花色手牌，对其造成1点火焰伤害。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:5} run data modify storage sanguosha:ui fragment set value {"text":"종킅풅","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_159.text_001","fallback":"火攻(♦Q)\n目标展示一张手牌；你可弃一张同花色手牌，对其造成1点火焰伤害。","color":"yellow"}}}
# 原中文：["火攻(♦Q)\n目标展示一张手牌；你可弃一张同花色手牌，对其造成1点火焰伤害。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:6} run data modify storage sanguosha:ui fragment set value {"text":"좆킆풆","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_159.text_001","fallback":"火攻(♦Q)\n目标展示一张手牌；你可弃一张同花色手牌，对其造成1点火焰伤害。","color":"yellow"}}}
# 原中文：["火攻(♦Q)\n目标展示一张手牌；你可弃一张同花色手牌，对其造成1点火焰伤害。"]
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:7} run data modify storage sanguosha:ui fragment set value {"text":"좇킇풇","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":""},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.glyph_159.text_001","fallback":"火攻(♦Q)\n目标展示一张手牌；你可弃一张同花色手牌，对其造成1点火焰伤害。","color":"yellow"}}}
function sanguosha:ui/fragment_command with storage sanguosha:ui cell
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_wait matches 0 if score @s sgs_selected matches 159 run data modify storage sanguosha:ui fragment.color set value "yellow"
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_wait matches 1 if score @s sgs_seat = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_need if data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt.selected[{id:159,zone:"hand"}] run data modify storage sanguosha:ui fragment.color set value "yellow"
data modify storage sanguosha:ui grid.extra append from storage sanguosha:ui fragment
