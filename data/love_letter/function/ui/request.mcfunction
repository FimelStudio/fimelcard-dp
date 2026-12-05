# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 必需选择在下一刻打开，等待本次丢牌回收或 Dialog after_action 关闭完成。
scoreboard players operation @s ll_seen = @e[tag=ll.current,limit=1] ll_epoch
tag @s add ll.choice_pending
# 原中文：["侍卫已打出，请在即将打开的窗口中猜测目标手牌。"]
execute if entity @e[tag=ll.current,scores={ll_phase=3},limit=1] run title @s actionbar {"translate":"fimel_card.game.17.love_letter.ui.request.text_001","fallback":"侍卫已打出，请在即将打开的窗口中猜测目标手牌。",color:"yellow"}
