# uninstall-guard: begin (tools/build_uninstall.py)
execute if data storage cardtable:uninstall active run return 0
execute unless score #version ct_ctx matches 1.. run return 0
# uninstall-guard: end
advancement revoke @s only cardtable:click/game_settings
advancement revoke @s only cardtable:click/game_settings_attack
function cardtable:log {text:"玩家点击游戏设置文本"}

# 原中文：["[牌桌] ","请先右键一把空座椅入座。"]
execute unless entity @s[tag=ct.player] run tellraw @s [{"translate":"fimel_card.common.cardtable.click.game_settings.text_001","fallback":"[牌桌] ",color:'dark_aqua'},{"translate":"fimel_card.common.cardtable.click.game_settings.text_002","fallback":"请先%1$s一把空座椅入座。","with":[{"keybind":"key.use"}],color:'red'}]
execute unless entity @s[tag=ct.player] run return fail

scoreboard players operation #ctx_id ct_ctx = @s ct_id
tag @s add ct.settings_actor
tag @e[tag=ct.settings_controller] remove ct.settings_controller
execute as @e[type=minecraft:marker,tag=ct.controller,scores={ct_state=0}] if score @s ct_id = #ctx_id ct_ctx run tag @s add ct.settings_controller
# 原中文：["[牌桌] ","没有找到你所在牌桌的大厅控制器，请尝试重新入座。"]
execute unless entity @e[tag=ct.settings_controller,limit=1] run tellraw @s [{"translate":"fimel_card.common.cardtable.click.game_settings.text_001","fallback":"[牌桌] ",color:'dark_aqua'},{"translate":"fimel_card.common.cardtable.click.game_settings.text_003","fallback":"没有找到你所在牌桌的大厅控制器，请尝试重新入座。",color:'red'}]
execute unless entity @e[tag=ct.settings_controller,limit=1] run tag @s remove ct.settings_actor
execute unless entity @e[tag=ct.settings_controller,limit=1] run return fail

execute as @e[tag=ct.settings_controller,limit=1] at @s run function cardtable:skin/open
tag @e[tag=ct.settings_controller] remove ct.settings_controller
tag @s remove ct.settings_actor
