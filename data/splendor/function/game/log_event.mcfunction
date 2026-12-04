$data modify storage splendor:runtime actor_name set from entity @s data.splendor.p$(actor).name
# 原中文：["完成操作"]
data modify storage splendor:runtime event_label set value "fimel_card.game.22.splendor.game.log_event.value_001"
# 原中文：["拿取宝石"]
$execute if predicate {condition:"minecraft:value_check",value:$(code),range:1} run data modify storage splendor:runtime event_label set value "fimel_card.game.22.splendor.game.log_event.value_002"
# 原中文：["预约开发卡"]
$execute if predicate {condition:"minecraft:value_check",value:$(code),range:2} run data modify storage splendor:runtime event_label set value "fimel_card.game.22.splendor.game.log_event.value_003"
# 原中文：["购买开发卡"]
$execute if predicate {condition:"minecraft:value_check",value:$(code),range:3} run data modify storage splendor:runtime event_label set value "fimel_card.game.22.splendor.game.log_event.value_004"
# 原中文：["退回超限筹码"]
$execute if predicate {condition:"minecraft:value_check",value:$(code),range:4} run data modify storage splendor:runtime event_label set value "fimel_card.game.22.splendor.game.log_event.value_005"
# 原中文：["获得贵族来访"]
$execute if predicate {condition:"minecraft:value_check",value:$(code),range:5} run data modify storage splendor:runtime event_label set value "fimel_card.game.22.splendor.game.log_event.value_006"
function splendor:game/log_show with storage splendor:runtime
