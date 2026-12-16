execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_mode matches 2 run return run function sanguosha:ddz/role
# 原中文：["身份尚未公开。其他玩家阵亡后才会亮出身份。"]
data modify storage sanguosha:visual role set value {model:"roles/unknown",description:{"translate":"fimel_card.game.24.sanguosha.inspect.role.text_001","fallback":"身份尚未公开。其他玩家阵亡后才会亮出身份。",color:"gray"}}
scoreboard players set #show_role sgs_ctx 0
execute if score @s sgs_seat = @e[type=minecraft:marker,tag=sgs.inspect_target,limit=1] sgs_seat run scoreboard players set #show_role sgs_ctx 1
execute if score @e[type=minecraft:marker,tag=sgs.inspect_target,limit=1] sgs_role matches 1 run scoreboard players set #show_role sgs_ctx 1
execute if score @e[type=minecraft:marker,tag=sgs.inspect_target,limit=1] sgs_alive matches 0 run scoreboard players set #show_role sgs_ctx 1
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_state matches 3 run scoreboard players set #show_role sgs_ctx 1
# 原中文：["主公\n\n与忠臣一起消灭所有反贼和内奸。主公阵亡通常使反贼获胜。"]
execute if score #show_role sgs_ctx matches 1 if score @e[type=minecraft:marker,tag=sgs.inspect_target,limit=1] sgs_role matches 1 run data modify storage sanguosha:visual role set value {"model":"roles/lord","description":{"translate":"fimel_card.game.24.sanguosha.inspect.role.text_002","fallback":"主公\n\n与忠臣一起消灭所有反贼和内奸。主公阵亡通常使反贼获胜。","color":"gold"}}
# 原中文：["忠臣\n\n保护主公，消灭所有反贼和内奸。"]
execute if score #show_role sgs_ctx matches 1 if score @e[type=minecraft:marker,tag=sgs.inspect_target,limit=1] sgs_role matches 2 run data modify storage sanguosha:visual role set value {"model":"roles/loyalist","description":{"translate":"fimel_card.game.24.sanguosha.inspect.role.text_003","fallback":"忠臣\n\n保护主公，消灭所有反贼和内奸。","color":"yellow"}}
# 原中文：["反贼\n\n消灭主公即可获胜；内奸独自与主公决胜的特殊情形除外。"]
execute if score #show_role sgs_ctx matches 1 if score @e[type=minecraft:marker,tag=sgs.inspect_target,limit=1] sgs_role matches 3 run data modify storage sanguosha:visual role set value {"model":"roles/rebel","description":{"translate":"fimel_card.game.24.sanguosha.inspect.role.text_004","fallback":"反贼\n\n消灭主公即可获胜；内奸独自与主公决胜的特殊情形除外。","color":"red"}}
# 原中文：["内奸\n\n先消灭除主公以外所有人，再击杀主公，成为唯一存活者。"]
execute if score #show_role sgs_ctx matches 1 if score @e[type=minecraft:marker,tag=sgs.inspect_target,limit=1] sgs_role matches 4 run data modify storage sanguosha:visual role set value {"model":"roles/renegade","description":{"translate":"fimel_card.game.24.sanguosha.inspect.role.text_005","fallback":"内奸\n\n先消灭除主公以外所有人，再击杀主公，成为唯一存活者。","color":"light_purple"}}
# 原中文：["团战：红蓝两队身份公开。六人局主帅阵亡即本队失败；其他团战消灭对方全队获胜。"]
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_mode matches 1 run data modify storage sanguosha:visual role.description set value {"translate":"fimel_card.game.24.sanguosha.inspect.role.text_006","fallback":"团战：红蓝两队身份公开。六人局主帅阵亡即本队失败；其他团战消灭对方全队获胜。",color:"gold"}
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_mode matches 1 if score @e[type=minecraft:marker,tag=sgs.inspect_target,limit=1] sgs_team matches 1 run data modify storage sanguosha:visual role.model set value "roles/red"
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_mode matches 1 if score @e[type=minecraft:marker,tag=sgs.inspect_target,limit=1] sgs_team matches 2 run data modify storage sanguosha:visual role.model set value "roles/blue"
function sanguosha:inspect/image with storage sanguosha:visual role
function sanguosha:ui/show with storage sanguosha:ui dialog
