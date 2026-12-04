function splendor:direct/select
scoreboard players set @s sp_select_stage 3
# 原中文：["预约发展卡：再次潜行右键同一张牌确认；左键取消。"]
function splendor:hud/notice {"text":{"translate":"fimel_card.game.22.splendor.direct.card_reserve_select.text_001","fallback":"预约发展卡：再次%1$s%2$s同一张牌确认；%3$s取消。","with":[{"keybind":"key.sneak"},{"keybind":"key.use"},{"keybind":"key.attack"}],"color":"yellow"}}
