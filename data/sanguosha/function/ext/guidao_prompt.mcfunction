execute unless data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.hand[{red:0}] unless data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.equipment.weapon{red:0} unless data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.equipment.armor{red:0} unless data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.equipment.offhorse{red:0} unless data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.equipment.defhorse{red:0} run return 0
data modify storage sanguosha:runtime prompt set from storage sanguosha:runtime frame
data modify storage sanguosha:runtime prompt.actor set from storage sanguosha:runtime frame.actor
data modify storage sanguosha:runtime prompt merge value {"prompt_kind":"guidao","prompt_text":{"text":"鬼道：可以用一张黑色手牌或装备替换当前判定牌，并获得原判定牌。","color":"yellow"},"accept":"sanguosha:engine/noop","reject":"sanguosha:engine/noop"}
function sanguosha:prompt/open
