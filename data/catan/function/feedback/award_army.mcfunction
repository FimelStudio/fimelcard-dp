$execute unless predicate {condition:"minecraft:value_check",value:$(army),range:{min:1,max:4}} run return 0
# 原中文：["[卡坦岛] "," 获得最大骑士军（2分）。"]
$tellraw @a[tag=ca.audience] [{"translate":"fimel_card.game.21.catan.feedback.award_army.text_001","fallback":"[卡坦岛] ","color":"gold"},{"nbt":"data.catan.p$(army).name","entity":"@s","interpret":true},{"translate":"fimel_card.game.21.catan.feedback.award_army.text_002","fallback":" 获得最大骑士军（2分）。","color":"gold"}]
# 原中文：["获得最大骑士军！"]
$execute as @a[tag=ca.audience,scores={ca_side=$(army)}] run function catan:feedback/subtitle {"text":{"translate":"fimel_card.game.21.catan.feedback.award_army.text_003","fallback":"获得最大骑士军！","color":"gold"}}
