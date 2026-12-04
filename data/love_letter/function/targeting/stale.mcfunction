clear @s *[minecraft:custom_data~{love_letter:{head:1b}}]
scoreboard players set @s ll_hintwait 40
# 原中文：["选人操作已过期，请重新 Q 出手牌。"]
title @s actionbar {"translate":"fimel_card.game.17.love_letter.targeting.stale.text_001","fallback":"选人操作已过期，请重新 %1$s 出手牌。","with":[{"keybind":"key.drop"}],color:"yellow"}
function love_letter:input/give
