title @s times 5 45 10
# 原中文：["你被 "," 使用的 "," 淘汰"]
$title @s subtitle {"translate":"fimel_card.game.17.love_letter.game.chat.subtitle_victim.text_001","fallback":"你被 ",color:"red",extra:[$(killer),{"translate":"fimel_card.game.17.love_letter.game.chat.subtitle_victim.text_002","fallback":" 使用的 "},$(role),{"translate":"fimel_card.game.17.love_letter.game.chat.subtitle_victim.text_003","fallback":" 淘汰"}]}
# 原中文：["你在与 "," 的男爵比牌中被淘汰"]
$execute if score #log_card ll_ctx matches 3 run title @s subtitle {"translate":"fimel_card.game.17.love_letter.game.chat.subtitle_victim.text_004","fallback":"你在与 ",color:"red",extra:[$(killer),{"translate":"fimel_card.game.17.love_letter.game.chat.subtitle_victim.text_005","fallback":" 的男爵比牌中被淘汰"}]}
# 原中文：["你打出或弃置公主，已出局"]
execute if score #kill_seat ll_ctx = #log_dead ll_ctx run title @s subtitle {"translate":"fimel_card.game.17.love_letter.game.chat.subtitle_victim.text_006","fallback":"你打出或弃置公主，已出局",color:"red"}
title @s title {text:""}
