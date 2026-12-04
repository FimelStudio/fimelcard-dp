scoreboard players set #inv_count sp_ctx 0
$execute store result score #inv_count sp_ctx run clear @s *[minecraft:custom_data~{splendor:{asset:1b,table:$(table),owner:$(owner),kind:3,noble:6}}] 0
execute if score #inv_count sp_ctx matches 1 run return 1
$clear @s *[minecraft:custom_data~{splendor:{asset:1b,table:$(table),owner:$(owner),kind:3,noble:6}}]
# 原中文：["贵族 · 3分","到访条件：蓝宝石3张 祖母绿3张 红宝石3张","已获贵族计入声望；物品丢失后会自动恢复。"]
$data modify storage splendor:inventory ctx.stack set value "minecraft:paper[minecraft:custom_name={\"translate\":\"fimel_card.game.22.splendor.items.text_136\",\"fallback\":\"贵族 · 3分\",\"color\":\"light_purple\",\"italic\":false},minecraft:item_model=\"card:splendor/noble/sapphire_emerald_ruby\",minecraft:custom_data={splendor:{asset:1b,table:$(table),owner:$(owner),kind:3,noble:6}},minecraft:lore=[{\"translate\":\"fimel_card.game.22.splendor.items.text_144\",\"fallback\":\"到访条件：蓝宝石3张 祖母绿3张 红宝石3张\",\"color\":\"gray\",\"italic\":false},{\"translate\":\"fimel_card.game.22.splendor.items.text_138\",\"fallback\":\"已获贵族计入声望；物品丢失后会自动恢复。\",\"color\":\"gray\",\"italic\":false}]]"
data modify storage splendor:inventory ctx.count set value 1
function splendor:inventory/place with storage splendor:inventory ctx
