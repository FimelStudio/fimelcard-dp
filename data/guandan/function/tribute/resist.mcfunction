scoreboard players set @e[tag=gd.board] gd_tribute 0
# 原中文：["[掼蛋] 进贡方持有两个大王，抗贡；由上游领出。"]
tellraw @a[tag=gd.audience] {"translate":"fimel_card.game.18.guandan.tribute.resist.text_001","fallback":"[掼蛋] 进贡方持有两个大王，抗贡；由上游领出。",color:"aqua"}
function guandan:game/first_turn
