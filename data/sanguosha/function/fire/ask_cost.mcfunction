function sanguosha:queue/context with storage sanguosha:runtime frame
$execute unless data entity @e[type=minecraft:marker,tag=sgs.source,limit=1] data.sgs.hand[{suit:$(suit)}] unless data entity @e[type=minecraft:marker,tag=sgs.source,limit=1] data.sgs.hero.skills[{key:"hongyan"}] run return run function sanguosha:fire/no_cost
$execute if data entity @e[type=minecraft:marker,tag=sgs.source,limit=1] data.sgs.hero.skills[{key:"hongyan"}] unless data entity @e[type=minecraft:marker,tag=sgs.source,limit=1] data.sgs.hand[{suit:$(suit)}] unless data storage sanguosha:runtime frame{suit:1} run return run function sanguosha:fire/no_cost
execute if data entity @e[type=minecraft:marker,tag=sgs.source,limit=1] data.sgs.hero.skills[{key:"hongyan"}] if data storage sanguosha:runtime frame{suit:1} unless data entity @e[type=minecraft:marker,tag=sgs.source,limit=1] data.sgs.hand[{suit:0}] unless data entity @e[type=minecraft:marker,tag=sgs.source,limit=1] data.sgs.hand[{suit:1}] run return run function sanguosha:fire/no_cost
data modify storage sanguosha:runtime prompt set from storage sanguosha:runtime frame
data modify storage sanguosha:runtime prompt.actor set from storage sanguosha:runtime frame.source
# 原中文：["火攻：选择同花色手牌，再确认弃置；也可放弃。"]
data modify storage sanguosha:runtime prompt merge value {"prompt_kind":"fire_cost","prompt_text":{"translate":"fimel_card.game.24.sanguosha.fire.ask_cost.text_001","fallback":"火攻：选择同花色手牌，再确认弃置；也可放弃。","color":"yellow"},"accept":"sanguosha:fire/hit","reject":"sanguosha:engine/noop"}
function sanguosha:fire/cost_description with storage sanguosha:runtime frame
execute as @a[tag=sgs.audience] if score @s sgs_seat = @e[type=minecraft:marker,tag=sgs.source,limit=1] sgs_seat run scoreboard players set @s sgs_selected 0
function sanguosha:prompt/open
