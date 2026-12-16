execute store result score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_maxhp run data get entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.hero.hp
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_mode matches 0 if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_role matches 1 run scoreboard players add @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_maxhp 1
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_mode matches 1 if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_count matches 6 if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_leader matches 1 run scoreboard players add @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_maxhp 1
scoreboard players operation @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_hp = @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_maxhp
data modify entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.kingdom set value {key:""}
data modify entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.kingdom.key set from entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.hero.kingdom
scoreboard players set @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_chosen 1
# 原中文：["[三国杀] "," 选择了 "]
tellraw @a[tag=sgs.audience] [{"translate":"fimel_card.game.24.sanguosha.setup.apply_hero.text_001","fallback":"[三国杀] ",color:"gold"},{nbt:"data.sgs.name",entity:"@e[type=minecraft:marker,tag=sgs.actor,limit=1]",interpret:true},{"translate":"fimel_card.game.24.sanguosha.setup.apply_hero.text_002","fallback":" 选择了 ",color:"yellow"},{nbt:"data.sgs.hero.name",entity:"@e[type=minecraft:marker,tag=sgs.actor,limit=1]",interpret:true,color:"white"}]
function sanguosha:system/bump
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_mode matches 2 if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_team matches 1 run scoreboard players add @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_maxhp 1
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_mode matches 2 run scoreboard players operation @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_hp = @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_maxhp
