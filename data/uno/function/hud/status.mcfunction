data modify storage fimel_title:io text set value {text:"UNO · ",color:"gold",shadow_color:0,extra:[]}
# 原中文：["正在发牌"]
execute if score @e[tag=un.current,limit=1] un_state matches 1 run data modify storage fimel_title:io text.extra append value {"translate":"fimel_card.game.11.uno.hud.status.text_001","fallback":"正在发牌",color:"yellow"}
# 原中文：["轮到你"]
execute if score @e[tag=un.current,limit=1] un_state matches 2 if score @s un_seat = @e[tag=un.current,limit=1] un_turn run data modify storage fimel_title:io text.extra append value {"translate":"fimel_card.game.11.uno.hud.status.text_002","fallback":"轮到你",color:"green"}
# 原中文：["等待出牌"]
execute if score @e[tag=un.current,limit=1] un_state matches 2 unless score @s un_seat = @e[tag=un.current,limit=1] un_turn run data modify storage fimel_title:io text.extra append value {"translate":"fimel_card.game.11.uno.hud.status.text_003","fallback":"等待出牌",color:"gray"}
# 原中文：["抓 UNO／补喊窗口"]
execute if score @e[tag=un.current,limit=1] un_state matches 3 run data modify storage fimel_title:io text.extra append value {"translate":"fimel_card.game.11.uno.hud.status.text_004","fallback":"抓 UNO／补喊窗口",color:"yellow"}
# 原中文：["等待接受／质疑 +4"]
execute if score @e[tag=un.current,limit=1] un_state matches 4 run data modify storage fimel_title:io text.extra append value {"translate":"fimel_card.game.11.uno.hud.status.text_005","fallback":"等待接受／质疑 +4",color:"yellow"}
# 原中文：["本局结束"]
execute if score @e[tag=un.current,limit=1] un_state matches 5 run data modify storage fimel_title:io text.extra append value {"translate":"fimel_card.game.11.uno.hud.status.text_006","fallback":"本局结束",color:"gold"}
data modify storage fimel_title:io text.extra append value {text:" · ",color:"dark_gray"}
# 原中文：["红色"]
execute if score @e[tag=un.current,limit=1] un_color matches 0 run data modify storage fimel_title:io text.extra append value {"translate":"fimel_card.game.11.uno.hud.status.text_007","fallback":"红色",color:"red"}
# 原中文：["黄色"]
execute if score @e[tag=un.current,limit=1] un_color matches 1 run data modify storage fimel_title:io text.extra append value {"translate":"fimel_card.game.11.uno.hud.status.text_008","fallback":"黄色",color:"yellow"}
# 原中文：["绿色"]
execute if score @e[tag=un.current,limit=1] un_color matches 2 run data modify storage fimel_title:io text.extra append value {"translate":"fimel_card.game.11.uno.hud.status.text_009","fallback":"绿色",color:"green"}
# 原中文：["蓝色"]
execute if score @e[tag=un.current,limit=1] un_color matches 3 run data modify storage fimel_title:io text.extra append value {"translate":"fimel_card.game.11.uno.hud.status.text_010","fallback":"蓝色",color:"blue"}
# 原中文：[" · 顺时针"]
execute if score @e[tag=un.current,limit=1] un_dir matches 1 run data modify storage fimel_title:io text.extra append value {"translate":"fimel_card.game.11.uno.hud.status.text_011","fallback":" · 顺时针",color:"gray"}
# 原中文：[" · 逆时针"]
execute if score @e[tag=un.current,limit=1] un_dir matches -1 run data modify storage fimel_title:io text.extra append value {"translate":"fimel_card.game.11.uno.hud.status.text_012","fallback":" · 逆时针",color:"gray"}
data modify storage fimel_title:io y set value 108.0d
execute if score #hud_types un_ctx matches 0 run data modify storage fimel_title:io y set value 36.0d
execute if score #hud_types un_ctx matches 19..36 run data modify storage fimel_title:io y set value 154.0d
execute if score #hud_types un_ctx matches 37..54 run data modify storage fimel_title:io y set value 167.0d
function uno:hud/text_default
