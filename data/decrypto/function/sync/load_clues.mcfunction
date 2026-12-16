data modify storage decrypto:round white set value {}
data modify storage decrypto:round black set value {}
execute if data entity @s data.decrypto.sync.white.clues[0] run data modify storage decrypto:round white.1 set from entity @s data.decrypto.sync.white.clues[0]
execute if data entity @s data.decrypto.sync.white.clues[1] run data modify storage decrypto:round white.2 set from entity @s data.decrypto.sync.white.clues[1]
execute if data entity @s data.decrypto.sync.white.clues[2] run data modify storage decrypto:round white.3 set from entity @s data.decrypto.sync.white.clues[2]
execute if data entity @s data.decrypto.sync.black.clues[0] run data modify storage decrypto:round black.1 set from entity @s data.decrypto.sync.black.clues[0]
execute if data entity @s data.decrypto.sync.black.clues[1] run data modify storage decrypto:round black.2 set from entity @s data.decrypto.sync.black.clues[1]
execute if data entity @s data.decrypto.sync.black.clues[2] run data modify storage decrypto:round black.3 set from entity @s data.decrypto.sync.black.clues[2]
