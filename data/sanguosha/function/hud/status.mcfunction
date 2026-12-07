data modify storage fimel_title:io text set value {text:"等待行动",color:"yellow",extra:[]}
scoreboard players operation #active_seat sgs_ctx = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_turn
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_wait matches 1 run scoreboard players operation #active_seat sgs_ctx = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_need
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_seat = #active_seat sgs_ctx run data modify storage fimel_title:io text.extra append from entity @s data.sgs.name
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_phase matches 4 run data modify storage fimel_title:io text.text set value "出牌阶段 · "
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_phase matches 5 run data modify storage fimel_title:io text.text set value "弃牌阶段：Q弃牌／第9格窗口弃牌 · "
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_wait matches 1 run data modify storage fimel_title:io text.text set value "等待响应／选择 · "
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_phase matches 0 if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_wait matches 1 run data modify storage fimel_title:io text.text set value "等待选将 · "
scoreboard players operation #aim_seat sgs_ctx = @s sgs_aim
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_wait matches 0 if score @s sgs_seat = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_turn if score #aim_seat sgs_ctx matches 1.. run function sanguosha:hud/aim
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{sanguosha:{head:1b}}] run function sanguosha:hud/held_head
function sanguosha:hud/center
