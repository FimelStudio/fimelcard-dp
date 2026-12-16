# uninstall-guard: begin (tools/build_uninstall.py)
execute if data storage cardtable:uninstall active run return 0
execute unless score #version ct_ctx matches 1.. run return 0
# uninstall-guard: end
advancement revoke @s only cardtable:click/switch_game
advancement revoke @s only cardtable:click/switch_game_attack
# 原中文：["[牌桌] ","请先右键一把空座椅入座。"]
execute unless entity @s[tag=ct.player] run tellraw @s [{"translate":"fimel_card.common.cardtable.click.switch_game.text_001","fallback":"[牌桌] ",color:'dark_aqua'},{"translate":"fimel_card.common.cardtable.click.switch_game.text_002","fallback":"请先%1$s一把空座椅入座。","with":[{"keybind":"key.use"}],color:'red'}]
execute unless entity @s[tag=ct.player] run return fail

scoreboard players operation #ctx_id ct_ctx = @s ct_id
tag @a[tag=ct.switch_actor] remove ct.switch_actor
tag @s add ct.switch_actor
tag @e[tag=ct.switch_controller] remove ct.switch_controller
execute as @e[type=minecraft:marker,tag=ct.controller,scores={ct_state=0}] if score @s ct_id = #ctx_id ct_ctx run tag @s add ct.switch_controller
execute as @e[tag=ct.switch_controller,limit=1] at @s run function cardtable:menu/next_game
tag @e[tag=ct.switch_controller] remove ct.switch_controller
tag @s remove ct.switch_actor
