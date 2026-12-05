# 原中文：["游戏种类：","游戏人数："]
scoreboard players operation #filter_kind ct_ctx = @a[tag=ct.switch_actor,limit=1] ct_pick_kind
scoreboard players operation #filter_count ct_ctx = @a[tag=ct.switch_actor,limit=1] ct_pick_count
execute store result storage cardtable:picker filter_count int 1 run scoreboard players get #filter_count ct_ctx
data modify storage cardtable:picker kind_row set value {"translate":"fimel_card.common.cardtable.menu.picker.filters.text_001","fallback":"游戏种类：","color":"white","extra":[]}
scoreboard players operation #pick_button ct_ctx = #pick_nonce ct_ctx
scoreboard players add #pick_button ct_ctx 30
execute store result storage cardtable:picker f30 int 1 run scoreboard players get #pick_button ct_ctx
function cardtable:menu/picker/option_kind_0 with storage cardtable:picker
scoreboard players operation #pick_button ct_ctx = #pick_nonce ct_ctx
scoreboard players add #pick_button ct_ctx 31
execute store result storage cardtable:picker f31 int 1 run scoreboard players get #pick_button ct_ctx
function cardtable:menu/picker/option_kind_1 with storage cardtable:picker
scoreboard players operation #pick_button ct_ctx = #pick_nonce ct_ctx
scoreboard players add #pick_button ct_ctx 32
execute store result storage cardtable:picker f32 int 1 run scoreboard players get #pick_button ct_ctx
function cardtable:menu/picker/option_kind_2 with storage cardtable:picker
data modify storage cardtable:picker count_row set value {"translate":"fimel_card.common.cardtable.menu.picker.filters.text_005","fallback":"游戏人数：","color":"white","extra":[]}
scoreboard players operation #pick_button ct_ctx = #pick_nonce ct_ctx
scoreboard players add #pick_button ct_ctx 40
execute store result storage cardtable:picker f40 int 1 run scoreboard players get #pick_button ct_ctx
function cardtable:menu/picker/option_count_0 with storage cardtable:picker
scoreboard players operation #pick_button ct_ctx = #pick_nonce ct_ctx
scoreboard players add #pick_button ct_ctx 41
execute store result storage cardtable:picker f41 int 1 run scoreboard players get #pick_button ct_ctx
function cardtable:menu/picker/option_count_1 with storage cardtable:picker
scoreboard players operation #pick_button ct_ctx = #pick_nonce ct_ctx
scoreboard players add #pick_button ct_ctx 42
execute store result storage cardtable:picker f42 int 1 run scoreboard players get #pick_button ct_ctx
function cardtable:menu/picker/option_count_2 with storage cardtable:picker
scoreboard players operation #pick_button ct_ctx = #pick_nonce ct_ctx
scoreboard players add #pick_button ct_ctx 43
execute store result storage cardtable:picker f43 int 1 run scoreboard players get #pick_button ct_ctx
function cardtable:menu/picker/option_count_3 with storage cardtable:picker
scoreboard players operation #pick_button ct_ctx = #pick_nonce ct_ctx
scoreboard players add #pick_button ct_ctx 44
execute store result storage cardtable:picker f44 int 1 run scoreboard players get #pick_button ct_ctx
function cardtable:menu/picker/option_count_4 with storage cardtable:picker
scoreboard players operation #pick_button ct_ctx = #pick_nonce ct_ctx
scoreboard players add #pick_button ct_ctx 45
execute store result storage cardtable:picker f45 int 1 run scoreboard players get #pick_button ct_ctx
function cardtable:menu/picker/option_count_5 with storage cardtable:picker
scoreboard players operation #pick_button ct_ctx = #pick_nonce ct_ctx
scoreboard players add #pick_button ct_ctx 46
execute store result storage cardtable:picker f46 int 1 run scoreboard players get #pick_button ct_ctx
function cardtable:menu/picker/option_count_6 with storage cardtable:picker
scoreboard players operation #pick_button ct_ctx = #pick_nonce ct_ctx
scoreboard players add #pick_button ct_ctx 47
execute store result storage cardtable:picker f47 int 1 run scoreboard players get #pick_button ct_ctx
function cardtable:menu/picker/option_count_7 with storage cardtable:picker
scoreboard players operation #pick_button ct_ctx = #pick_nonce ct_ctx
scoreboard players add #pick_button ct_ctx 48
execute store result storage cardtable:picker f48 int 1 run scoreboard players get #pick_button ct_ctx
function cardtable:menu/picker/option_count_8 with storage cardtable:picker
