# 原中文：["[卡坦岛] "," 从 "," 处随机偷取了一张资源。"]
$execute if data storage catan:feedback event{stolen:1} run tellraw @a[tag=ca.audience] [{"translate":"fimel_card.game.21.catan.feedback.stolen.text_006","fallback":"[卡坦岛] ","color":"gold"},{"nbt":"data.catan.p$(actor).name","entity":"@s","interpret":true},{"translate":"fimel_card.game.21.catan.feedback.stolen.text_001","fallback":" 从 ","color":"gray"},{"nbt":"data.catan.p$(target).name","entity":"@s","interpret":true},{"translate":"fimel_card.game.21.catan.feedback.stolen.text_002","fallback":" 处随机偷取了一张资源。","color":"gray"}]
# 原中文：["对方没有资源，未偷到资源。"]
execute if data storage catan:feedback event{stolen:0} run tellraw @a[tag=ca.audience] {"translate":"fimel_card.game.21.catan.feedback.stolen.text_003","fallback":"对方没有资源，未偷到资源。",color:"gray"}
# 原中文：["强盗来袭：你失去了一张资源"]
$execute if data storage catan:feedback event{stolen:1} as @a[tag=ca.audience,scores={ca_side=$(target)}] run function catan:feedback/subtitle {"text":{"translate":"fimel_card.game.21.catan.feedback.stolen.text_004","fallback":"强盗来袭：你失去了一张资源","color":"red"}}
# 原中文：["偷取结算完成，资源已同步"]
$execute as @a[tag=ca.audience,scores={ca_side=$(actor)}] run function catan:feedback/subtitle {"text":{"translate":"fimel_card.game.21.catan.feedback.stolen.text_005","fallback":"偷取结算完成，资源已同步","color":"green"}}
