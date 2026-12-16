# 原中文：["物品栏已满，请腾出空格；你的璀璨宝石资产会自动补回。"]
execute unless score @s sp_ifull matches 1.. run title @s actionbar {"translate":"fimel_card.game.22.splendor.inventory.full.text_001","fallback":"物品栏已满，请腾出空格；你的璀璨宝石资产会自动补回。",color:"yellow"}
scoreboard players set @s sp_ifull 100
return 0
