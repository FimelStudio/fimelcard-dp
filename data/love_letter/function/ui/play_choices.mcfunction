# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["选择一张牌，点击出牌。"]
data modify storage love_letter:ui phase set value {"translate":"fimel_card.game.17.love_letter.ui.play_choices.text_001","fallback":"选择一张牌，点击出牌。",color:"green"}
# 原中文：["出牌"]
execute if score @s ll_pick matches 0..1 run function love_letter:ui/button {code:20,label:{"translate":"fimel_card.game.17.love_letter.ui.play_choices.label_001","fallback":"出牌"},color:"green"}
# 原中文：["本回合必须打出女爵。"]
execute if entity @e[tag=ll.me,scores={ll_hand=8,ll_extra=5},limit=1] run data modify storage love_letter:ui phase set value {"translate":"fimel_card.game.17.love_letter.ui.play_choices.text_002","fallback":"本回合必须打出女爵。",color:"yellow"}
# 原中文：["本回合必须打出女爵。"]
execute if entity @e[tag=ll.me,scores={ll_hand=8,ll_extra=7},limit=1] run data modify storage love_letter:ui phase set value {"translate":"fimel_card.game.17.love_letter.ui.play_choices.text_002","fallback":"本回合必须打出女爵。",color:"yellow"}
# 原中文：["本回合必须打出女爵。"]
execute if entity @e[tag=ll.me,scores={ll_extra=8,ll_hand=5},limit=1] run data modify storage love_letter:ui phase set value {"translate":"fimel_card.game.17.love_letter.ui.play_choices.text_002","fallback":"本回合必须打出女爵。",color:"yellow"}
# 原中文：["本回合必须打出女爵。"]
execute if entity @e[tag=ll.me,scores={ll_extra=8,ll_hand=7},limit=1] run data modify storage love_letter:ui phase set value {"translate":"fimel_card.game.17.love_letter.ui.play_choices.text_002","fallback":"本回合必须打出女爵。",color:"yellow"}
