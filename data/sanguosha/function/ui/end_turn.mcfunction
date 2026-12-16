# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["还没轮到你，不能结束其他人的回合。"]
execute unless score @s sgs_seat = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_turn run return run function sanguosha:feedback/notice {"text":{"translate":"fimel_card.game.24.sanguosha.ui.end_turn.text_001","fallback":"还没轮到你，不能结束其他人的回合。","color":"red"}}
# 原中文：["只有自己的出牌阶段才能结束出牌。"]
execute unless score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_phase matches 4 run return run function sanguosha:feedback/notice {"text":{"translate":"fimel_card.game.24.sanguosha.ui.end_turn.text_002","fallback":"只有自己的出牌阶段才能结束出牌。","color":"red"}}
# 原中文：["请先完成当前的响应或选择。"]
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_wait matches 1 run return run function sanguosha:feedback/notice {"text":{"translate":"fimel_card.game.24.sanguosha.ui.end_turn.text_003","fallback":"请先完成当前的响应或选择。","color":"red"}}
execute if data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.queue[0] run return 0
dialog clear @s
data modify storage sanguosha:runtime frame set value {"fn":"sanguosha:engine/noop","actor":0,"source":0,"target":0,"card":0,"kind":0,"amount":0,"element":"normal","stage":0,"need":1,"skill":"","flags":0,"red":0,"suit":0,"rank":0,"ignore_armor":0,"materials":[],"effect":"sanguosha:engine/noop","cursor":0,"checked":0,"cancelled":0,"responded":0,"zone":"hand","accept":"sanguosha:engine/noop","reject":"sanguosha:engine/noop","prompt_kind":"","choices":[],"targets":[],"offered_card":0,"prompt_text":{"text":""},"on_cancel":"sanguosha:engine/noop","continuation":"sanguosha:engine/noop","reason":"","jcard":0,"jsuit":-1,"jrank":0,"jred":0,"chain_damage":0,"suspended":0,"attack":0,"effect_actor":0,"unavoidable":0}
execute store result storage sanguosha:runtime frame.actor int 1 run scoreboard players get @s sgs_seat
data modify storage sanguosha:runtime frame.fn set value "sanguosha:turn/discard"
function sanguosha:queue/copy
function sanguosha:system/bump
