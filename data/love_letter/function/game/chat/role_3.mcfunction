execute unless score #log_target ll_ctx matches 1..8 run return run function love_letter:game/chat/no_target
# 原中文：["，比较双方手牌"]
data modify storage love_letter:chat message append value {"translate":"fimel_card.game.17.love_letter.game.chat.role_3.text_001","fallback":"，比较双方手牌","color":"white"}
# 原中文：["，双方点数相同，无人出局"]
execute unless data storage love_letter:chat event.eliminated[0] run data modify storage love_letter:chat message append value {"translate":"fimel_card.game.17.love_letter.game.chat.role_3.text_002","fallback":"，双方点数相同，无人出局","color":"white"}
