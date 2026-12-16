# 原中文：["未知玩家"]
data modify storage love_letter:visual info.name set value {"translate":"fimel_card.game.17.love_letter.visual.info_player.text_007","fallback":"未知玩家"}
execute if data entity @s data.ll_name run data modify storage love_letter:visual info.name set from entity @s data.ll_name
data modify storage love_letter:visual info.lines append from storage love_letter:visual info.name
execute store result storage love_letter:visual info.points int 1 run scoreboard players get @s ll_points
function love_letter:visual/info_points with storage love_letter:visual info
# 原中文：[" · 行动中"]
execute if score #vis_state ll_ctx matches 2 if score @s ll_alive matches 1 if score @s ll_seat = #vis_turn ll_ctx run data modify storage love_letter:visual info.lines append value {"translate":"fimel_card.game.17.love_letter.visual.info_player.text_001","fallback":" · 行动中",color:"yellow"}
# 原中文：[" · 出局"]
execute if score @s ll_alive matches 0 run data modify storage love_letter:visual info.lines append value {"translate":"fimel_card.game.17.love_letter.visual.info_player.text_002","fallback":" · 出局",color:"red"}
# 原中文：[" · 受保护"]
execute if score @s ll_alive matches 1 if score @s ll_protect matches 1 run data modify storage love_letter:visual info.lines append value {"translate":"fimel_card.game.17.love_letter.visual.info_player.text_003","fallback":" · 受保护",color:"aqua"}
# 原中文：[" · 本轮胜者"]
execute if score #vis_state ll_ctx matches 3..4 if score @s ll_won matches 1 run data modify storage love_letter:visual info.lines append value {"translate":"fimel_card.game.17.love_letter.visual.info_player.text_004","fallback":" · 本轮胜者",color:"yellow"}
# 原中文：[" · 间谍奖励"]
execute if score #vis_state ll_ctx matches 3..4 if score @s ll_bonus matches 1 run data modify storage love_letter:visual info.lines append value {"translate":"fimel_card.game.17.love_letter.visual.info_player.text_005","fallback":" · 间谍奖励",color:"light_purple"}
# 原中文：[" · 本场胜者"]
execute if score #vis_state ll_ctx matches 4 if score @s ll_matchwin matches 1 run data modify storage love_letter:visual info.lines append value {"translate":"fimel_card.game.17.love_letter.visual.info_player.text_006","fallback":" · 本场胜者",color:"gold"}
execute if score #vis_state ll_ctx matches 3..4 if data entity @s data.ll_reveal run function love_letter:visual/info_reveal
data modify storage love_letter:visual info.lines append value {text:"\n"}
