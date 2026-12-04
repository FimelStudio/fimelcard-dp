$execute unless predicate {condition:"minecraft:value_check",value:$(longest),range:{min:1,max:4}} run return 0
# 原中文：["[卡坦岛] "," 获得最长道路（2分）。"]
$tellraw @a[tag=ca.audience] [{"translate":"fimel_card.game.21.catan.feedback.award_longest.text_003","fallback":"[卡坦岛] ","color":"gold"},{"nbt":"data.catan.p$(longest).name","entity":"@s","interpret":true},{"translate":"fimel_card.game.21.catan.feedback.award_longest.text_001","fallback":" 获得最长道路（2分）。","color":"gold"}]
# 原中文：["获得最长道路！"]
$execute as @a[tag=ca.audience,scores={ca_side=$(longest)}] run function catan:feedback/subtitle {"text":{"translate":"fimel_card.game.21.catan.feedback.award_longest.text_002","fallback":"获得最长道路！","color":"gold"}}
