# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
function magical_athlete:input/context
execute unless entity @s[tag=ma.actor] run return 0
scoreboard players set @s ma_depoch -1
function magical_athlete:direct/sync
execute if score @s ma_side = @e[tag=ma.current,limit=1] ma_pending if data entity @e[tag=ma.current,limit=1] data.magical_athlete.pending{kind:"twin"} run return run function magical_athlete:direct/special
# 原中文：["右键桌面选择；角色与技能选项手持按Q，骰子按Q投骰。"]
function magical_athlete:hud/notice {"text":{"translate":"fimel_card.game.23.magical_athlete.ui.open.text_001","fallback":"%1$s桌面选择；角色与技能选项手持按%2$s，骰子按%2$s投骰。","with":[{"keybind":"key.use"},{"keybind":"key.drop"}],"color":"yellow"}}
