data modify storage love_letter:chat message append value {"text":"；","color":"white"}
data modify storage love_letter:chat message append from entity @s data.ll_name
# 原中文：[" 出局"]
data modify storage love_letter:chat message append value {"translate":"fimel_card.game.17.love_letter.game.chat.eliminated_player.text_001","fallback":" 出局","color":"red"}
function love_letter:game/chat/feedback
