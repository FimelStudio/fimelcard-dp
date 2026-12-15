scoreboard players set @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_face 0
# 原中文：["[三国杀] ","翻回正面，跳过本回合。"]
tellraw @a[tag=sgs.audience] [{"translate":"fimel_card.game.24.sanguosha.turn.turned.text_001","fallback":"[三国杀] ","color":"gold"},{"nbt":"data.sgs.name","entity":"@e[type=minecraft:marker,tag=sgs.actor,limit=1]","interpret":true},{"translate":"fimel_card.game.24.sanguosha.turn.turned.text_002","fallback":"翻回正面，跳过本回合。","color":"yellow"}]
$function sanguosha:queue/push {"event":{"fn":"sanguosha:turn/next","actor":$(actor)}}
