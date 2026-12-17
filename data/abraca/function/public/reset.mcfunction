scoreboard players operation #pub_table ab_ctx = @s ct_id
execute as @e[tag=ab.public_card] if score @s ab_id = #pub_table ab_ctx run kill @s
data modify entity @s data.abraca.played set value []
