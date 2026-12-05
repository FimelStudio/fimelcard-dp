scoreboard players set @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_face 0
tellraw @a[tag=sgs.audience] [{"text":"[三国杀] ","color":"gold"},{"nbt":"data.sgs.name","entity":"@e[type=minecraft:marker,tag=sgs.actor,limit=1]","interpret":true},{"text":"翻回正面，跳过本回合。","color":"yellow"}]
$function sanguosha:queue/push {"event":{"fn":"sanguosha:turn/next","actor":$(actor)}}
