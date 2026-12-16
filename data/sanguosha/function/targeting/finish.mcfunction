execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_wait matches 1 run return run function sanguosha:targeting/finish_prompt
# 原中文：["先用Q选择一个玩家头颅，再按F确认。"]
execute unless data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.pending.targets[0] run return run function sanguosha:feedback/notice {"text":{"translate":"fimel_card.game.24.sanguosha.targeting.finish.text_001","fallback":"先用%1$s选择一个玩家头颅，再按%2$s确认。","with":[{"keybind":"key.drop"},{"keybind":"key.swapOffhand"}],"color":"yellow"}}
data modify storage sanguosha:runtime frame set from entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.pending
data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.targets[0]
function sanguosha:queue/context with storage sanguosha:runtime frame
function sanguosha:rules/validate with storage sanguosha:runtime frame
execute unless score #legal sgs_ctx matches 1 run return run function sanguosha:input/sync
data remove entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.pending
scoreboard players set @s sgs_headmode 0
function sanguosha:action/commit with storage sanguosha:runtime frame
function sanguosha:input/sync
