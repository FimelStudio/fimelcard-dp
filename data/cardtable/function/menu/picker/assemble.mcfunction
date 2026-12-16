# 原中文：["没有符合筛选条件的游戏。可切回“全部”；四人桌无法容纳5～8人。"]
scoreboard players set #pick_visible ct_ctx 0
scoreboard players set #pick_row ct_ctx 0
function cardtable:menu/picker/reset_row
function cardtable:menu/picker/next
execute if score #pick_col ct_ctx matches 1.. run function cardtable:menu/picker/flush_row
function cardtable:menu/picker/pad_grid
execute if score #pick_visible ct_ctx matches 0 run data modify storage cardtable:picker dialog.body append value {"type":"minecraft:plain_message","width":466,"contents":{"translate":"fimel_card.common.cardtable.menu.picker.filters.text_014","fallback":"没有符合筛选条件的游戏。可切回“全部”；四人桌无法容纳5～8人。","color":"gray"}}
function cardtable:menu/picker/show_filtered with storage cardtable:picker
# 大模板仅用于本次同步执行；避免每次重绘把上次窗口递归传入宏参数。
data remove storage cardtable:picker dialog
data remove storage cardtable:picker candidates
data remove storage cardtable:picker candidate
