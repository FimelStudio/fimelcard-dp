scoreboard players set @s ca_confirm -999
scoreboard players set @s ca_edit 0
scoreboard players set @s ca_step 0
scoreboard players set @s ca_dphase 0
function catan:direct/discard_reset
execute if entity @e[tag=ca.current,scores={ca_state=5},limit=1] run function catan:direct/discard_begin
execute as @e[tag=ca.current,limit=1] run function catan:visual/clear_selection
function catan:direct/controls
# 原中文：["已取消当前选择。"]
function catan:hud/notice {"text":{"translate":"fimel_card.game.21.catan.direct.cancel.text_001","fallback":"已取消当前选择。","color":"yellow"}}
