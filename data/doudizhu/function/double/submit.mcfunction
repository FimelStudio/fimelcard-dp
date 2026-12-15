execute unless entity @s[tag=dd.actor,tag=dd.player,tag=ct.player] run return 0
execute unless entity @e[tag=dd.current,scores={dd_state=5,dd_mode=0,dd_double=1,dd_humans=3},limit=1] run return 0
execute unless score @e[tag=dd.current,limit=1] dd_dtime matches 1..200 run return 0
execute unless score @s dd_id = @e[tag=dd.current,limit=1] dd_id run return 0
execute unless score @s ct_id = @e[tag=dd.current,limit=1] ct_id run return 0
execute if score @s dd_dchosen matches 1 run return 0
scoreboard players set #double_ten dd_ctx 10
scoreboard players operation #double_epoch dd_ctx = #double_input dd_ctx
scoreboard players operation #double_epoch dd_ctx /= #double_ten dd_ctx
execute unless score #double_epoch dd_ctx = @e[tag=dd.current,limit=1] dd_depoch run return 0
execute unless score #double_epoch dd_ctx = @s dd_depoch run return 0
scoreboard players operation #double_factor dd_ctx = #double_input dd_ctx
scoreboard players operation #double_factor dd_ctx %= #double_ten dd_ctx
execute unless score #double_factor dd_ctx matches 1 unless score #double_factor dd_ctx matches 2 unless score #double_factor dd_ctx matches 4 run return 0
scoreboard players operation @s dd_factor = #double_factor dd_ctx
scoreboard players set @s dd_dchosen 1
# 原中文：["已锁定本局个人加倍系数 ×"]
tellraw @s [{"translate":"fimel_card.game.10.doudizhu.double.submit.text_001","fallback":"已锁定本局个人加倍系数 ×",color:"green"},{score:{name:"@s",objective:"dd_factor"}}]
dialog clear @s
