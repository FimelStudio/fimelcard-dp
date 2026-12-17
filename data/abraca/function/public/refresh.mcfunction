execute unless data storage abraca:public layout run function abraca:public/load
scoreboard players operation #pub_table ab_ctx = @s ab_id
execute as @e[type=minecraft:item_display,tag=ab.public_card] if score @s ab_id = #pub_table ab_ctx run kill @s
execute unless data entity @s data.abraca.played run function abraca:public/migrate
execute store result storage abraca:public args.cap int 1 run scoreboard players get @s ct_capacity
function abraca:public/seat {seat:0}
function abraca:public/seat {seat:1}
function abraca:public/seat {seat:2}
function abraca:public/seat {seat:3}
function abraca:public/seat {seat:4}
execute if score @s ct_capacity matches 8 run function abraca:public/seat {seat:5}
execute if score @s ct_capacity matches 8 run function abraca:public/seat {seat:6}
execute if score @s ct_capacity matches 8 run function abraca:public/seat {seat:7}
execute if score @s ct_capacity matches 8 run function abraca:public/seat {seat:8}
