function decrypto:notes/bind
execute unless score #notes_ok dc_ctx matches 1 run return 0
tag @s add dc.note_owner
scoreboard players set #has_note dc_ctx 0
execute as @e[type=minecraft:item,tag=dc.note_drop] run function decrypto:input/own_note
tag @s remove dc.note_owner
execute unless score #has_note dc_ctx matches 1 run return 0
execute if entity @s[tag=dc.note_opened] run return 0
tag @s add dc.note_opened
function decrypto:input/give_notes
execute if entity @s[tag=dc.ui_opened] run return 0
function decrypto:notes/open_history
