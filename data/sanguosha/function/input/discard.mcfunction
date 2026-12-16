# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
$execute unless data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.hand[{id:$(id)}] run return 0
# 原中文：["当前为响应或技能选择；请出牌或在选择窗口确认，不能直接弃置。"]
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_wait matches 1 run return run function sanguosha:feedback/notice {"text":{"translate":"fimel_card.game.24.sanguosha.input.discard.text_001","fallback":"当前为响应或技能选择；请出牌或在选择窗口确认，不能直接弃置。","color":"red"}}
# 原中文：["只有自己的弃牌阶段才能主动弃牌。"]
execute unless score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_seat = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_turn run return run function sanguosha:feedback/notice {"text":{"translate":"fimel_card.game.24.sanguosha.input.discard.text_002","fallback":"只有自己的弃牌阶段才能主动弃牌。","color":"red"}}
# 原中文：["现在不是弃牌阶段。结束出牌后，超出体力值的手牌才需要弃置。"]
execute unless score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_phase matches 5 run return run function sanguosha:feedback/notice {"text":{"translate":"fimel_card.game.24.sanguosha.input.discard.text_003","fallback":"现在不是弃牌阶段。结束出牌后，超出体力值的手牌才需要弃置。","color":"red"}}
execute as @e[type=minecraft:marker,tag=sgs.actor,limit=1] run function sanguosha:card/discard with storage sanguosha:input dropped
data modify storage sanguosha:runtime frame set value {"fn":"sanguosha:engine/noop","actor":0,"source":0,"target":0,"card":0,"kind":0,"amount":0,"element":"normal","stage":0,"need":1,"skill":"","flags":0,"red":0,"suit":0,"rank":0,"ignore_armor":0,"materials":[],"effect":"sanguosha:engine/noop","cursor":0,"checked":0,"cancelled":0,"responded":0,"zone":"hand","accept":"sanguosha:engine/noop","reject":"sanguosha:engine/noop","prompt_kind":"","choices":[],"targets":[],"offered_card":0,"prompt_text":{"text":""},"on_cancel":"sanguosha:engine/noop","continuation":"sanguosha:engine/noop","reason":"","jcard":0,"jsuit":-1,"jrank":0,"jred":0,"chain_damage":0,"suspended":0,"attack":0,"effect_actor":0,"unavoidable":0}
execute store result storage sanguosha:runtime frame.actor int 1 run scoreboard players get @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_seat
data modify storage sanguosha:runtime frame.fn set value "sanguosha:turn/discard_check"
function sanguosha:queue/copy
