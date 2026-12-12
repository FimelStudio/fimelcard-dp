execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_mode matches 2 run return run function sanguosha:ddz/hero_offer with storage sanguosha:runtime frame
tellraw @a[tag=sgs.audience] [{text:"[三国杀] ",color:"gold"},{nbt:"data.sgs.name",entity:"@e[type=minecraft:marker,tag=sgs.actor,limit=1]",interpret:true},{text:" 正在选择武将，请稍候。",color:"yellow"}]
data modify storage sanguosha:shuffle pool set from entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.hero_pool
function sanguosha:deck/shuffle
data modify storage sanguosha:runtime frame.choices set value []
execute if data storage sanguosha:shuffle output[0] run data modify storage sanguosha:runtime frame.choices append from storage sanguosha:shuffle output[0]
execute if data storage sanguosha:shuffle output[1] run data modify storage sanguosha:runtime frame.choices append from storage sanguosha:shuffle output[1]
execute if data storage sanguosha:shuffle output[2] run data modify storage sanguosha:runtime frame.choices append from storage sanguosha:shuffle output[2]
execute if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_role matches 1 run function sanguosha:setup/lord_choices
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_heromode matches 1 run data modify storage sanguosha:runtime frame.choices set from entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.hero_pool
data modify storage sanguosha:runtime prompt set from storage sanguosha:runtime frame
data modify storage sanguosha:runtime prompt.actor set from storage sanguosha:runtime frame.actor
data modify storage sanguosha:runtime prompt merge value {"prompt_kind":"hero","prompt_text":{"text":"选择你的武将。身份只向自己展示，主公身份公开。","color":"yellow"},"accept":"sanguosha:setup/hero_chosen","reject":"sanguosha:setup/hero_first"}
function sanguosha:prompt/open
