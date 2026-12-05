# 原中文：[" [对抗] "]
$data modify storage cardtable:picker option set value {"translate":"fimel_card.common.cardtable.menu.picker.filters.text_004","fallback":" [对抗] ","color":"aqua","click_event":{"action":"run_command","command":"trigger ct_game_pick set $(f32)"}}
execute if score #filter_kind ct_ctx matches 2 run data remove storage cardtable:picker option.click_event
execute if score #filter_kind ct_ctx matches 2 run data modify storage cardtable:picker option.color set value "gold"
execute if score #filter_kind ct_ctx matches 2 run data modify storage cardtable:picker option.bold set value true
data modify storage cardtable:picker kind_row.extra append from storage cardtable:picker option
