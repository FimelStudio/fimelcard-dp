# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
scoreboard players reset @s sp_action
scoreboard players reset @s sp_nonce
# 原中文：["直接右键桌面的宝石、发展卡和牌堆；左键取消选择。"]
function splendor:hud/notice {"text":{"translate":"fimel_card.game.22.splendor.ui.dispatch.text_001","fallback":"直接%1$s桌面的宝石、发展卡和牌堆；%2$s取消选择。","with":[{"keybind":"key.use"},{"keybind":"key.attack"}],"color":"yellow"}}
