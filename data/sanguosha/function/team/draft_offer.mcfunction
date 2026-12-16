execute unless data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.draft.available[0] run return run function sanguosha:team/place_start
data modify storage sanguosha:runtime frame set value {"fn":"sanguosha:engine/noop","actor":0,"source":0,"target":0,"card":0,"kind":0,"amount":0,"element":"normal","stage":0,"need":1,"skill":"","flags":0,"red":0,"suit":0,"rank":0,"ignore_armor":0,"materials":[],"effect":"sanguosha:engine/noop","cursor":0,"checked":0,"cancelled":0,"responded":0,"zone":"hand","accept":"sanguosha:engine/noop","reject":"sanguosha:engine/noop","prompt_kind":"","choices":[],"targets":[],"offered_card":0,"prompt_text":{"text":""},"on_cancel":"sanguosha:engine/noop","continuation":"sanguosha:engine/noop","reason":"","jcard":0,"jsuit":-1,"jrank":0,"jred":0,"chain_damage":0,"suspended":0,"attack":0,"effect_actor":0,"unavoidable":0}
scoreboard players operation #draft_team sgs_ctx = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_draftteam
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_team = #draft_team sgs_ctx if score @s sgs_leader matches 1 store result storage sanguosha:runtime frame.actor int 1 run scoreboard players get @s sgs_seat
data modify storage sanguosha:runtime frame.choices set from entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.draft.available
data modify storage sanguosha:runtime prompt set from storage sanguosha:runtime frame
data modify storage sanguosha:runtime prompt.actor set from storage sanguosha:runtime frame.actor
# 原中文：["主帅选择一名武将加入本队备选池。已选武将公开，两队各得到8名候选武将。"]
data modify storage sanguosha:runtime prompt merge value {"prompt_kind":"draft_pick","prompt_text":{"translate":"fimel_card.game.24.sanguosha.team.draft_offer.text_001","fallback":"主帅选择一名武将加入本队备选池。已选武将公开，两队各得到8名候选武将。","color":"yellow"},"accept":"sanguosha:team/draft_pick","reject":"sanguosha:team/draft_pick_first"}
function sanguosha:prompt/open
