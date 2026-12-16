scoreboard players set @s ab_state 2
scoreboard players set @s ab_phase 0
scoreboard players set @s ab_timer 0
function abraca:hud/spawn
function abraca:hud/update
function abraca:title/update_all
# 原中文：["[出包魔法师] ","起始咒语石发放完成，游戏开始！"]
execute if score @s ab_round matches 1 run tellraw @a[tag=ab.player] [{"translate":"fimel_card.game.04.abraca.deal.complete.text_003","fallback":"[出包魔法师] ",color:'dark_purple'},{"translate":"fimel_card.game.04.abraca.deal.complete.text_001","fallback":"起始咒语石发放完成，游戏开始！",color:'gold'}]
# 原中文：["[出包魔法师] ","新一局咒语石发放完成！"]
execute if score @s ab_round matches 2.. run tellraw @a[tag=ab.player] [{"translate":"fimel_card.game.04.abraca.deal.complete.text_003","fallback":"[出包魔法师] ",color:'dark_purple'},{"translate":"fimel_card.game.04.abraca.deal.complete.text_002","fallback":"新一局咒语石发放完成！",color:'gold'}]
function abraca:turn/begin
