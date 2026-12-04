execute store result score #inv_needed sp_ctx run data get storage splendor:inventory counts.c15
scoreboard players set #inv_count sp_ctx 0
$execute store result score #inv_count sp_ctx run clear @s *[minecraft:custom_data~{splendor:{asset:1b,table:$(table),owner:$(owner),kind:1,card:15}}] 0
execute if score #inv_count sp_ctx = #inv_needed sp_ctx run return 1
$clear @s *[minecraft:custom_data~{splendor:{asset:1b,table:$(table),owner:$(owner),kind:1,card:15}}]
# 原中文：["蓝宝石发展卡 · 0分","永久折扣：蓝宝石 +1","花费：钻石1 祖母绿1 红宝石2 缟玛瑙1","已购发展卡永久生效，移动或丢出后会自动恢复。"]
$data modify storage splendor:inventory ctx.stack set value "minecraft:paper[minecraft:custom_name={\"translate\":\"fimel_card.game.22.splendor.items.text_007\",\"fallback\":\"蓝宝石发展卡 · 0分\",\"color\":\"blue\",\"italic\":false},minecraft:item_model=\"card:splendor/tier1/sapphire_08\",minecraft:custom_data={splendor:{asset:1b,table:$(table),owner:$(owner),kind:1,card:15}},minecraft:lore=[{\"translate\":\"fimel_card.game.22.splendor.items.text_008\",\"fallback\":\"永久折扣：蓝宝石 +1\",\"color\":\"gray\",\"italic\":false},{\"translate\":\"fimel_card.game.22.splendor.items.text_014\",\"fallback\":\"花费：钻石1 祖母绿1 红宝石2 缟玛瑙1\",\"color\":\"gray\",\"italic\":false},{\"translate\":\"fimel_card.game.22.splendor.items.text_004\",\"fallback\":\"已购发展卡永久生效，移动或丢出后会自动恢复。\",\"color\":\"gray\",\"italic\":false}]]"
execute store result storage splendor:inventory ctx.count int 1 run scoreboard players get #inv_needed sp_ctx
function splendor:inventory/place with storage splendor:inventory ctx
