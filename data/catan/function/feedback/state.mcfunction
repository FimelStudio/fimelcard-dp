# 原中文：["[卡坦岛] "," · 放置初始村庄：手持村庄，瞄准交点后右键两次"]
$execute if score @s ca_state matches 1 run tellraw @a[tag=ca.audience] [{"translate":"fimel_card.game.21.catan.feedback.state.text_017","fallback":"[卡坦岛] ","color":"gold"},{"nbt":"data.catan.p$(turn).name","entity":"@s","interpret":true},{"translate":"fimel_card.game.21.catan.feedback.state.text_001","fallback":" · 放置初始村庄：手持村庄，瞄准交点后%1$s两次","with":[{"keybind":"key.use"}],"color":"yellow"}]
# 原中文：["轮到你了 · 放置初始村庄"]
$execute if score @s ca_state matches 1 as @a[tag=ca.audience,scores={ca_side=$(turn)}] run function catan:feedback/subtitle {"text":{"translate":"fimel_card.game.21.catan.feedback.state.text_002","fallback":"轮到你了 · 放置初始村庄","color":"aqua"}}
# 原中文：["[卡坦岛] "," · 放置初始道路：手持道路，瞄准刚建村庄相邻的边"]
$execute if score @s ca_state matches 2 run tellraw @a[tag=ca.audience] [{"translate":"fimel_card.game.21.catan.feedback.state.text_017","fallback":"[卡坦岛] ","color":"gold"},{"nbt":"data.catan.p$(turn).name","entity":"@s","interpret":true},{"translate":"fimel_card.game.21.catan.feedback.state.text_003","fallback":" · 放置初始道路：手持道路，瞄准刚建村庄相邻的边","color":"yellow"}]
# 原中文：["轮到你了 · 放置初始道路"]
$execute if score @s ca_state matches 2 as @a[tag=ca.audience,scores={ca_side=$(turn)}] run function catan:feedback/subtitle {"text":{"translate":"fimel_card.game.21.catan.feedback.state.text_004","fallback":"轮到你了 · 放置初始道路","color":"aqua"}}
# 原中文：["[卡坦岛] "," · 开始回合：手持骰子按Q投骰，或使用旧发展卡"]
$execute if score @s ca_state matches 3 run tellraw @a[tag=ca.audience] [{"translate":"fimel_card.game.21.catan.feedback.state.text_017","fallback":"[卡坦岛] ","color":"gold"},{"nbt":"data.catan.p$(turn).name","entity":"@s","interpret":true},{"translate":"fimel_card.game.21.catan.feedback.state.text_005","fallback":" · 开始回合：手持骰子按%1$s投骰，或使用旧发展卡","with":[{"keybind":"key.drop"}],"color":"yellow"}]
# 原中文：["轮到你了 · 投骰或使用旧发展卡"]
$execute if score @s ca_state matches 3 as @a[tag=ca.audience,scores={ca_side=$(turn)}] run function catan:feedback/subtitle {"text":{"translate":"fimel_card.game.21.catan.feedback.state.text_006","fallback":"轮到你了 · 投骰或使用旧发展卡","color":"aqua"}}
# 原中文：["[卡坦岛] "," · 自由行动：建造、交易或使用发展卡；第4格Q一次购牌，第7格Q一次结束回合"]
$execute if score @s ca_state matches 4 run tellraw @a[tag=ca.audience] [{"translate":"fimel_card.game.21.catan.feedback.state.text_017","fallback":"[卡坦岛] ","color":"gold"},{"nbt":"data.catan.p$(turn).name","entity":"@s","interpret":true},{"translate":"fimel_card.game.21.catan.feedback.state.text_007","fallback":" · 自由行动：建造、交易或使用发展卡；第4格%1$s一次购牌，第7格%1$s一次结束回合","with":[{"keybind":"key.drop"}],"color":"yellow"}]
# 原中文：["轮到你了 · 建造、交易或结束回合"]
$execute if score @s ca_state matches 4 as @a[tag=ca.audience,scores={ca_side=$(turn)}] run function catan:feedback/subtitle {"text":{"translate":"fimel_card.game.21.catan.feedback.state.text_008","fallback":"轮到你了 · 建造、交易或结束回合","color":"aqua"}}
# 原中文：["[卡坦岛] "," · 掷出7：资源超过7张的玩家必须弃掉一半（向下取整）"]
$execute if score @s ca_state matches 5 run tellraw @a[tag=ca.audience] [{"translate":"fimel_card.game.21.catan.feedback.state.text_017","fallback":"[卡坦岛] ","color":"gold"},{"nbt":"data.catan.p$(turn).name","entity":"@s","interpret":true},{"translate":"fimel_card.game.21.catan.feedback.state.text_009","fallback":" · 掷出7：资源超过7张的玩家必须弃掉一半（向下取整）","color":"yellow"}]
# 原中文：["[卡坦岛] "," · 移动强盗：瞄准另一个地块，右键两次确认"]
$execute if score @s ca_state matches 6 run tellraw @a[tag=ca.audience] [{"translate":"fimel_card.game.21.catan.feedback.state.text_017","fallback":"[卡坦岛] ","color":"gold"},{"nbt":"data.catan.p$(turn).name","entity":"@s","interpret":true},{"translate":"fimel_card.game.21.catan.feedback.state.text_010","fallback":" · 移动强盗：瞄准另一个地块，%1$s两次确认","with":[{"keybind":"key.use"}],"color":"yellow"}]
# 原中文：["轮到你了 · 移动强盗"]
$execute if score @s ca_state matches 6 as @a[tag=ca.audience,scores={ca_side=$(turn)}] run function catan:feedback/subtitle {"text":{"translate":"fimel_card.game.21.catan.feedback.state.text_011","fallback":"轮到你了 · 移动强盗","color":"aqua"}}
# 原中文：["[卡坦岛] "," · 偷取资源：瞄准亮起的相邻对手，按Q或右键一次"]
$execute if score @s ca_state matches 7 run tellraw @a[tag=ca.audience] [{"translate":"fimel_card.game.21.catan.feedback.state.text_017","fallback":"[卡坦岛] ","color":"gold"},{"nbt":"data.catan.p$(turn).name","entity":"@s","interpret":true},{"translate":"fimel_card.game.21.catan.feedback.state.text_012","fallback":" · 偷取资源：瞄准亮起的相邻对手，按%1$s或%2$s一次","with":[{"keybind":"key.drop"},{"keybind":"key.use"}],"color":"yellow"}]
# 原中文：["轮到你了 · 选择偷取对象"]
$execute if score @s ca_state matches 7 as @a[tag=ca.audience,scores={ca_side=$(turn)}] run function catan:feedback/subtitle {"text":{"translate":"fimel_card.game.21.catan.feedback.state.text_013","fallback":"轮到你了 · 选择偷取对象","color":"aqua"}}
# 原中文：["[卡坦岛] "," · 免费修路：手持道路选择位置，最多两条"]
$execute if score @s ca_state matches 8 run tellraw @a[tag=ca.audience] [{"translate":"fimel_card.game.21.catan.feedback.state.text_017","fallback":"[卡坦岛] ","color":"gold"},{"nbt":"data.catan.p$(turn).name","entity":"@s","interpret":true},{"translate":"fimel_card.game.21.catan.feedback.state.text_014","fallback":" · 免费修路：手持道路选择位置，最多两条","color":"yellow"}]
# 原中文：["轮到你了 · 免费修建道路"]
$execute if score @s ca_state matches 8 as @a[tag=ca.audience,scores={ca_side=$(turn)}] run function catan:feedback/subtitle {"text":{"translate":"fimel_card.game.21.catan.feedback.state.text_015","fallback":"轮到你了 · 免费修建道路","color":"aqua"}}
# 原中文：["[卡坦岛] "," · 本局结束"]
$execute if score @s ca_state matches 11 run tellraw @a[tag=ca.audience] [{"translate":"fimel_card.game.21.catan.feedback.state.text_017","fallback":"[卡坦岛] ","color":"gold"},{"nbt":"data.catan.p$(turn).name","entity":"@s","interpret":true},{"translate":"fimel_card.game.21.catan.feedback.state.text_016","fallback":" · 本局结束","color":"yellow"}]
execute if score @s ca_state matches 5 as @a[tag=ca.audience] run function catan:feedback/discard_prompt
execute as @a[tag=ca.audience] run function catan:hud/build
