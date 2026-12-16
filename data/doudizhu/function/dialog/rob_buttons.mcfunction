# 原中文：["叫抢制：叫地主不翻倍；每次抢地主×2。第二轮仅第一轮叫过或抢过的人参与，抢则立即确定地主，最后一人自动获选。"]
data modify storage doudizhu:ui status set value {"translate":"fimel_card.game.10.doudizhu.dialog.rob_buttons.text_001","fallback":"叫抢制：叫地主不翻倍；每次抢地主×2。第二轮仅第一轮叫过或抢过的人参与，抢则立即确定地主，最后一人自动获选。",color:"gold"}
# 原中文：["第二轮：选择抢立即成为地主并×2；选择不要则让下一位选择，最后一人自动成为地主、不翻倍。"]
execute if score @e[tag=dd.current,limit=1] dd_bidphase matches 1 run data modify storage doudizhu:ui status set value {"translate":"fimel_card.game.10.doudizhu.dialog.rob_buttons.text_002","fallback":"第二轮：选择抢立即成为地主并×2；选择不要则让下一位选择，最后一人自动成为地主、不翻倍。",color:"gold"}
# 原中文：["叫地主"]
execute if score @e[tag=dd.current,limit=1] dd_bid matches 0 run data modify storage doudizhu:ui controls append value {"label":{"translate":"fimel_card.game.10.doudizhu.dialog.rob_buttons.text_003","fallback":"叫地主"},"width":100,"action":{"type":"minecraft:run_command","command":"trigger dd_action set 204"}}
# 原中文：["抢地主 ×2"]
execute if score @e[tag=dd.current,limit=1] dd_bid matches 1.. run data modify storage doudizhu:ui controls append value {"label":{"translate":"fimel_card.game.10.doudizhu.dialog.rob_buttons.text_004","fallback":"抢地主 ×2"},"width":100,"action":{"type":"minecraft:run_command","command":"trigger dd_action set 205"}}
# 原中文：["不叫"]
data modify storage doudizhu:ui controls append value {"label":{"translate":"fimel_card.game.10.doudizhu.dialog.rob_buttons.text_005","fallback":"不叫"},"width":100,"action":{"type":"minecraft:run_command","command":"trigger dd_action set 206"}}
