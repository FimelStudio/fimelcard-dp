execute unless score #log_target ll_ctx matches 1..8 run return run function love_letter:game/chat/no_target
# 原中文：["，猜测目标手牌为 "]
data modify storage love_letter:chat message append value {"translate":"fimel_card.game.17.love_letter.game.chat.role_1.text_001","fallback":"，猜测目标手牌为 ","color":"white"}
execute store result score #public_role ll_ctx run data get storage love_letter:chat event.guess
function love_letter:game/role_name
data modify storage love_letter:chat message append from storage love_letter:runtime role
# 原中文：["，猜中了"]
execute if data storage love_letter:chat event.eliminated[0] run data modify storage love_letter:chat message append value {"translate":"fimel_card.game.17.love_letter.game.chat.role_1.text_002","fallback":"，猜中了","color":"green"}
# 原中文：["，未猜中"]
execute unless data storage love_letter:chat event.eliminated[0] run data modify storage love_letter:chat message append value {"translate":"fimel_card.game.17.love_letter.game.chat.role_1.text_003","fallback":"，未猜中","color":"gray"}
