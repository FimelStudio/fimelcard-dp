scoreboard players set @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_setup 0
execute as @e[type=minecraft:marker,tag=sgs.board] run function sanguosha:deck/draw {n:4}
data modify storage sanguosha:runtime frame set value {"fn":"sanguosha:engine/noop","actor":0,"source":0,"target":0,"card":0,"kind":0,"amount":0,"element":"normal","stage":0,"need":1,"skill":"","flags":0,"red":0,"suit":0,"rank":0,"ignore_armor":0,"materials":[],"effect":"sanguosha:engine/noop","cursor":0,"checked":0,"cancelled":0,"responded":0,"zone":"hand","accept":"sanguosha:engine/noop","reject":"sanguosha:engine/noop","prompt_kind":"","choices":[],"targets":[],"offered_card":0,"prompt_text":{"text":""},"on_cancel":"sanguosha:engine/noop","continuation":"sanguosha:engine/noop","reason":"","jcard":0,"jsuit":-1,"jrank":0,"jred":0,"chain_damage":0,"suspended":0,"attack":0,"effect_actor":0,"unavoidable":0}
data modify storage sanguosha:runtime frame.fn set value "sanguosha:turn/begin"
execute store result storage sanguosha:runtime frame.actor int 1 run scoreboard players get @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_turn
scoreboard players set @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_round 1
function sanguosha:queue/copy
function sanguosha:system/bump
