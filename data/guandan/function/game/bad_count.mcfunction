scoreboard players operation #table gd_ctx = @s ct_id
# 原中文：["[掼蛋] 需要1～4名真人，不足4人自动补测试人机。"]
execute as @a[tag=ct.player] if score @s ct_id = #table gd_ctx run tellraw @s {"translate":"fimel_card.game.18.guandan.game.bad_count.text_001","fallback":"[掼蛋] 需要1～4名真人，不足4人自动补测试人机。",color:"yellow"}
return fail
