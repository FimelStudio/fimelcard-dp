# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
data modify storage guandan:ui level set value "2"
execute if score @e[tag=gd.current,limit=1] gd_level matches 2 run data modify storage guandan:ui level set value "2"
execute if score @e[tag=gd.current,limit=1] gd_level matches 3 run data modify storage guandan:ui level set value "3"
execute if score @e[tag=gd.current,limit=1] gd_level matches 4 run data modify storage guandan:ui level set value "4"
execute if score @e[tag=gd.current,limit=1] gd_level matches 5 run data modify storage guandan:ui level set value "5"
execute if score @e[tag=gd.current,limit=1] gd_level matches 6 run data modify storage guandan:ui level set value "6"
execute if score @e[tag=gd.current,limit=1] gd_level matches 7 run data modify storage guandan:ui level set value "7"
execute if score @e[tag=gd.current,limit=1] gd_level matches 8 run data modify storage guandan:ui level set value "8"
execute if score @e[tag=gd.current,limit=1] gd_level matches 9 run data modify storage guandan:ui level set value "9"
execute if score @e[tag=gd.current,limit=1] gd_level matches 10 run data modify storage guandan:ui level set value "10"
execute if score @e[tag=gd.current,limit=1] gd_level matches 11 run data modify storage guandan:ui level set value "J"
execute if score @e[tag=gd.current,limit=1] gd_level matches 12 run data modify storage guandan:ui level set value "Q"
execute if score @e[tag=gd.current,limit=1] gd_level matches 13 run data modify storage guandan:ui level set value "K"
execute if score @e[tag=gd.current,limit=1] gd_level matches 14 run data modify storage guandan:ui level set value "A"
function guandan:ui/level_info with storage guandan:ui
# 原中文：["正在发牌。"]
execute if entity @e[tag=gd.current,scores={gd_state=1},limit=1] run data modify storage guandan:ui phase set value {"translate":"fimel_card.game.18.guandan.ui.status.text_001","fallback":"正在发牌。",color:"gray"}
# 原中文：["贡牌：选择除逢人配外最大的牌。"]
execute if entity @e[tag=gd.current,scores={gd_state=2,gd_phase=1},limit=1] run data modify storage guandan:ui phase set value {"translate":"fimel_card.game.18.guandan.ui.status.text_002","fallback":"贡牌：选择除逢人配外最大的牌。",color:"yellow"}
# 原中文：["还牌：选择不大于10的牌；没有时还最小牌。"]
execute if entity @e[tag=gd.current,scores={gd_state=2,gd_phase=2},limit=1] run data modify storage guandan:ui phase set value {"translate":"fimel_card.game.18.guandan.ui.status.text_003","fallback":"还牌：选择不大于10的牌；没有时还最小牌。",color:"yellow"}
# 原中文：["轮到你出牌。"]
execute if entity @e[tag=gd.current,scores={gd_state=3},limit=1] if score @s gd_seat = @e[tag=gd.current,limit=1] gd_turn run data modify storage guandan:ui phase set value {"translate":"fimel_card.game.18.guandan.ui.status.text_004","fallback":"轮到你出牌。",color:"green"}
# 原中文：["你已出完手牌，等待本副结算。"]
execute if entity @e[tag=gd.me,scores={gd_rank=1..},limit=1] run data modify storage guandan:ui phase set value {"translate":"fimel_card.game.18.guandan.ui.status.text_005","fallback":"你已出完手牌，等待本副结算。",color:"gold"}
# 原中文：["本副结算。"]
execute if entity @e[tag=gd.current,scores={gd_state=4},limit=1] run data modify storage guandan:ui phase set value {"translate":"fimel_card.game.18.guandan.ui.status.text_006","fallback":"本副结算。",color:"gold"}
# 原中文：["整场结束。"]
execute if entity @e[tag=gd.current,scores={gd_state=5},limit=1] run data modify storage guandan:ui phase set value {"translate":"fimel_card.game.18.guandan.ui.status.text_007","fallback":"整场结束。",color:"gold"}
