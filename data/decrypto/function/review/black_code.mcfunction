data modify storage decrypto:review line set value {"label":"蓝队 · 正确密码","a":"—","b":"—","c":"—","sep":"-","color":"blue"}
execute store result storage decrypto:review line.a int 1 run scoreboard players get @s dc_b1
execute store result storage decrypto:review line.b int 1 run scoreboard players get @s dc_b2
execute store result storage decrypto:review line.c int 1 run scoreboard players get @s dc_b3
function decrypto:review/line with storage decrypto:review line
