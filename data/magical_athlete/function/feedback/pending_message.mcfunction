# 原中文：["[胡闹运动会] "," · $(label)"]
$tellraw @a[tag=ma.audience] [{"translate":"fimel_card.game.23.magical_athlete.feedback.pending_message.text_003","fallback":"[胡闹运动会] ","color":"gold"},{"nbt":"data.magical_athlete.p$(owner).name","entity":"@s","interpret":true},{"translate":"fimel_card.game.23.magical_athlete.feedback.pending_message.text_001","fallback":" · %1$s","with":[$(label)],"color":"aqua"}]
# 原中文：["轮到你回应：查看下方操作提示"]
$execute as @a[tag=ma.audience,scores={ma_side=$(owner)}] run function magical_athlete:feedback/subtitle {"text":{"translate":"fimel_card.game.23.magical_athlete.feedback.pending_message.text_002","fallback":"轮到你回应：查看下方操作提示","color":"aqua"}}
# 原中文：["$(label)"]
$execute as @a[tag=ma.audience,scores={ma_side=$(owner)}] run function magical_athlete:hud/notice {"text":{"translate":"fimel_card.game.23.magical_athlete.feedback.pending_message.text_004","fallback":"%1$s","with":[$(label)],"color":"aqua"}}
