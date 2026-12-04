# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
function skull:player/audience
scoreboard players operation #turn sk_ctx = @s sk_turn
scoreboard players operation #lead sk_ctx = @s sk_lead
# 原中文：["[骷髅牌] 选中手牌按Q，秘密扣下第一张。"]
execute if score @s sk_state matches 1 run tellraw @a[tag=sk.audience,scores={sk_done=0}] {"translate":"fimel_card.game.09.skull.ui.refresh.text_001","fallback":"[骷髅牌] 选中手牌按%1$s，秘密扣下第一张。","with":[{"keybind":"key.drop"}],color:"yellow"}
execute if score @s sk_state matches 2 as @a[tag=sk.audience] if score @s sk_seat = #turn sk_ctx run function skull:hand/sync
# 原中文：["[骷髅牌] 轮到你：选中手牌按Q继续扣牌；或按Q丢出紫色染料，打开叫号对话框。无手牌时必须叫号。"]
execute if score @s sk_state matches 2 as @a[tag=sk.audience] if score @s sk_seat = #turn sk_ctx run tellraw @s {"translate":"fimel_card.game.09.skull.ui.refresh.text_002","fallback":"[骷髅牌] 轮到你：选中手牌按%1$s继续扣牌；或按%1$s丢出紫色染料，打开叫号对话框。无手牌时必须叫号。","with":[{"keybind":"key.drop"}],color:"yellow"}
execute if score @s sk_state matches 3 as @a[tag=sk.audience] if score @s sk_seat = #turn sk_ctx run function skull:ui/open
execute if score @s sk_state matches 4..5 as @a[tag=sk.audience] if score @s sk_seat = #lead sk_ctx run function skull:ui/open
