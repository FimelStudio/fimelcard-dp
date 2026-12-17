data modify storage decrypto:review line set value {"label":"红队 · 正确密码","a":"—","b":"—","c":"—","sep":"-","color":"red"}
execute store result storage decrypto:review line.a int 1 run scoreboard players get @s dc_w1
execute store result storage decrypto:review line.b int 1 run scoreboard players get @s dc_w2
execute store result storage decrypto:review line.c int 1 run scoreboard players get @s dc_w3
function decrypto:review/line with storage decrypto:review line
