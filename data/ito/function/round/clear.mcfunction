scoreboard players set @s it_state 3
scoreboard players set @s it_timer 60
# 原中文：["[命悬一线] 本关通过！3秒后进入下一关。"]
tellraw @a[tag=it.audience] {"translate":"fimel_card.game.19.ito.round.clear.text_001","fallback":"[命悬一线] 本关通过！3秒后进入下一关。","color":"green"}
