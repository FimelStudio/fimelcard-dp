execute if data storage sanguosha:runtime frame{skill:"quhu"} if score @e[type=minecraft:marker,tag=sgs.check_target,limit=1] sgs_hp <= @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_hp run scoreboard players set #selection_ok sgs_ctx 0
execute if data storage sanguosha:runtime frame{skill:"huangtian"} run function sanguosha:ext/check_lord {key:"huangtian",kingdom:"qun"}
execute if data storage sanguosha:runtime frame{skill:"zhiba"} run function sanguosha:ext/check_lord {key:"zhiba",kingdom:"wu"}
execute if data storage sanguosha:runtime frame{skill:"qiangxi"} run function sanguosha:ext/check_reach
execute if data storage sanguosha:runtime frame{skill:"quhu_target"} run function sanguosha:ext/check_quhu_reach
execute if data storage sanguosha:runtime frame{skill:"tiaoxin"} run function sanguosha:ext/check_reverse_reach
execute if data storage sanguosha:runtime frame{skill:"duanliang"} run function sanguosha:ext/check_grain
execute if data storage sanguosha:runtime frame{skill:"shensu_first"} if score @e[type=minecraft:marker,tag=sgs.check_target,limit=1] sgs_hero matches 11 unless data entity @e[type=minecraft:marker,tag=sgs.check_target,limit=1] data.sgs.hand[0] run scoreboard players set #selection_ok sgs_ctx 0
execute if data storage sanguosha:runtime frame{skill:"shensu_second"} if score @e[type=minecraft:marker,tag=sgs.check_target,limit=1] sgs_hero matches 11 unless data entity @e[type=minecraft:marker,tag=sgs.check_target,limit=1] data.sgs.hand[0] run scoreboard players set #selection_ok sgs_ctx 0
execute if data storage sanguosha:runtime frame{skill:"shuangxiong_cast"} if score @e[type=minecraft:marker,tag=sgs.check_target,limit=1] sgs_hero matches 11 unless data entity @e[type=minecraft:marker,tag=sgs.check_target,limit=1] data.sgs.hand[0] run scoreboard players set #selection_ok sgs_ctx 0
execute if data storage sanguosha:runtime frame{skill:"duanliang"} if data entity @e[type=minecraft:marker,tag=sgs.check_target,limit=1] data.sgs.hero.skills[{key:"weimu"}] run scoreboard players set #selection_ok sgs_ctx 0
execute if data storage sanguosha:runtime frame{skill:"lianhuan"} if data entity @e[type=minecraft:marker,tag=sgs.check_target,limit=1] data.sgs.hero.skills[{key:"weimu"}] run scoreboard players set #selection_ok sgs_ctx 0
execute if data storage sanguosha:runtime frame{skill:"luanwu_target"} run function sanguosha:ext/check_nearest
