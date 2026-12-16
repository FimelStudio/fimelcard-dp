scoreboard players set #direct_ready ca_ctx 0
scoreboard players set @s ca_step 1
# 原中文：["银行兑换必须选择不同资源，不能用同种资源兑换自身。"]
function catan:hud/notice {"text":{"translate":"fimel_card.game.21.catan.direct.bank_same.text_001","fallback":"银行兑换必须选择不同资源，不能用同种资源兑换自身。","color":"red"}}
