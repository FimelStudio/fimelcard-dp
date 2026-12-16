data modify entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.pending set from storage sanguosha:runtime frame
scoreboard players set @s sgs_headmode 1
data modify entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.pending.target_objects set value []
data modify entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.pending.targets set value []
function sanguosha:input/sync
function sanguosha:targeting/head_hint
# 原中文：["Q选择头颅，再次Q取消；F确认。第9格Q取消选人；确认前不扣牌。"]
function sanguosha:feedback/notice {"text":{"translate":"fimel_card.game.24.sanguosha.targeting.start.text_001","fallback":"%1$s选择头颅，再次%1$s取消；%2$s确认。第9格%1$s取消选人；确认前不扣牌。","with":[{"keybind":"key.drop"},{"keybind":"key.swapOffhand"}],"color":"yellow"}}
