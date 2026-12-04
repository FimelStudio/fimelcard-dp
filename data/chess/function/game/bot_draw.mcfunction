# 原中文：["[国际象棋] 人机同意和棋。"]
tellraw @a[tag=ch.audience] {"translate":"fimel_card.game.12.chess.game.bot_draw.text_001","fallback":"[国际象棋] 人机同意和棋。", "color": "yellow"}
scoreboard players set @s ch_result 3
scoreboard players set @s ch_reason 8
function chess:game/finish
