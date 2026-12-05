scoreboard players reset @s ct_pick_table
scoreboard players reset @s ct_pick_base
tag @s remove ct.switch_actor
tag @e[tag=ct.switch_controller] remove ct.switch_controller
# 原中文：["[牌桌] ","选择窗口已失效，请入座后重新点击“切换游戏”。"]
tellraw @s [{"translate":"fimel_card.common.cardtable.menu.picker.invalid.text_002","fallback":"[牌桌] ",color:"dark_aqua"},{"translate":"fimel_card.common.cardtable.menu.picker.invalid.text_001","fallback":"选择窗口已失效，请入座后重新点击“切换游戏”。",color:"yellow"}]
scoreboard players reset @s ct_pick_kind
scoreboard players reset @s ct_pick_count
