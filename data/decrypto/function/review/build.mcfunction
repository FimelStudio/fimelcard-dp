data modify storage decrypto:review text set value []
execute store result storage decrypto:review round int 1 run scoreboard players get @s dc_round
function decrypto:review/header with storage decrypto:review
function decrypto:review/white_code
function decrypto:review/white_inter
function decrypto:review/white_decode
execute if score @s dc_mode matches 4 run function decrypto:review/black_code
execute if score @s dc_mode matches 4 run function decrypto:review/black_inter
execute if score @s dc_mode matches 4 run function decrypto:review/black_decode
data modify entity @s data.decrypto.review_text set from storage decrypto:review text
