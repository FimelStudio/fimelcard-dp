data modify storage catan:feedback event set from entity @s data.catan.last
# 原中文：["完成操作"]
data modify storage catan:feedback event.label set value {"translate":"fimel_card.game.21.catan.feedback.action.label_001","fallback":"完成操作"}
# 原中文：["放置初始村庄"]
execute if data storage catan:feedback event{code:1} run data modify storage catan:feedback event.label set value {"translate":"fimel_card.game.21.catan.feedback.action.label_002","fallback":"放置初始村庄"}
# 原中文：["放置初始道路"]
execute if data storage catan:feedback event{code:2} run data modify storage catan:feedback event.label set value {"translate":"fimel_card.game.21.catan.feedback.action.label_003","fallback":"放置初始道路"}
# 原中文：["投掷骰子"]
execute if data storage catan:feedback event{code:10} run data modify storage catan:feedback event.label set value {"translate":"fimel_card.game.21.catan.feedback.action.label_004","fallback":"投掷骰子"}
# 原中文：["完成弃牌"]
execute if data storage catan:feedback event{code:11} run data modify storage catan:feedback event.label set value {"translate":"fimel_card.game.21.catan.feedback.action.label_005","fallback":"完成弃牌"}
# 原中文：["移动强盗"]
execute if data storage catan:feedback event{code:12} run data modify storage catan:feedback event.label set value {"translate":"fimel_card.game.21.catan.feedback.action.label_006","fallback":"移动强盗"}
# 原中文：["偷取资源"]
execute if data storage catan:feedback event{code:13} run data modify storage catan:feedback event.label set value {"translate":"fimel_card.game.21.catan.feedback.action.label_007","fallback":"偷取资源"}
# 原中文：["修建道路"]
execute if data storage catan:feedback event{code:20} run data modify storage catan:feedback event.label set value {"translate":"fimel_card.game.21.catan.feedback.action.label_008","fallback":"修建道路"}
# 原中文：["建造村庄"]
execute if data storage catan:feedback event{code:21} run data modify storage catan:feedback event.label set value {"translate":"fimel_card.game.21.catan.feedback.action.label_009","fallback":"建造村庄"}
# 原中文：["升级城市"]
execute if data storage catan:feedback event{code:22} run data modify storage catan:feedback event.label set value {"translate":"fimel_card.game.21.catan.feedback.action.label_010","fallback":"升级城市"}
# 原中文：["购买了一张发展卡"]
execute if data storage catan:feedback event{code:23} run data modify storage catan:feedback event.label set value {"translate":"fimel_card.game.21.catan.feedback.action.label_011","fallback":"购买了一张发展卡"}
# 原中文：["结束回合"]
execute if data storage catan:feedback event{code:29} run data modify storage catan:feedback event.label set value {"translate":"fimel_card.game.21.catan.feedback.action.label_012","fallback":"结束回合"}
# 原中文：["使用发展卡"]
execute if data storage catan:feedback event{code:30} run data modify storage catan:feedback event.label set value {"translate":"fimel_card.game.21.catan.feedback.action.label_013","fallback":"使用发展卡"}
# 原中文：["结束免费修路"]
execute if data storage catan:feedback event{code:31} run data modify storage catan:feedback event.label set value {"translate":"fimel_card.game.21.catan.feedback.action.label_014","fallback":"结束免费修路"}
# 原中文：["发起交易"]
execute if data storage catan:feedback event{code:40} run data modify storage catan:feedback event.label set value {"translate":"fimel_card.game.21.catan.feedback.action.label_015","fallback":"发起交易"}
# 原中文：["接受交易"]
execute if data storage catan:feedback event{code:41} run data modify storage catan:feedback event.label set value {"translate":"fimel_card.game.21.catan.feedback.action.label_016","fallback":"接受交易"}
# 原中文：["拒绝或撤销交易"]
execute if data storage catan:feedback event{code:42} run data modify storage catan:feedback event.label set value {"translate":"fimel_card.game.21.catan.feedback.action.label_017","fallback":"拒绝或撤销交易"}
# 原中文：["与银行／港口交换资源"]
execute if data storage catan:feedback event{code:50} run data modify storage catan:feedback event.label set value {"translate":"fimel_card.game.21.catan.feedback.action.label_018","fallback":"与银行／港口交换资源"}
# 原中文：["使用骑士"]
execute if data storage catan:feedback event{code:30,target:0} run data modify storage catan:feedback event.label set value {"translate":"fimel_card.game.21.catan.feedback.action.label_019","fallback":"使用骑士"}
# 原中文：["使用修路"]
execute if data storage catan:feedback event{code:30,target:1} run data modify storage catan:feedback event.label set value {"translate":"fimel_card.game.21.catan.feedback.action.label_020","fallback":"使用修路"}
# 原中文：["使用垄断"]
execute if data storage catan:feedback event{code:30,target:2} run data modify storage catan:feedback event.label set value {"translate":"fimel_card.game.21.catan.feedback.action.label_021","fallback":"使用垄断"}
# 原中文：["使用丰收"]
execute if data storage catan:feedback event{code:30,target:3} run data modify storage catan:feedback event.label set value {"translate":"fimel_card.game.21.catan.feedback.action.label_022","fallback":"使用丰收"}
execute unless data storage catan:feedback event{code:0} unless data storage catan:feedback event{code:90} unless data storage catan:feedback event{code:10} unless data storage catan:feedback event{code:13} unless data storage catan:feedback event{code:40} run function cardtable:i18n/call {"fn":"catan:feedback/log","source":"storage","target":"catan:feedback","path":"event","prefix":"event.","label":1,"line_count":0,"count_text":0,"name":0,"estimate_note":0}
execute if data storage catan:feedback event{code:10} run function catan:feedback/dice with entity @s data.catan
execute if data storage catan:feedback event{code:13} run function catan:feedback/stolen with storage catan:feedback event
execute if data storage catan:feedback event{code:40} run function catan:feedback/offer with entity @s data.catan.trade
data modify storage catan:feedback production set from entity @s data.catan.last.production
execute if data storage catan:feedback production[0] run function catan:feedback/production
function catan:feedback/awards
