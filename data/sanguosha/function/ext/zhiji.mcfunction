data modify entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.ext.zhiji set value 1b
scoreboard players remove @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_maxhp 1
scoreboard players operation @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_hp < @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_maxhp
data modify entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.hero.skills append from storage sanguosha:catalog skills[{key:"guanxing"}]
function sanguosha:feedback/skill {key:"zhiji"}
data modify storage sanguosha:runtime offered set from storage sanguosha:runtime frame
data modify storage sanguosha:runtime offered.fn set value "sanguosha:ext/zhiji_choice"
data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.queue prepend from storage sanguosha:runtime offered
function sanguosha:system/bump
