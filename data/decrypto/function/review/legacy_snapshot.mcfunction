data modify entity @s data.decrypto.sync set value {white:{clues:[]},black:{},answers:{p6:[0,0,0]}}
execute if data entity @s data.decrypto.round.white.1 run data modify entity @s data.decrypto.sync.white.clues append from entity @s data.decrypto.round.white.1
execute store result entity @s data.decrypto.sync.answers.p6[0] int 1 run scoreboard players get @s dc_guess1
execute if data entity @s data.decrypto.round.white.2 run data modify entity @s data.decrypto.sync.white.clues append from entity @s data.decrypto.round.white.2
execute store result entity @s data.decrypto.sync.answers.p6[1] int 1 run scoreboard players get @s dc_guess2
execute if data entity @s data.decrypto.round.white.3 run data modify entity @s data.decrypto.sync.white.clues append from entity @s data.decrypto.round.white.3
execute store result entity @s data.decrypto.sync.answers.p6[2] int 1 run scoreboard players get @s dc_guess3
execute if score @s dc_round matches 2.. run data modify entity @s data.decrypto.sync.answers.p5 set value [0,0,0]
execute if score @s dc_round matches 2.. store result entity @s data.decrypto.sync.answers.p5[0] int 1 run scoreboard players get @s dc_bg1
execute if score @s dc_round matches 2.. store result entity @s data.decrypto.sync.answers.p5[1] int 1 run scoreboard players get @s dc_bg2
execute if score @s dc_round matches 2.. store result entity @s data.decrypto.sync.answers.p5[2] int 1 run scoreboard players get @s dc_bg3
