scoreboard players operation #seat un_ctx = @s un_turn
scoreboard players set #amount un_ctx 2
function uno:deck/draw
# 原中文：["[UNO] 下家摸两张并跳过回合，罚牌不能叠加。"]
tellraw @a[tag=un.audience] [{"translate":"fimel_card.game.11.uno.round.penalty_two.text_001","fallback":"[UNO] 下家摸两张并跳过回合，罚牌不能叠加。",color:'yellow'}]
function uno:round/step
