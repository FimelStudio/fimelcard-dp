# 原中文：["[五子棋] 人机同意和棋。"]
tellraw @a[tag=gm.audience] {"translate":"fimel_card.game.14.gomoku.game.bot_draw.text_001","fallback":"[五子棋] 人机同意和棋。", "color": "yellow"}
scoreboard players set @s gm_result 3
scoreboard players set @s gm_reason 8
function gomoku:game/finish
