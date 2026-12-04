$data modify storage catan:direct ratio set from storage catan:ui ratio$(pay)
# 原中文：["木材"]
execute if score @s ca_pay matches 0 run data modify storage catan:direct give_name set value "fimel_card.game.21.catan.direct.bank_names.value_001"
# 原中文：["木材"]
execute if score @s ca_receive matches 0 run data modify storage catan:direct get_name set value "fimel_card.game.21.catan.direct.bank_names.value_001"
# 原中文：["砖块"]
execute if score @s ca_pay matches 1 run data modify storage catan:direct give_name set value "fimel_card.game.21.catan.direct.bank_names.value_002"
# 原中文：["砖块"]
execute if score @s ca_receive matches 1 run data modify storage catan:direct get_name set value "fimel_card.game.21.catan.direct.bank_names.value_002"
# 原中文：["羊毛"]
execute if score @s ca_pay matches 2 run data modify storage catan:direct give_name set value "fimel_card.game.21.catan.direct.bank_names.value_003"
# 原中文：["羊毛"]
execute if score @s ca_receive matches 2 run data modify storage catan:direct get_name set value "fimel_card.game.21.catan.direct.bank_names.value_003"
# 原中文：["粮食"]
execute if score @s ca_pay matches 3 run data modify storage catan:direct give_name set value "fimel_card.game.21.catan.direct.bank_names.value_004"
# 原中文：["粮食"]
execute if score @s ca_receive matches 3 run data modify storage catan:direct get_name set value "fimel_card.game.21.catan.direct.bank_names.value_004"
# 原中文：["矿石"]
execute if score @s ca_pay matches 4 run data modify storage catan:direct give_name set value "fimel_card.game.21.catan.direct.bank_names.value_005"
# 原中文：["矿石"]
execute if score @s ca_receive matches 4 run data modify storage catan:direct get_name set value "fimel_card.game.21.catan.direct.bank_names.value_005"
function catan:direct/bank_note with storage catan:direct
