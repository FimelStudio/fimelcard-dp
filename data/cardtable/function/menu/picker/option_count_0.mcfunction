# 原中文：[" [全部] "]
$data modify storage cardtable:picker option set value {"translate":"fimel_card.common.cardtable.menu.picker.filters.text_002","fallback":" [全部] ","color":"aqua","click_event":{"action":"run_command","command":"trigger ct_game_pick set $(f40)"}}
execute if score #filter_count ct_ctx matches 0 run data remove storage cardtable:picker option.click_event
execute if score #filter_count ct_ctx matches 0 run data modify storage cardtable:picker option.color set value "gold"
execute if score #filter_count ct_ctx matches 0 run data modify storage cardtable:picker option.bold set value true
data modify storage cardtable:picker count_row.extra append from storage cardtable:picker option
