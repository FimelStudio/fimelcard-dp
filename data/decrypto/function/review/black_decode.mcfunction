data modify storage decrypto:review line set value {"label":"蓝队 · 队友解密","a":"—","b":"—","c":"—","sep":"-","color":"blue"}
execute if data entity @s data.decrypto.sync.answers.p8[0] store result storage decrypto:review line.a int 1 run data get entity @s data.decrypto.sync.answers.p8[0]
execute if data entity @s data.decrypto.sync.answers.p8[1] store result storage decrypto:review line.b int 1 run data get entity @s data.decrypto.sync.answers.p8[1]
execute if data entity @s data.decrypto.sync.answers.p8[2] store result storage decrypto:review line.c int 1 run data get entity @s data.decrypto.sync.answers.p8[2]
execute if data entity @s data.decrypto.sync.answers{p8:[-1,-1,-1]} run data modify storage decrypto:review line merge value {a:"取消",b:"",c:"",sep:""}
execute if data entity @s data.decrypto.sync.answers{p8:[0,0,0]} run data modify storage decrypto:review line merge value {a:"未提交",b:"",c:"",sep:""}
function decrypto:review/line with storage decrypto:review line
