# 原中文：["[命悬一线] 请参与者腾空快捷栏第1至6格和第9格，再开始。"]
tellraw @a[tag=it.joining] {"translate":"fimel_card.game.19.ito.game.bad_slots.text_001","fallback":"[命悬一线] 请参与者腾空快捷栏第1至6格和第9格，再开始。","color":"red"}
tag @a[tag=it.joining] remove it.joining
return fail
