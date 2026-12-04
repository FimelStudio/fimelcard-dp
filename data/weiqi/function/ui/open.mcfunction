# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
function weiqi:input/context
execute unless entity @s[tag=go.actor] run return 0
function weiqi:ui/begin
# 原中文：["等待对手行棋。"]
data modify storage weiqi:ui phase set value "fimel_card.game.20.weiqi.ui.open.value_001"
# 原中文：["轮到你行棋。"]
execute if score @s go_side = @e[tag=go.current,limit=1] go_turn run data modify storage weiqi:ui phase set value "fimel_card.game.20.weiqi.ui.open.value_002"
# 原中文：["落子动画中。"]
execute if entity @e[tag=go.current,scores={go_state=2},limit=1] run data modify storage weiqi:ui phase set value "fimel_card.game.20.weiqi.ui.open.value_003"
# 原中文：["终局点目：请标记死子并确认。"]
execute if entity @e[tag=go.current,scores={go_state=3},limit=1] run data modify storage weiqi:ui phase set value "fimel_card.game.20.weiqi.ui.open.value_004"
# 原中文：["对局已结束，正在返回大厅。"]
execute if entity @e[tag=go.current,scores={go_state=4},limit=1] run data modify storage weiqi:ui phase set value "fimel_card.game.20.weiqi.ui.open.value_005"
# 原中文：["终局保留：可开始逐手复盘。"]
execute if entity @e[tag=go.current,scores={ct_state=0},limit=1] run data modify storage weiqi:ui phase set value "fimel_card.game.20.weiqi.ui.open.value_006"
# 原中文：["复盘中：只读回看，不改终局记录。"]
execute if entity @e[tag=go.current,scores={go_state=5},limit=1] run data modify storage weiqi:ui phase set value "fimel_card.game.20.weiqi.ui.open.value_007"
# 原中文：["停一手"]
execute if entity @e[tag=go.current,scores={go_state=1},limit=1] if score @s go_side = @e[tag=go.current,limit=1] go_turn run function weiqi:ui/button {code:10,label:{"translate":"fimel_card.game.20.weiqi.ui.open.label_001","fallback":"停一手"},color:"yellow"}
# 原中文：["坐标落子"]
execute if entity @e[tag=go.current,scores={go_state=1},limit=1] if score @s go_side = @e[tag=go.current,limit=1] go_turn run function weiqi:ui/button {code:50,label:{"translate":"fimel_card.game.20.weiqi.ui.open.label_002","fallback":"坐标落子"},color:"aqua"}
# 原中文：["查看占地"]
execute if entity @e[tag=go.current,scores={go_state=1,go_estimate=1},limit=1] unless score @s go_view matches 1 run function weiqi:ui/button {code:11,label:{"translate":"fimel_card.game.20.weiqi.ui.open.label_003","fallback":"查看占地"},color:"aqua"}
# 原中文：["关闭占地"]
execute if entity @e[tag=go.current,scores={go_state=1,go_estimate=1},limit=1] if score @s go_view matches 1 run function weiqi:ui/button {code:11,label:{"translate":"fimel_card.game.20.weiqi.ui.open.label_004","fallback":"关闭占地"},color:"gray"}
# 原中文：["申请悔棋"]
execute if entity @e[tag=go.current,scores={go_state=1,go_undo=0},limit=1] run function weiqi:ui/button {code:20,label:{"translate":"fimel_card.game.20.weiqi.ui.open.label_005","fallback":"申请悔棋"},color:"yellow"}
# 原中文：["同意悔棋"]
execute if entity @e[tag=go.current,scores={go_state=1},limit=1] unless entity @e[tag=go.current,scores={go_undo=0},limit=1] unless score @s go_side = @e[tag=go.current,limit=1] go_undo run function weiqi:ui/button {code:21,label:{"translate":"fimel_card.game.20.weiqi.ui.open.label_006","fallback":"同意悔棋"},color:"green"}
# 原中文：["拒绝悔棋"]
execute if entity @e[tag=go.current,scores={go_state=1},limit=1] unless entity @e[tag=go.current,scores={go_undo=0},limit=1] unless score @s go_side = @e[tag=go.current,limit=1] go_undo run function weiqi:ui/button {code:22,label:{"translate":"fimel_card.game.20.weiqi.ui.open.label_007","fallback":"拒绝悔棋"},color:"gray"}
# 原中文：["已申请悔棋，等待对手回应。"]
execute if entity @e[tag=go.current,scores={go_state=1},limit=1] unless entity @e[tag=go.current,scores={go_undo=0},limit=1] if score @s go_side = @e[tag=go.current,limit=1] go_undo run data modify storage weiqi:ui phase set value "fimel_card.game.20.weiqi.ui.open.value_008"
# 原中文：["对手申请悔棋。"]
execute if entity @e[tag=go.current,scores={go_state=1},limit=1] unless entity @e[tag=go.current,scores={go_undo=0},limit=1] unless score @s go_side = @e[tag=go.current,limit=1] go_undo run data modify storage weiqi:ui phase set value "fimel_card.game.20.weiqi.ui.open.value_009"
# 原中文：["认输"]
execute if entity @e[tag=go.current,scores={go_state=1..2},limit=1] run function weiqi:ui/button {code:30,label:{"translate":"fimel_card.game.20.weiqi.ui.open.label_008","fallback":"认输"},color:"red"}
# 原中文：["确认点目"]
execute if entity @e[tag=go.current,scores={go_state=3},limit=1] run function weiqi:ui/button {code:40,label:{"translate":"fimel_card.game.20.weiqi.ui.open.label_009","fallback":"确认点目"},color:"green"}
# 原中文：["继续下棋"]
execute if entity @e[tag=go.current,scores={go_state=3},limit=1] run function weiqi:ui/button {code:41,label:{"translate":"fimel_card.game.20.weiqi.ui.open.label_010","fallback":"继续下棋"},color:"yellow"}
# 原中文：["你已确认，等待白方确认；改动死子将取消双方确认。"]
execute if entity @e[tag=go.current,scores={go_state=3,go_bconfirm=1},limit=1] if score @s go_side matches 1 run data modify storage weiqi:ui phase set value "fimel_card.game.20.weiqi.ui.open.value_010"
# 原中文：["你已确认，等待黑方确认；改动死子将取消双方确认。"]
execute if entity @e[tag=go.current,scores={go_state=3,go_wconfirm=1},limit=1] if score @s go_side matches -1 run data modify storage weiqi:ui phase set value "fimel_card.game.20.weiqi.ui.open.value_011"
# 原中文：["逐手复盘"]
execute if entity @e[tag=go.current,scores={ct_state=0,go_state=0},limit=1] run function weiqi:ui/button {code:60,label:{"translate":"fimel_card.game.20.weiqi.ui.open.label_011","fallback":"逐手复盘"},color:"aqua"}
# 原中文：["最初棋面"]
execute if entity @e[tag=go.current,scores={go_state=5},limit=1] run function weiqi:ui/button {code:64,label:{"translate":"fimel_card.game.20.weiqi.ui.open.label_012","fallback":"最初棋面"},color:"gray"}
# 原中文：["上一手"]
execute if entity @e[tag=go.current,scores={go_state=5},limit=1] run function weiqi:ui/button {code:62,label:{"translate":"fimel_card.game.20.weiqi.ui.open.label_013","fallback":"上一手"},color:"aqua"}
# 原中文：["下一手"]
execute if entity @e[tag=go.current,scores={go_state=5},limit=1] run function weiqi:ui/button {code:63,label:{"translate":"fimel_card.game.20.weiqi.ui.open.label_014","fallback":"下一手"},color:"aqua"}
# 原中文：["终局棋面"]
execute if entity @e[tag=go.current,scores={go_state=5},limit=1] run function weiqi:ui/button {code:65,label:{"translate":"fimel_card.game.20.weiqi.ui.open.label_015","fallback":"终局棋面"},color:"gray"}
# 原中文：["自动播放"]
execute if entity @e[tag=go.current,scores={go_state=5,go_autoplay=0},limit=1] run function weiqi:ui/button {code:66,label:{"translate":"fimel_card.game.20.weiqi.ui.open.label_016","fallback":"自动播放"},color:"green"}
# 原中文：["暂停播放"]
execute if entity @e[tag=go.current,scores={go_state=5,go_autoplay=1},limit=1] run function weiqi:ui/button {code:66,label:{"translate":"fimel_card.game.20.weiqi.ui.open.label_017","fallback":"暂停播放"},color:"yellow"}
# 原中文：["退出复盘"]
execute if entity @e[tag=go.current,scores={go_state=5},limit=1] run function weiqi:ui/button {code:61,label:{"translate":"fimel_card.game.20.weiqi.ui.open.label_018","fallback":"退出复盘"},color:"red"}
# 原中文：["规则"]
function weiqi:ui/button {code:70,label:{"translate":"fimel_card.game.20.weiqi.ui.open.label_019","fallback":"规则"},color:"white"}
function cardtable:i18n/call {"fn":"weiqi:ui/show","source":"storage","target":"weiqi:ui","path":"","prefix":"","label":0,"line_count":0,"count_text":0,"name":0,"estimate_note":1}
tag @a[tag=go.actor] remove go.actor
