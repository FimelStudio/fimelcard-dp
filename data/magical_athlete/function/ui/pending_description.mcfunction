# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["请选择技能选项。\n\n"]
data modify storage magical_athlete:ui detail.extra append value {"translate":"fimel_card.game.23.magical_athlete.ui.pending_description.text_001","fallback":"请选择技能选项。\n\n",color:"yellow"}
# 原中文：["开始主要移动\n\n"]
execute if data storage magical_athlete:ui pending{kind:"ready"} run data modify storage magical_athlete:ui detail.extra append value {"translate":"fimel_card.game.23.magical_athlete.ui.pending_description.text_002","fallback":"开始主要移动\n\n","color":"aqua"}
# 原中文：["是否重掷？接受后按当前骰值前进；重掷必须使用新的结果。\n\n"]
execute if data storage magical_athlete:ui pending{kind:"reroll"} run data modify storage magical_athlete:ui detail.extra append value {"translate":"fimel_card.game.23.magical_athlete.ui.pending_description.text_003","fallback":"是否重掷？接受后按当前骰值前进；重掷必须使用新的结果。\n\n","color":"aqua"}
# 原中文：["炼金术士：将本次1或2改为4？\n\n"]
execute if data storage magical_athlete:ui pending{kind:"alchemist"} run data modify storage magical_athlete:ui detail.extra append value {"translate":"fimel_card.game.23.magical_athlete.ui.pending_description.text_004","fallback":"炼金术士：将本次1或2改为4？\n\n","color":"aqua"}
# 原中文：["火箭科学家：移动翻倍，随后绊倒？\n\n"]
execute if data storage magical_athlete:ui pending{kind:"rocket"} run data modify storage magical_athlete:ui detail.extra append value {"translate":"fimel_card.game.23.magical_athlete.ui.pending_description.text_005","fallback":"火箭科学家：移动翻倍，随后绊倒？\n\n","color":"aqua"}
# 原中文：["啦啦队长：给末位选手加油？\n\n"]
execute if data storage magical_athlete:ui pending{kind:"cheerleader"} run data modify storage magical_athlete:ui detail.extra append value {"translate":"fimel_card.game.23.magical_athlete.ui.pending_description.text_006","fallback":"啦啦队长：给末位选手加油？\n\n","color":"aqua"}
# 原中文：["催眠师：选择传送到自己位置的选手。\n\n"]
execute if data storage magical_athlete:ui pending{kind:"hypnotist"} run data modify storage magical_athlete:ui detail.extra append value {"translate":"fimel_card.game.23.magical_athlete.ui.pending_description.text_007","fallback":"催眠师：选择传送到自己位置的选手。\n\n","color":"aqua"}
# 原中文：["翻转者：选择交换位置的选手。\n\n"]
execute if data storage magical_athlete:ui pending{kind:"flip"} run data modify storage magical_athlete:ui detail.extra append value {"translate":"fimel_card.game.23.magical_athlete.ui.pending_description.text_008","fallback":"翻转者：选择交换位置的选手。\n\n","color":"aqua"}
# 原中文：["决斗者：选择同格对手决斗。\n\n"]
execute if data storage magical_athlete:ui pending{kind:"duel"} run data modify storage magical_athlete:ui detail.extra append value {"translate":"fimel_card.game.23.magical_athlete.ui.pending_description.text_009","fallback":"决斗者：选择同格对手决斗。\n\n","color":"aqua"}
# 原中文：["谋划者：预测本场冠军。\n\n"]
execute if data storage magical_athlete:ui pending{kind:"mastermind"} run data modify storage magical_athlete:ui detail.extra append value {"translate":"fimel_card.game.23.magical_athlete.ui.pending_description.text_010","fallback":"谋划者：预测本场冠军。\n\n","color":"aqua"}
# 原中文：["模仿者：选择本场要复制的能力。\n\n"]
execute if data storage magical_athlete:ui pending{kind:"copycat"} run data modify storage magical_athlete:ui detail.extra append value {"translate":"fimel_card.game.23.magical_athlete.ui.pending_description.text_011","fallback":"模仿者：选择本场要复制的能力。\n\n","color":"aqua"}
# 原中文：["天才：选择要预测的骰值（0表示放弃）。\n\n"]
execute if data storage magical_athlete:ui pending{kind:"genius"} run data modify storage magical_athlete:ui detail.extra append value {"translate":"fimel_card.game.23.magical_athlete.ui.pending_description.text_012","fallback":"天才：选择要预测的骰值（0表示放弃）。\n\n","color":"aqua"}
# 原中文：["大长腿：选择正常掷骰，或直接前进5格。\n\n"]
execute if data storage magical_athlete:ui pending{kind:"legs"} run data modify storage magical_athlete:ui detail.extra append value {"translate":"fimel_card.game.23.magical_athlete.ui.pending_description.text_013","fallback":"大长腿：选择正常掷骰，或直接前进5格。\n\n","color":"aqua"}
# 原中文：["蛋：选择孵化后的角色。\n\n"]
execute if data storage magical_athlete:ui pending{kind:"egg"} run data modify storage magical_athlete:ui detail.extra append value {"translate":"fimel_card.game.23.magical_athlete.ui.pending_description.text_014","fallback":"蛋：选择孵化后的角色。\n\n","color":"aqua"}
# 原中文：["双胞胎：选择附带的角色能力。\n\n"]
execute if data storage magical_athlete:ui pending{kind:"twin"} run data modify storage magical_athlete:ui detail.extra append value {"translate":"fimel_card.game.23.magical_athlete.ui.pending_description.text_015","fallback":"双胞胎：选择附带的角色能力。\n\n","color":"aqua"}
# 原中文：["吸盘鱼：跟随目标一起移动？\n\n"]
execute if data storage magical_athlete:ui pending{kind:"suckerfish"} run data modify storage magical_athlete:ui detail.extra append value {"translate":"fimel_card.game.23.magical_athlete.ui.pending_description.text_016","fallback":"吸盘鱼：跟随目标一起移动？\n\n","color":"aqua"}
# 原中文：["电灯泡：选择要插入的格子，或放弃。\n\n"]
execute if data storage magical_athlete:ui pending{kind:"thirdwheel"} run data modify storage magical_athlete:ui detail.extra append value {"translate":"fimel_card.game.23.magical_athlete.ui.pending_description.text_017","fallback":"电灯泡：选择要插入的格子，或放弃。\n\n","color":"aqua"}
