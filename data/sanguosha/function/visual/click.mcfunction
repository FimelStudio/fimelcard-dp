data modify storage sanguosha:visual hit set from entity @s data.hit
execute on target if entity @s[type=minecraft:player] run function sanguosha:inspect/open with storage sanguosha:visual hit
data remove entity @s interaction
