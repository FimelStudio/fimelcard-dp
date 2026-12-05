# 原中文：[" [合作] "]
$data modify storage cardtable:picker option set value {"translate":"fimel_card.common.cardtable.menu.picker.filters.text_003","fallback":" [合作] ","color":"aqua","click_event":{"action":"run_command","command":"trigger ct_game_pick set $(f31)"}}
execute if score #filter_kind ct_ctx matches 1 run data remove storage cardtable:picker option.click_event
execute if score #filter_kind ct_ctx matches 1 run data modify storage cardtable:picker option.color set value "gold"
execute if score #filter_kind ct_ctx matches 1 run data modify storage cardtable:picker option.bold set value true
data modify storage cardtable:picker kind_row.extra append from storage cardtable:picker option
