data modify entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.pending set from storage sanguosha:runtime frame
scoreboard players set @s sgs_headmode 1
data modify entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.pending.target_objects set value []
data modify entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.pending.targets set value []
function sanguosha:input/sync
function sanguosha:targeting/head_hint
function sanguosha:feedback/notice {"text":{"text":"Q选择头颅，再次Q取消；F确认。第9格Q取消选人；确认前不扣牌。","color":"yellow"}}
