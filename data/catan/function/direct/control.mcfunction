$execute if items entity @s hotbar.$(slot) * unless items entity @s hotbar.$(slot) *[minecraft:custom_data~{catan:{tool:1b}}] run return run function catan:direct/space
execute store result storage catan:direct table int 1 run scoreboard players get @s ca_table
execute store result storage catan:direct epoch int 1 run scoreboard players get @e[tag=ca.current,limit=1] ca_epoch
# 原中文：["$(label)"]
$data modify storage catan:direct control set value {slot:$(slot),action:$(action),label:{"translate":"fimel_card.game.21.catan.direct.control.label_001","fallback":"%1$s","with":[$(label)]},model:"$(model)"}
data modify storage catan:direct control.table set from storage catan:direct table
data modify storage catan:direct control.epoch set from storage catan:direct epoch
function cardtable:i18n/call {"fn":"catan:direct/control_item","source":"storage","target":"catan:direct","path":"control","prefix":"control.","label":1,"line_count":0,"count_text":0,"name":0,"estimate_note":0}
