function sanguosha:skill/mark_used {skill:"lijian"}
data modify storage sanguosha:runtime duel set value {"fn":"sanguosha:engine/noop","actor":0,"source":0,"target":0,"card":0,"kind":0,"amount":0,"element":"normal","stage":0,"need":1,"skill":"","flags":0,"red":0,"suit":0,"rank":0,"ignore_armor":0,"materials":[],"effect":"sanguosha:engine/noop","cursor":0,"checked":0,"cancelled":0,"responded":0,"zone":"hand","accept":"sanguosha:engine/noop","reject":"sanguosha:engine/noop","prompt_kind":"","choices":[],"targets":[],"offered_card":0,"prompt_text":{"text":""},"on_cancel":"sanguosha:engine/noop","continuation":"sanguosha:engine/noop","reason":"","jcard":0,"jsuit":-1,"jrank":0,"jred":0,"chain_damage":0,"suspended":0,"attack":0,"effect_actor":0,"unavoidable":0}
data modify storage sanguosha:runtime duel.actor set from storage sanguosha:runtime frame.targets[0]
data modify storage sanguosha:runtime duel.source set from storage sanguosha:runtime frame.targets[0]
data modify storage sanguosha:runtime duel.target set from storage sanguosha:runtime frame.targets[1]
data modify storage sanguosha:runtime duel.kind set value 7
data modify storage sanguosha:runtime duel.amount set value 1
data modify storage sanguosha:runtime duel.fn set value "sanguosha:ext/lijian_duel"
data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.queue prepend from storage sanguosha:runtime duel
function sanguosha:skill/discard_selected
function sanguosha:feedback/skill {key:"lijian"}
