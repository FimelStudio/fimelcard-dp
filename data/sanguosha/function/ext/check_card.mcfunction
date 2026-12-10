data remove storage sanguosha:runtime ext_card
$data modify storage sanguosha:runtime ext_card set from entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.hand[{id:$(id)}]
$execute unless data storage sanguosha:runtime cost{zone:"hand"} run data modify storage sanguosha:runtime ext_card set from entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.equipment.$(zone)
execute if data storage sanguosha:runtime frame{skill:"qiangxi"} unless data storage sanguosha:runtime ext_card{category:"weapon"} run scoreboard players set #selection_ok sgs_ctx 0
execute if data storage sanguosha:runtime frame{skill:"shensu_second"} if data storage sanguosha:runtime ext_card{category:"basic"} run scoreboard players set #selection_ok sgs_ctx 0
execute if data storage sanguosha:runtime frame{skill:"shensu_second"} if data storage sanguosha:runtime ext_card{category:"trick"} run scoreboard players set #selection_ok sgs_ctx 0
execute if data storage sanguosha:runtime frame{skill:"shensu_second"} if data storage sanguosha:runtime ext_card{category:"delayed"} run scoreboard players set #selection_ok sgs_ctx 0
execute if data storage sanguosha:runtime frame{skill:"tianxiang"} unless data storage sanguosha:runtime ext_card{suit:0} unless data storage sanguosha:runtime ext_card{suit:1} run scoreboard players set #selection_ok sgs_ctx 0
execute if data storage sanguosha:runtime frame{skill:"lianhuan"} unless data storage sanguosha:runtime ext_card{suit:2} run scoreboard players set #selection_ok sgs_ctx 0
execute if data storage sanguosha:runtime frame{skill:"duanliang"} if data storage sanguosha:runtime ext_card{red:1} run scoreboard players set #selection_ok sgs_ctx 0
execute if data storage sanguosha:runtime frame{skill:"duanliang"} if data storage sanguosha:runtime ext_card{category:"trick"} run scoreboard players set #selection_ok sgs_ctx 0
execute if data storage sanguosha:runtime frame{skill:"duanliang"} if data storage sanguosha:runtime ext_card{category:"delayed"} run scoreboard players set #selection_ok sgs_ctx 0
execute if data storage sanguosha:runtime frame{skill:"huangtian"} unless data storage sanguosha:runtime ext_card{key:"jink"} unless data storage sanguosha:runtime ext_card{key:"lightning"} run scoreboard players set #selection_ok sgs_ctx 0
execute if data storage sanguosha:runtime frame{skill:"shuangxiong_cast"} if data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.ext{shuangxiong:0} if data storage sanguosha:runtime ext_card{red:0} run scoreboard players set #selection_ok sgs_ctx 0
execute if data storage sanguosha:runtime frame{skill:"shuangxiong_cast"} if data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.ext{shuangxiong:1} if data storage sanguosha:runtime ext_card{red:1} run scoreboard players set #selection_ok sgs_ctx 0
