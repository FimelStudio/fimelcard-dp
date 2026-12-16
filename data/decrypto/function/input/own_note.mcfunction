scoreboard players set #owned_note dc_ctx 0
execute on origin if entity @s[tag=dc.note_owner] run scoreboard players set #owned_note dc_ctx 1
execute unless score #owned_note dc_ctx matches 1 run return 0
scoreboard players set #has_note dc_ctx 1
kill @s
