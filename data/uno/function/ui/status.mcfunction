# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
scoreboard players operation #ui_top_idx un_ctx = @e[tag=un.current,limit=1] un_top
scoreboard players set #ui_top_type un_ctx -1
execute as @e[type=minecraft:marker,tag=un.card] if score @s ct_id = #ui_table un_ctx if score @s un_idx = #ui_top_idx un_ctx run scoreboard players operation #ui_top_type un_ctx = @s un_card
# 原中文：["尚未翻开"]
data modify storage uno:ui top set value {"translate":"fimel_card.game.11.uno.ui.status.text_001","fallback":"尚未翻开",color:"gray"}
function uno:ui/top
# 原中文：["发牌中，请稍候。"]
data modify storage uno:ui phase set value {"translate":"fimel_card.game.11.uno.ui.status.text_002","fallback":"发牌中，请稍候。",color:"gray"}
# 原中文：["等待其他玩家出牌。"]
execute if entity @e[tag=un.current,scores={un_state=2},limit=1] run data modify storage uno:ui phase set value {"translate":"fimel_card.game.11.uno.ui.status.text_003","fallback":"等待其他玩家出牌。",color:"gray"}
# 原中文：["轮到你：选一张牌出牌，或主动摸一张。"]
execute if entity @e[tag=un.current,scores={un_state=2},limit=1] if score @s un_seat = @e[tag=un.current,limit=1] un_turn run data modify storage uno:ui phase set value {"translate":"fimel_card.game.11.uno.ui.status.text_004","fallback":"轮到你：选一张牌出牌，或主动摸一张。",color:"green"}
# 原中文：["本回合已摸牌：只能打出刚摸到的牌，或选择不出。"]
execute if entity @e[tag=un.current,scores={un_state=2,un_drew=1},limit=1] if score @s un_seat = @e[tag=un.current,limit=1] un_turn run data modify storage uno:ui phase set value {"translate":"fimel_card.game.11.uno.ui.status.text_005","fallback":"本回合已摸牌：只能打出刚摸到的牌，或选择不出。",color:"yellow"}
# 原中文：["抓UNO阶段：漏喊者可补喊，其他玩家可抓UNO。"]
execute if entity @e[tag=un.current,scores={un_state=3},limit=1] run data modify storage uno:ui phase set value {"translate":"fimel_card.game.11.uno.ui.status.text_006","fallback":"抓UNO阶段：漏喊者可补喊，其他玩家可抓UNO。",color:"yellow"}
# 原中文：["等待受罚玩家接受或质疑变色+4。"]
execute if entity @e[tag=un.current,scores={un_state=4},limit=1] run data modify storage uno:ui phase set value {"translate":"fimel_card.game.11.uno.ui.status.text_007","fallback":"等待受罚玩家接受或质疑变色+4。",color:"yellow"}
# 原中文：["本轮已结束，正在结算。"]
execute if entity @e[tag=un.current,scores={un_state=5..},limit=1] run data modify storage uno:ui phase set value {"translate":"fimel_card.game.11.uno.ui.status.text_008","fallback":"本轮已结束，正在结算。",color:"gold"}
# 原中文：["红"]
data modify storage uno:ui color set value {"translate":"fimel_card.game.11.uno.ui.status.text_009","fallback":"红",color:"red"}
# 原中文：["黄"]
execute if entity @e[tag=un.current,scores={un_color=1},limit=1] run data modify storage uno:ui color set value {"translate":"fimel_card.game.11.uno.ui.status.text_010","fallback":"黄",color:"yellow"}
# 原中文：["绿"]
execute if entity @e[tag=un.current,scores={un_color=2},limit=1] run data modify storage uno:ui color set value {"translate":"fimel_card.game.11.uno.ui.status.text_011","fallback":"绿",color:"green"}
# 原中文：["蓝"]
execute if entity @e[tag=un.current,scores={un_color=3},limit=1] run data modify storage uno:ui color set value {"translate":"fimel_card.game.11.uno.ui.status.text_012","fallback":"蓝",color:"blue"}
# 原中文：["顺时针"]
data modify storage uno:ui direction set value "fimel_card.game.11.uno.ui.status.value_001"
# 原中文：["逆时针"]
execute if entity @e[tag=un.current,scores={un_dir=-1},limit=1] run data modify storage uno:ui direction set value "fimel_card.game.11.uno.ui.status.value_002"
