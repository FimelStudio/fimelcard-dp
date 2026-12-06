function decrypto:input/bind_table
execute unless score #input_ok dc_ctx matches 1 run return 0
execute unless score @s dc_encoder matches 1 run return 0
execute unless score @e[tag=dc.input_table,limit=1] dc_state matches 2 unless score @e[tag=dc.input_table,limit=1] dc_state matches 4 run return 0
execute as @e[tag=dc.input_table,limit=1] unless score @s dc_form matches 1.. run function decrypto:input/new_book_token
execute store result storage decrypto:book binding.table int 1 run scoreboard players get @s dc_id
execute store result storage decrypto:book binding.team int 1 run scoreboard players get @s dc_team
execute store result storage decrypto:book binding.round int 1 run scoreboard players get @e[tag=dc.input_table,limit=1] dc_round
execute store result storage decrypto:book binding.token int 1 run scoreboard players get @e[tag=dc.input_table,limit=1] dc_form
function decrypto:input/give_book_item with storage decrypto:book binding
