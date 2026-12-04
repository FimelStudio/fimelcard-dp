title @s times 5 45 10
# 原中文：["你用 "," 淘汰了 "]
$title @s subtitle {"translate":"fimel_card.game.17.love_letter.game.chat.subtitle_killer.text_001","fallback":"你用 ",color:"gold",extra:[$(role),{"translate":"fimel_card.game.17.love_letter.game.chat.subtitle_killer.text_002","fallback":" 淘汰了 "},$(victim)]}
# 原中文：["你在男爵比牌中淘汰了 "]
$execute if score #log_card ll_ctx matches 3 run title @s subtitle {"translate":"fimel_card.game.17.love_letter.game.chat.subtitle_killer.text_003","fallback":"你在男爵比牌中淘汰了 ",color:"gold",extra:[$(victim)]}
title @s title {text:""}
