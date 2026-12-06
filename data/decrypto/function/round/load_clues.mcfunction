data modify storage decrypto:round white set value {}
data modify storage decrypto:round black set value {}
execute if data entity @s data.decrypto.round.white run data modify storage decrypto:round white set from entity @s data.decrypto.round.white
execute if data entity @s data.decrypto.round.black run data modify storage decrypto:round black set from entity @s data.decrypto.round.black
# 更新前正在进行的旧回合可从本桌公开快照恢复。
execute unless data entity @s data.decrypto.round.white if score @s dc_state matches 5..6 run data modify storage decrypto:round white set from entity @s data.decrypto.active_clues
execute unless data entity @s data.decrypto.round.black if score @s dc_state matches 7..8 run data modify storage decrypto:round black set from entity @s data.decrypto.active_clues
