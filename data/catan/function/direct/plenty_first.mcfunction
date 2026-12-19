scoreboard players operation @s ca_a = #resource ca_ctx
scoreboard players set @s ca_b -1
scoreboard players set @s ca_step 1
# 原中文：["已选择第一张，再选择第二张资源，可以相同。"]
function catan:hud/notice {"text":{"translate":"fimel_card.game.21.catan.direct.plenty_first.text_001","fallback":"已选择第一张，再选择第二张资源，可以相同。","color":"yellow"}}
