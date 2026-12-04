scoreboard players set @s un_state 2
scoreboard players set @s un_drew 0
scoreboard players set @s un_drawn 0
scoreboard players set @s un_pending 0
scoreboard players set @s un_winner 0
scoreboard players operation #u_turn un_ctx = @s un_turn
# 原中文：["[UNO] 轮到 "]
execute as @a[tag=un.audience] if score @s un_seat = #u_turn un_ctx run tellraw @a[tag=un.audience] [{"translate":"fimel_card.game.11.uno.round.turn_begin.text_001","fallback":"[UNO] 轮到 ",color:'gold'},{selector:'@s',color:'aqua'},{text:'。',color:'gold'}]
# 原中文：["按 Q 打开第一格的 UNO 手牌；选择出牌或摸一张。"]
execute as @a[tag=un.audience] if score @s un_seat = #u_turn un_ctx run tellraw @s [{"translate":"fimel_card.game.11.uno.round.turn_begin.text_002","fallback":"按 %1$s 打开第一格的 UNO 手牌；选择出牌或摸一张。","with":[{"keybind":"key.drop"}],color:'yellow'}]
function uno:system/advance
