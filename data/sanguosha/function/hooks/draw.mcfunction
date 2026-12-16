execute if data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.hero.skills[{key:"shuangxiong"}] run return run function sanguosha:ext/draw_choice {skill:"shuangxiong"}
execute if data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.hero.skills[{key:"zaiqi"}] if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_hp < @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_maxhp run return run function sanguosha:ext/draw_choice {skill:"zaiqi"}
execute if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_hero matches 4 run return run function sanguosha:ext/draw_choice {skill:"tuxi"}
execute if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_hero matches 5 run return run function sanguosha:ext/draw_choice {skill:"luoyi"}
execute if data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.hero.skills[{key:"yingzi"}] run return run function sanguosha:ext/draw_choice {skill:"yingzi"}
function sanguosha:turn/draw_normal
