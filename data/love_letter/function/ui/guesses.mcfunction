# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["猜测目标手牌（不能猜侍卫）。"]
data modify storage love_letter:ui phase set value {"translate":"fimel_card.game.17.love_letter.ui.guesses.text_001","fallback":"猜测目标手牌（不能猜侍卫）。",color:"green"}
# 原中文：["0 · 间谍"]
function love_letter:ui/button {"code":200,"label":{"translate":"fimel_card.game.17.love_letter.ui.guesses.label_001","fallback":"0 · 间谍"},"color":"yellow"}
# 原中文：["2 · 牧师"]
function love_letter:ui/button {"code":202,"label":{"translate":"fimel_card.game.17.love_letter.ui.guesses.label_002","fallback":"2 · 牧师"},"color":"yellow"}
# 原中文：["3 · 男爵"]
function love_letter:ui/button {"code":203,"label":{"translate":"fimel_card.game.17.love_letter.ui.guesses.label_003","fallback":"3 · 男爵"},"color":"yellow"}
# 原中文：["4 · 侍女"]
function love_letter:ui/button {"code":204,"label":{"translate":"fimel_card.game.17.love_letter.ui.guesses.label_004","fallback":"4 · 侍女"},"color":"yellow"}
# 原中文：["5 · 王子"]
function love_letter:ui/button {"code":205,"label":{"translate":"fimel_card.game.17.love_letter.ui.guesses.label_005","fallback":"5 · 王子"},"color":"yellow"}
# 原中文：["6 · 大臣"]
function love_letter:ui/button {"code":206,"label":{"translate":"fimel_card.game.17.love_letter.ui.guesses.label_006","fallback":"6 · 大臣"},"color":"yellow"}
# 原中文：["7 · 国王"]
function love_letter:ui/button {"code":207,"label":{"translate":"fimel_card.game.17.love_letter.ui.guesses.label_007","fallback":"7 · 国王"},"color":"yellow"}
# 原中文：["8 · 女爵"]
function love_letter:ui/button {"code":208,"label":{"translate":"fimel_card.game.17.love_letter.ui.guesses.label_008","fallback":"8 · 女爵"},"color":"yellow"}
# 原中文：["9 · 公主"]
function love_letter:ui/button {"code":209,"label":{"translate":"fimel_card.game.17.love_letter.ui.guesses.label_009","fallback":"9 · 公主"},"color":"yellow"}
