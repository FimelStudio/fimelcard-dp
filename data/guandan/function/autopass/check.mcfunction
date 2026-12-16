scoreboard players set @s gd_auto 0
execute unless score @s gd_lastkind matches 1..10 run return 0
scoreboard players operation #actor gd_ctx = @s gd_turn
# 人机自行决定出牌或不出，不使用真人自动过牌计时。
scoreboard players set #probe_bot gd_ctx 0
execute as @e[tag=gd.board,tag=gd.bot] if score @s gd_seat = #actor gd_ctx run scoreboard players set #probe_bot gd_ctx 1
execute if score #probe_bot gd_ctx matches 1 run return 0
function guandan:cards/context
scoreboard players set #probe_hint gd_ctx 0
function guandan:autopass/probe
execute if score #probe_available gd_ctx matches 1 run return 0
scoreboard players set @s gd_auto 100
# 原中文：["[掼蛋] 没有能压过上一手的牌，5秒后自动不出。"]
execute as @a[tag=gd.audience] if score @s gd_seat = #actor gd_ctx if score @e[tag=gd.current,limit=1] gd_fastpass matches 1 run tellraw @s {"translate":"fimel_card.game.18.guandan.autopass.check.text_001","fallback":"[掼蛋] 没有能压过上一手的牌，5秒后自动不出。",color:"yellow"}
# 原中文：["[掼蛋] 没有能压过上一手的牌，按正常操作时限等待，也可选择不出。"]
execute as @a[tag=gd.audience] if score @s gd_seat = #actor gd_ctx unless score @e[tag=gd.current,limit=1] gd_fastpass matches 1 run tellraw @s {"translate":"fimel_card.game.18.guandan.autopass.check.text_002","fallback":"[掼蛋] 没有能压过上一手的牌，按正常操作时限等待，也可选择不出。",color:"yellow"}
