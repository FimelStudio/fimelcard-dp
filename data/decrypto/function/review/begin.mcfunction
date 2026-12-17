execute if score @s dc_review matches 1.. run return 0
execute unless score @s dc_sync matches 1 run function decrypto:review/legacy_snapshot
scoreboard players set @s dc_state 8
scoreboard players set @s dc_timer 0
scoreboard players set @s dc_review 140
function decrypto:player/audience
execute as @a[tag=dc.audience,tag=dc.ui_guess] run dialog clear @s
tag @a[tag=dc.audience] remove dc.ui_guess
scoreboard players reset @a[tag=dc.audience] dc_gserial
function decrypto:input/clear_guess
function decrypto:review/build
function decrypto:review/archive
function decrypto:marker/update
function decrypto:review/spawn
