execute if score @e[tag=dd.current,limit=1] dd_bidmode matches 1 run return run function doudizhu:dialog/rob_buttons
execute if score @e[tag=dd.current,limit=1] dd_bidmode matches 2 run return run function doudizhu:dialog/speed_buttons
# 所有牌都可查看，只有当前叫分者的提交会被接收。
# 原中文：["不叫"]
data modify storage doudizhu:ui controls append value {"label":{"translate":"fimel_card.game.10.doudizhu.dialog.bid_buttons.text_001","fallback":"不叫"},"width":52,"action":{"type":"minecraft:run_command","command":"trigger dd_action set 200"}}
# 原中文：["1分"]
execute if score @e[tag=dd.current,limit=1] dd_bid matches 0 run data modify storage doudizhu:ui controls append value {"label":{"translate":"fimel_card.game.10.doudizhu.dialog.bid_buttons.text_002","fallback":"1分"},"width":52,"action":{"type":"minecraft:run_command","command":"trigger dd_action set 201"}}
# 原中文：["2分"]
execute if score @e[tag=dd.current,limit=1] dd_bid matches 0..1 run data modify storage doudizhu:ui controls append value {"label":{"translate":"fimel_card.game.10.doudizhu.dialog.bid_buttons.text_003","fallback":"2分"},"width":52,"action":{"type":"minecraft:run_command","command":"trigger dd_action set 202"}}
# 原中文：["3分"]
execute if score @e[tag=dd.current,limit=1] dd_bid matches 0..2 run data modify storage doudizhu:ui controls append value {"label":{"translate":"fimel_card.game.10.doudizhu.dialog.bid_buttons.text_004","fallback":"3分"},"width":52,"action":{"type":"minecraft:run_command","command":"trigger dd_action set 203"}}
