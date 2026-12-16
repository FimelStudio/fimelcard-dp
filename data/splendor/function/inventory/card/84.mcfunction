execute store result score #inv_needed sp_ctx run data get storage splendor:inventory counts.c84
scoreboard players set #inv_count sp_ctx 0
$execute store result score #inv_count sp_ctx run clear @s *[minecraft:custom_data~{splendor:{asset:1b,table:$(table),owner:$(owner),kind:1,card:84}}] 0
execute if score #inv_count sp_ctx = #inv_needed sp_ctx run return 1
$clear @s *[minecraft:custom_data~{splendor:{asset:1b,table:$(table),owner:$(owner),kind:1,card:84}}]
# 原中文：["红宝石发展卡 · 3分","永久折扣：红宝石 +1","花费：钻石3 蓝宝石5 祖母绿3 缟玛瑙3","已购发展卡永久生效，移动或丢出后会自动恢复。"]
$data modify storage splendor:inventory ctx.stack set value "minecraft:paper[minecraft:custom_name={\"translate\":\"fimel_card.game.22.splendor.items.text_079\",\"fallback\":\"红宝石发展卡 · 3分\",\"color\":\"red\",\"italic\":false},minecraft:item_model=\"card:splendor/tier3/ruby_03\",minecraft:custom_data={splendor:{asset:1b,table:$(table),owner:$(owner),kind:1,card:84}},minecraft:lore=[{\"translate\":\"fimel_card.game.22.splendor.items.text_028\",\"fallback\":\"永久折扣：红宝石 +1\",\"color\":\"gray\",\"italic\":false},{\"translate\":\"fimel_card.game.22.splendor.items.text_117\",\"fallback\":\"花费：钻石3 蓝宝石5 祖母绿3 缟玛瑙3\",\"color\":\"gray\",\"italic\":false},{\"translate\":\"fimel_card.game.22.splendor.items.text_004\",\"fallback\":\"已购发展卡永久生效，移动或丢出后会自动恢复。\",\"color\":\"gray\",\"italic\":false}]]"
execute store result storage splendor:inventory ctx.count int 1 run scoreboard players get #inv_needed sp_ctx
function splendor:inventory/place with storage splendor:inventory ctx
