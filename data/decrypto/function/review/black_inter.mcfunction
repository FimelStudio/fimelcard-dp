data modify storage decrypto:review line set value {"label":"蓝队 · 对手拦截","a":"—","b":"—","c":"—","sep":"-","color":"blue"}
execute if data entity @s data.decrypto.sync.answers.p7[0] store result storage decrypto:review line.a int 1 run data get entity @s data.decrypto.sync.answers.p7[0]
execute if data entity @s data.decrypto.sync.answers.p7[1] store result storage decrypto:review line.b int 1 run data get entity @s data.decrypto.sync.answers.p7[1]
execute if data entity @s data.decrypto.sync.answers.p7[2] store result storage decrypto:review line.c int 1 run data get entity @s data.decrypto.sync.answers.p7[2]
execute if data entity @s data.decrypto.sync.answers{p7:[-1,-1,-1]} run data modify storage decrypto:review line merge value {a:"取消",b:"",c:"",sep:""}
execute if data entity @s data.decrypto.sync.answers{p7:[0,0,0]} run data modify storage decrypto:review line merge value {a:"未提交",b:"",c:"",sep:""}
execute if score @s dc_round matches 1 run data modify storage decrypto:review line merge value {a:"首轮不拦截",b:"",c:"",sep:""}
function decrypto:review/line with storage decrypto:review line
