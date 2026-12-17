scoreboard players set @s dc_review -1
execute if score @s dc_review_end matches 1 run return run function decrypto:game/finish
function decrypto:sync/check_win
execute unless score @s dc_state matches 1..8 run return 0
function decrypto:round/next
