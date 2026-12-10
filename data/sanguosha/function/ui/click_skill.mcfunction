# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_wait matches 1 if score #code sgs_ctx matches 399 if score @s sgs_seat = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_need run return run function sanguosha:response/spear
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_wait matches 1 run return 0
data modify storage sanguosha:runtime frame set value {"fn":"sanguosha:engine/noop","actor":0,"source":0,"target":0,"card":0,"kind":0,"amount":0,"element":"normal","stage":0,"need":1,"skill":"","flags":0,"red":0,"suit":0,"rank":0,"ignore_armor":0,"materials":[],"effect":"sanguosha:engine/noop","cursor":0,"checked":0,"cancelled":0,"responded":0,"zone":"hand","accept":"sanguosha:engine/noop","reject":"sanguosha:engine/noop","prompt_kind":"","choices":[],"targets":[],"offered_card":0,"prompt_text":{"text":""},"on_cancel":"sanguosha:engine/noop","continuation":"sanguosha:engine/noop","reason":"","jcard":0,"jsuit":-1,"jrank":0,"jred":0,"chain_damage":0,"suspended":0,"attack":0,"effect_actor":0,"unavoidable":0}
execute store result storage sanguosha:runtime frame.actor int 1 run scoreboard players get @s sgs_seat
execute store result storage sanguosha:runtime frame.source int 1 run scoreboard players get @s sgs_seat
execute if score #code sgs_ctx matches 312 run data modify storage sanguosha:runtime frame.skill set value "rende"
execute if score #code sgs_ctx matches 313 run data modify storage sanguosha:runtime frame.skill set value "jijiang"
execute if score #code sgs_ctx matches 314 run data modify storage sanguosha:runtime frame.skill set value "wusheng"
execute if score #code sgs_ctx matches 318 run data modify storage sanguosha:runtime frame.skill set value "longdan"
execute if score #code sgs_ctx matches 323 run data modify storage sanguosha:runtime frame.skill set value "zhiheng"
execute if score #code sgs_ctx matches 325 run data modify storage sanguosha:runtime frame.skill set value "qixi"
execute if score #code sgs_ctx matches 327 run data modify storage sanguosha:runtime frame.skill set value "kurou"
execute if score #code sgs_ctx matches 329 run data modify storage sanguosha:runtime frame.skill set value "fanjian"
execute if score #code sgs_ctx matches 330 run data modify storage sanguosha:runtime frame.skill set value "guose"
execute if score #code sgs_ctx matches 334 run data modify storage sanguosha:runtime frame.skill set value "jieyin"
execute if score #code sgs_ctx matches 337 run data modify storage sanguosha:runtime frame.skill set value "qingnang"
execute if score #code sgs_ctx matches 339 run data modify storage sanguosha:runtime frame.skill set value "lijian"
execute if score #code sgs_ctx matches 342 run data modify storage sanguosha:runtime frame.skill set value "qiangxi"
execute if score #code sgs_ctx matches 347 run data modify storage sanguosha:runtime frame.skill set value "tianyi"
execute if score #code sgs_ctx matches 349 run data modify storage sanguosha:runtime frame.skill set value "shuangxiong"
execute if score #code sgs_ctx matches 350 run data modify storage sanguosha:runtime frame.skill set value "luanji"
execute if score #code sgs_ctx matches 354 run data modify storage sanguosha:runtime frame.skill set value "huangtian"
execute if score #code sgs_ctx matches 355 run data modify storage sanguosha:runtime frame.skill set value "duanliang"
execute if score #code sgs_ctx matches 356 run data modify storage sanguosha:runtime frame.skill set value "quhu"
execute if score #code sgs_ctx matches 361 run data modify storage sanguosha:runtime frame.skill set value "lianhuan"
execute if score #code sgs_ctx matches 367 run data modify storage sanguosha:runtime frame.skill set value "tiaoxin"
execute if score #code sgs_ctx matches 372 run data modify storage sanguosha:runtime frame.skill set value "zhiba"
execute if score #code sgs_ctx matches 374 run data modify storage sanguosha:runtime frame.skill set value "luanwu"
execute if score #code sgs_ctx matches 399 run data modify storage sanguosha:runtime frame.skill set value "spear"
execute if score #code sgs_ctx matches 398 run data modify storage sanguosha:runtime frame.skill set value "halberd"
function sanguosha:skill/activate with storage sanguosha:runtime frame
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_wait matches 0 unless data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.queue[0] run function sanguosha:ui/open
