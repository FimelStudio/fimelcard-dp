# 兼容旧版本操作物落入背包的情况；只在第1格空闲时恢复本桌操作物。
execute if items entity @s hotbar.0 * run return 0
$clear @s minecraft:purple_dye[minecraft:custom_data~{uno:{tool:1b,table:$(table)}}]
function uno:input/give_tool with storage uno:input
