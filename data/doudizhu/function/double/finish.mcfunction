execute unless score @s dd_state matches 5 run return 0
scoreboard players operation #ctx dd_ctx = @s dd_id
function doudizhu:player/audience
execute as @e[tag=dd.actors] unless score @s dd_factor matches 1 unless score @s dd_factor matches 2 unless score @s dd_factor matches 4 run scoreboard players set @s dd_factor 1
scoreboard players set @e[tag=dd.actors] dd_dchosen 1
scoreboard players set @s dd_dtime 0
scoreboard players set @s dd_state 3
scoreboard players operation @s dd_turn = @s dd_lord
tag @s add dd.current
# 原中文：[" 本局个人加倍系数 ×"]
execute as @e[tag=dd.actors] run tellraw @a[tag=dd.audience] [{selector:"@s"},{"translate":"fimel_card.game.10.doudizhu.double.finish.text_001","fallback":" 本局个人加倍系数 ×",color:"gray"},{score:{name:"@s",objective:"dd_factor"},color:"gold"}]
execute as @a[tag=dd.audience] run dialog clear @s
scoreboard players reset @a[tag=dd.audience] dd_double_pick
function doudizhu:round/announce
function doudizhu:system/refresh
function doudizhu:action/clear_context
