execute unless data storage ito:public layout run function ito:public/load
scoreboard players operation #pub_table it_ctx = @s ct_id
execute as @e[type=minecraft:item_display,tag=it.visual] if score @s ct_id = #pub_table it_ctx run kill @s
execute store result storage ito:public args.cap int 1 run scoreboard players get @s ct_capacity
function ito:public/seat {seat:0}
function ito:public/seat {seat:1}
function ito:public/seat {seat:2}
function ito:public/seat {seat:3}
function ito:public/seat {seat:4}
execute if score @s ct_capacity matches 8 run function ito:public/seat {seat:5}
execute if score @s ct_capacity matches 8 run function ito:public/seat {seat:6}
execute if score @s ct_capacity matches 8 run function ito:public/seat {seat:7}
execute if score @s ct_capacity matches 8 run function ito:public/seat {seat:8}
