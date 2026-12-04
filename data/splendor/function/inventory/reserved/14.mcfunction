scoreboard players set #inv_count sp_ctx 0
$execute store result score #inv_count sp_ctx run clear @s *[minecraft:custom_data~{splendor:{asset:1b,table:$(table),owner:$(owner),kind:2,reserve_slot:$(reserve_slot),epoch:$(epoch),card:14}}] 0
function splendor:inventory/reserve_check with storage splendor:inventory ctx
execute if score #inv_reserved_ok sp_ctx matches 1 run return 1
$clear @s *[minecraft:custom_data~{splendor:{asset:1b,kind:2,reserve_slot:$(reserve_slot)}}]
function splendor:inventory/reserve_free with storage splendor:inventory ctx
execute unless score #inv_room sp_ctx matches 1 run return 0
# 原中文：["蓝宝石预定卡 · 0分","永久折扣：蓝宝石 +1","花费：钻石1 祖母绿1 红宝石1 缟玛瑙1","按 Q 选中，再按 Q 购买；预定牌最多3张。"]
$data modify storage splendor:inventory ctx.stack set value "minecraft:paper[minecraft:custom_name={\"translate\":\"fimel_card.game.22.splendor.items.text_151\",\"fallback\":\"蓝宝石预定卡 · 0分\",\"color\":\"gold\",\"italic\":false},minecraft:item_model=\"card:splendor/reserved/tier1/sapphire_07\",minecraft:custom_data={splendor:{asset:1b,table:$(table),owner:$(owner),kind:2,reserve_slot:$(reserve_slot),epoch:$(epoch),card:14}},minecraft:lore=[{\"translate\":\"fimel_card.game.22.splendor.items.text_008\",\"fallback\":\"永久折扣：蓝宝石 +1\",\"color\":\"gray\",\"italic\":false},{\"translate\":\"fimel_card.game.22.splendor.items.text_013\",\"fallback\":\"花费：钻石1 祖母绿1 红宝石1 缟玛瑙1\",\"color\":\"gray\",\"italic\":false},{\"translate\":\"fimel_card.game.22.splendor.items.text_149\",\"fallback\":\"按 %1$s 选中，再按 %1$s 购买；预定牌最多3张。\",\"with\":[{\"keybind\":\"key.drop\"}],\"color\":\"gray\",\"italic\":false}]]"
function splendor:inventory/reserve_place with storage splendor:inventory ctx
