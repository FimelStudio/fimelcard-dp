execute unless data storage cardtable:picker candidates[0] run return 0
data modify storage cardtable:picker candidate set from storage cardtable:picker candidates[0]
function cardtable:menu/picker/eligible with storage cardtable:picker
execute if score #pick_allowed ct_ctx matches 1 run function cardtable:menu/picker/append_icon
data remove storage cardtable:picker candidates[0]
function cardtable:menu/picker/next
