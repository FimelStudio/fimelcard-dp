execute store result score #inv_needed sp_ctx run data get storage splendor:inventory counts.c39
scoreboard players set #inv_count sp_ctx 0
$execute store result score #inv_count sp_ctx run clear @s *[minecraft:custom_data~{splendor:{asset:1b,table:$(table),owner:$(owner),kind:1,card:39}}] 0
execute if score #inv_count sp_ctx = #inv_needed sp_ctx run return 1
$clear @s *[minecraft:custom_data~{splendor:{asset:1b,table:$(table),owner:$(owner),kind:1,card:39}}]
# 原中文：["缟玛瑙发展卡 · 0分","永久折扣：缟玛瑙 +1","花费：钻石1 蓝宝石2 祖母绿1 红宝石1","已购发展卡永久生效，移动或丢出后会自动恢复。"]
$data modify storage splendor:inventory ctx.stack set value "minecraft:paper[minecraft:custom_name={\"translate\":\"fimel_card.game.22.splendor.items.text_039\",\"fallback\":\"缟玛瑙发展卡 · 0分\",\"color\":\"dark_gray\",\"italic\":false},minecraft:item_model=\"card:splendor/tier1/onyx_08\",minecraft:custom_data={splendor:{asset:1b,table:$(table),owner:$(owner),kind:1,card:39}},minecraft:lore=[{\"translate\":\"fimel_card.game.22.splendor.items.text_040\",\"fallback\":\"永久折扣：缟玛瑙 +1\",\"color\":\"gray\",\"italic\":false},{\"translate\":\"fimel_card.game.22.splendor.items.text_049\",\"fallback\":\"花费：钻石1 蓝宝石2 祖母绿1 红宝石1\",\"color\":\"gray\",\"italic\":false},{\"translate\":\"fimel_card.game.22.splendor.items.text_004\",\"fallback\":\"已购发展卡永久生效，移动或丢出后会自动恢复。\",\"color\":\"gray\",\"italic\":false}]]"
execute store result storage splendor:inventory ctx.count int 1 run scoreboard players get #inv_needed sp_ctx
function splendor:inventory/place with storage splendor:inventory ctx
