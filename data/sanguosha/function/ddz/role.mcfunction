# 原中文：["斗地主 · 身份介绍"]
data modify storage sanguosha:ui dialog.title set value {"translate":"fimel_card.game.24.sanguosha.ddz.role.text_001","fallback":"斗地主 · 身份介绍",color:"gold"}
execute if score @e[type=minecraft:marker,tag=sgs.inspect_target,limit=1] sgs_team matches 2 run function sanguosha:ddz/panel_farmer
execute if score @e[type=minecraft:marker,tag=sgs.inspect_target,limit=1] sgs_team matches 1 if score @s sgs_seat = @e[type=minecraft:marker,tag=sgs.inspect_target,limit=1] sgs_seat if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_alive matches 1 run function sanguosha:ddz/role_own
execute if score @e[type=minecraft:marker,tag=sgs.inspect_target,limit=1] sgs_team matches 1 unless score @s sgs_seat = @e[type=minecraft:marker,tag=sgs.inspect_target,limit=1] sgs_seat run function sanguosha:ddz/panel_landlord
execute if score @e[type=minecraft:marker,tag=sgs.inspect_target,limit=1] sgs_team matches 1 if score @s sgs_seat = @e[type=minecraft:marker,tag=sgs.inspect_target,limit=1] sgs_seat unless score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_alive matches 1 run function sanguosha:ddz/panel_landlord
function sanguosha:ui/show with storage sanguosha:ui dialog
