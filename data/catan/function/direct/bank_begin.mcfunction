function catan:direct/main_guard
execute unless score #direct_ready ca_ctx matches 1 run return 0
scoreboard players set @s ca_edit 3
scoreboard players set @s ca_step 0
scoreboard players set @s ca_batch 1
scoreboard players set @s ca_pay -1
scoreboard players set @s ca_receive -1
function catan:direct/resource_controls
# 原中文：["先选择支付资源，再选择换取资源；确认兑换按Q一次。"]
function catan:hud/notice {"text":{"translate":"fimel_card.game.21.catan.direct.bank_begin.text_001","fallback":"先选择支付资源，再选择换取资源；确认兑换按%1$s一次。","with":[{"keybind":"key.drop"}],"color":"yellow"}}
