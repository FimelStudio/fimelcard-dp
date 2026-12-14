execute unless score @e[tag=dd.current,limit=1] dd_state matches 5 run return 0
# 原中文：["已选择 ×","，等待加倍阶段结束。"]
execute if score @s dd_dchosen matches 1 run return run tellraw @s [{"translate":"fimel_card.game.10.doudizhu.double.open.text_001","fallback":"已选择 ×",color:"gold"},{score:{name:"@s",objective:"dd_factor"}},{"translate":"fimel_card.game.10.doudizhu.double.open.text_002","fallback":"，等待加倍阶段结束。"}]
scoreboard players set @s dd_double_pick 0
scoreboard players enable @s dd_double_pick
function doudizhu:hud/view_context
function doudizhu:hand/build
function doudizhu:dialog/grid
data modify storage doudizhu:double grid set from storage doudizhu:ui grid
scoreboard players operation #double_seconds dd_ctx = @e[tag=dd.current,limit=1] dd_dtime
scoreboard players add #double_seconds dd_ctx 19
scoreboard players set #double_twenty dd_ctx 20
scoreboard players operation #double_seconds dd_ctx /= #double_twenty dd_ctx
execute store result storage doudizhu:double seconds int 1 run scoreboard players get #double_seconds dd_ctx
scoreboard players set #double_ten dd_ctx 10
scoreboard players operation #double_code dd_ctx = @e[tag=dd.current,limit=1] dd_depoch
scoreboard players operation #double_code dd_ctx *= #double_ten dd_ctx
scoreboard players add #double_code dd_ctx 1
execute store result storage doudizhu:double one int 1 run scoreboard players get #double_code dd_ctx
scoreboard players add #double_code dd_ctx 1
execute store result storage doudizhu:double two int 1 run scoreboard players get #double_code dd_ctx
scoreboard players add #double_code dd_ctx 2
execute store result storage doudizhu:double four int 1 run scoreboard players get #double_code dd_ctx
function doudizhu:double/show with storage doudizhu:double
