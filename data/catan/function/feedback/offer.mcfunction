# 原中文：["[卡坦岛] "," 向 "," 提出交易，等待答复。"]
$tellraw @a[tag=ca.audience] [{"translate":"fimel_card.game.21.catan.feedback.offer.text_005","fallback":"[卡坦岛] ","color":"gold"},{"nbt":"data.catan.p$(from).name","entity":"@s","interpret":true},{"translate":"fimel_card.game.21.catan.feedback.offer.text_001","fallback":" 向 ","color":"gray"},{"nbt":"data.catan.p$(to).name","entity":"@s","interpret":true},{"translate":"fimel_card.game.21.catan.feedback.offer.text_002","fallback":" 提出交易，等待答复。","color":"aqua"}]
# 原中文：["收到交易请求：手持交易物品按Q查看"]
$execute as @a[tag=ca.audience,scores={ca_side=$(to)}] run function catan:feedback/subtitle {"text":{"translate":"fimel_card.game.21.catan.feedback.offer.text_003","fallback":"收到交易请求：手持交易物品按%1$s查看","with":[{"keybind":"key.drop"}],"color":"aqua"}}
# 原中文：["有人向你报价，请使用“玩家交易”查看报价并接受或拒绝。"]
$execute as @a[tag=ca.audience,scores={ca_side=$(to)}] run function catan:hud/notice {"text":{"translate":"fimel_card.game.21.catan.feedback.offer.text_004","fallback":"有人向你报价，请使用“玩家交易”查看报价并接受或拒绝。","color":"aqua"}}
