# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
execute unless score @s ll_pick matches 0..1 run return run function love_letter:input/invalid
scoreboard players operation #slot ll_ctx = @s ll_pick
dialog clear @s
execute as @e[tag=ll.current,limit=1] at @s run function love_letter:engine/play
execute if score #ok ll_ctx matches 1 run return 1
# selection: begin
execute if score #error ll_ctx matches 5 run return run function love_letter:input/give
scoreboard players set @s ll_hintwait 40
# selection: end
# 原中文：["持有女爵和王子或国王时，必须打出女爵。"]
execute if score #error ll_ctx matches 2 run return run title @s actionbar {"translate":"fimel_card.game.17.love_letter.input.play.text_001","fallback":"持有女爵和王子或国王时，必须打出女爵。",color:"yellow"}
# 原中文：["请朝向一名可选玩家，再按 Q 出牌。"]
execute if score #error ll_ctx matches 3 run return run title @s actionbar {"translate":"fimel_card.game.17.love_letter.input.play.text_002","fallback":"请朝向一名可选玩家，再按 %1$s 出牌。","with":[{"keybind":"key.drop"}],color:"yellow"}
# 原中文：["目标已出局或受侍女保护，请重新选择。"]
execute if score #error ll_ctx matches 4 run return run title @s actionbar {"translate":"fimel_card.game.17.love_letter.input.play.text_003","fallback":"目标已出局或受侍女保护，请重新选择。",color:"yellow"}
# 原中文：["当前不能出这张牌，请确认轮到你且已选中手牌。"]
title @s actionbar {"translate":"fimel_card.game.17.love_letter.input.play.text_004","fallback":"当前不能出这张牌，请确认轮到你且已选中手牌。",color:"yellow"}
