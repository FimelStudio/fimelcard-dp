# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["翻到了自己的骷髅。秘密选择一张牌永久弃置，包含本轮已经扣下的牌。不可撤销，其他人不会得知牌型。"]
data modify storage skull:ui dialog.body append value {type:"minecraft:plain_message",contents:{"translate":"fimel_card.game.09.skull.ui.discard.text_001","fallback":"翻到了自己的骷髅。秘密选择一张牌永久弃置，包含本轮已经扣下的牌。不可撤销，其他人不会得知牌型。",color:"red"}}
# 原中文：["弃掉花牌 1"]
execute if data storage skull:ui owned[{slot:1}] run function skull:ui/button {choice:51,label:{"translate":"fimel_card.game.09.skull.ui.discard.label_001","fallback":"弃掉花牌 1"}}
# 原中文：["弃掉花牌 2"]
execute if data storage skull:ui owned[{slot:2}] run function skull:ui/button {choice:52,label:{"translate":"fimel_card.game.09.skull.ui.discard.label_002","fallback":"弃掉花牌 2"}}
# 原中文：["弃掉花牌 3"]
execute if data storage skull:ui owned[{slot:3}] run function skull:ui/button {choice:53,label:{"translate":"fimel_card.game.09.skull.ui.discard.label_003","fallback":"弃掉花牌 3"}}
# 原中文：["弃掉骷髅（糖骷髅）"]
execute if data storage skull:ui owned[{slot:4}] run function skull:ui/button {choice:54,label:{"translate":"fimel_card.game.09.skull.ui.discard.label_004","fallback":"弃掉骷髅（糖骷髅）"}}
