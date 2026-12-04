# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
function chess:input/context
execute unless entity @s[tag=ch.actor] run return 0
execute if entity @e[tag=ch.current,scores={ch_state=3},limit=1] if score @s ch_side = @e[tag=ch.current,limit=1] ch_turn run return run function chess:ui/promotion
function chess:ui/begin
# 原中文：["等待对手行棋。"]
data modify storage chess:ui phase set value "fimel_card.game.12.chess.ui.open.value_001"
# 原中文：["等待电脑行棋。"]
execute unless entity @e[tag=ch.current,scores={ch_bot=0},limit=1] run data modify storage chess:ui phase set value "fimel_card.game.12.chess.ui.open.value_002"
# 原中文：["轮到你行棋。"]
execute if score @s ch_side = @e[tag=ch.current,limit=1] ch_turn run data modify storage chess:ui phase set value "fimel_card.game.12.chess.ui.open.value_003"
# 原中文：["棋子移动动画中，请稍候。"]
execute if entity @e[tag=ch.current,scores={ch_state=2},limit=1] run data modify storage chess:ui phase set value "fimel_card.game.12.chess.ui.open.value_004"
# 原中文：["等待对手选择升变棋子。"]
execute if entity @e[tag=ch.current,scores={ch_state=3},limit=1] run data modify storage chess:ui phase set value "fimel_card.game.12.chess.ui.open.value_005"
# 原中文：["本局正在结算。"]
execute if entity @e[tag=ch.current,scores={ch_state=4},limit=1] run data modify storage chess:ui phase set value "fimel_card.game.12.chess.ui.open.value_006"
# 原中文：["悔棋"]
execute if entity @e[tag=ch.current,scores={ch_state=1,ch_undo=0},limit=1] run function chess:ui/button {code:6,label:{"translate":"fimel_card.game.12.chess.ui.open.label_001","fallback":"悔棋"},color:"yellow"}
# 原中文：["同意悔棋"]
execute if entity @e[tag=ch.current,scores={ch_state=1},limit=1] unless score @s ch_side = @e[tag=ch.current,limit=1] ch_undo unless entity @e[tag=ch.current,scores={ch_undo=0},limit=1] run function chess:ui/button {code:7,label:{"translate":"fimel_card.game.12.chess.ui.open.label_002","fallback":"同意悔棋"},color:"green"}
# 原中文：["拒绝悔棋"]
execute if entity @e[tag=ch.current,scores={ch_state=1},limit=1] unless score @s ch_side = @e[tag=ch.current,limit=1] ch_undo unless entity @e[tag=ch.current,scores={ch_undo=0},limit=1] run function chess:ui/button {code:8,label:{"translate":"fimel_card.game.12.chess.ui.open.label_003","fallback":"拒绝悔棋"},color:"gray"}
# 原中文：["和棋"]
execute if entity @e[tag=ch.current,scores={ch_state=1,ch_draw=0},limit=1] run function chess:ui/button {code:2,label:{"translate":"fimel_card.game.12.chess.ui.open.label_005","fallback":"和棋"},color:"yellow"}
# 原中文：["接受和棋"]
execute if entity @e[tag=ch.current,scores={ch_state=1,ch_draw=1},limit=1] unless score @s ch_side = @e[tag=ch.current,limit=1] ch_draw run function chess:ui/button {code:3,label:{"translate":"fimel_card.game.12.chess.ui.open.label_004","fallback":"接受和棋"},color:"green"}
# 原中文：["接受和棋"]
execute if entity @e[tag=ch.current,scores={ch_state=1,ch_draw=-1},limit=1] unless score @s ch_side = @e[tag=ch.current,limit=1] ch_draw run function chess:ui/button {code:3,label:{"translate":"fimel_card.game.12.chess.ui.open.label_004","fallback":"接受和棋"},color:"green"}
# 原中文：["拒绝和棋"]
execute if entity @e[tag=ch.current,scores={ch_state=1,ch_draw=1},limit=1] unless score @s ch_side = @e[tag=ch.current,limit=1] ch_draw run function chess:ui/button {code:4,label:{"translate":"fimel_card.game.12.chess.ui.open.label_006","fallback":"拒绝和棋"},color:"gray"}
# 原中文：["拒绝和棋"]
execute if entity @e[tag=ch.current,scores={ch_state=1,ch_draw=-1},limit=1] unless score @s ch_side = @e[tag=ch.current,limit=1] ch_draw run function chess:ui/button {code:4,label:{"translate":"fimel_card.game.12.chess.ui.open.label_006","fallback":"拒绝和棋"},color:"gray"}
# 原中文：["认输"]
execute if entity @e[tag=ch.current,scores={ch_state=1..3},limit=1] run function chess:ui/button {code:9,label:{"translate":"fimel_card.game.12.chess.ui.open.label_007","fallback":"认输"},color:"red"}
# 原中文：["认领规则和棋"]
execute if entity @e[tag=ch.current,scores={ch_state=1},limit=1] if score @s ch_side = @e[tag=ch.current,limit=1] ch_turn if entity @e[tag=ch.current,scores={ch_half=100..},limit=1] run function chess:ui/button {code:5,label:{"translate":"fimel_card.game.12.chess.ui.open.label_008","fallback":"认领规则和棋"},color:"aqua"}
# 原中文：["认领规则和棋"]
execute if entity @e[tag=ch.current,scores={ch_state=1,ch_half=..99,ch_repetition=3..},limit=1] if score @s ch_side = @e[tag=ch.current,limit=1] ch_turn run function chess:ui/button {code:5,label:{"translate":"fimel_card.game.12.chess.ui.open.label_008","fallback":"认领规则和棋"},color:"aqua"}
# 原中文：["已申请悔棋，等待回应。"]
execute if entity @e[tag=ch.current,scores={ch_state=1},limit=1] unless entity @e[tag=ch.current,scores={ch_undo=0},limit=1] if score @s ch_side = @e[tag=ch.current,limit=1] ch_undo run data modify storage chess:ui phase set value "fimel_card.game.12.chess.ui.open.value_007"
# 原中文：["对手申请悔棋。"]
execute if entity @e[tag=ch.current,scores={ch_state=1},limit=1] unless entity @e[tag=ch.current,scores={ch_undo=0},limit=1] unless score @s ch_side = @e[tag=ch.current,limit=1] ch_undo run data modify storage chess:ui phase set value "fimel_card.game.12.chess.ui.open.value_008"
# 原中文：["已提出和棋，等待回应。"]
execute if entity @e[tag=ch.current,scores={ch_state=1},limit=1] unless entity @e[tag=ch.current,scores={ch_draw=0},limit=1] if score @s ch_side = @e[tag=ch.current,limit=1] ch_draw run data modify storage chess:ui phase set value "fimel_card.game.12.chess.ui.open.value_009"
# 原中文：["对手提出和棋。"]
execute if entity @e[tag=ch.current,scores={ch_state=1},limit=1] unless entity @e[tag=ch.current,scores={ch_draw=0},limit=1] unless score @s ch_side = @e[tag=ch.current,limit=1] ch_draw run data modify storage chess:ui phase set value "fimel_card.game.12.chess.ui.open.value_010"
function chess:ui/show with storage chess:ui
tag @a[tag=ch.actor] remove ch.actor
