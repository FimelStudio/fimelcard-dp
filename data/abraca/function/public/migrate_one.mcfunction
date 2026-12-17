execute store result storage abraca:public entry.spell int 1 run scoreboard players get @s ab_spell
execute store result storage abraca:public entry.seat int 1 run scoreboard players get @s ab_owner
execute store result storage abraca:public entry.id int 1 run scoreboard players get @s ab_card
data modify entity @e[tag=ab.public_controller,limit=1] data.abraca.played append from storage abraca:public entry
