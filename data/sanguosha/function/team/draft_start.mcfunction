function sanguosha:team/reseat
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_heromode matches 1 run return run function sanguosha:team/free_start
scoreboard players set @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_draftleft 1
data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.draft set value {available:[],red:[],blue:[]}
data modify storage sanguosha:runtime frame set value {"fn":"sanguosha:engine/noop","actor":0,"source":0,"target":0,"card":0,"kind":0,"amount":0,"element":"normal","stage":0,"need":1,"skill":"","flags":0,"red":0,"suit":0,"rank":0,"ignore_armor":0,"materials":[],"effect":"sanguosha:engine/noop","cursor":0,"checked":0,"cancelled":0,"responded":0,"zone":"hand","accept":"sanguosha:engine/noop","reject":"sanguosha:engine/noop","prompt_kind":"","choices":[],"targets":[],"offered_card":0,"prompt_text":{"text":""},"on_cancel":"sanguosha:engine/noop","continuation":"sanguosha:engine/noop","reason":"","jcard":0,"jsuit":-1,"jrank":0,"jred":0,"chain_damage":0,"suspended":0,"attack":0,"effect_actor":0,"unavoidable":0}
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_team matches 1 if score @s sgs_leader matches 1 store result storage sanguosha:runtime frame.actor int 1 run scoreboard players get @s sgs_seat
data modify storage sanguosha:runtime prompt set from storage sanguosha:runtime frame
data modify storage sanguosha:runtime prompt.actor set from storage sanguosha:runtime frame.actor
# 原中文：["红方主帅选择先选武将的一方。确定后，随机亮出16名武将，按1—2—2—…—1轮流选取。"]
data modify storage sanguosha:runtime prompt merge value {"prompt_kind":"draft_side","prompt_text":{"translate":"fimel_card.game.24.sanguosha.team.draft_start.text_001","fallback":"红方主帅选择先选武将的一方。确定后，随机亮出16名武将，按1—2—2—…—1轮流选取。","color":"yellow"},"accept":"sanguosha:team/draft_side_chosen","reject":"sanguosha:team/draft_side_chosen"}
function sanguosha:prompt/open
