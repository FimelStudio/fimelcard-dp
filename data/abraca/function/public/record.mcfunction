execute unless data entity @s data.abraca.played run function abraca:public/migrate
# chosen已改为played；迁移时已包含它，避免重载旧局的第一次施法重复。
execute store result storage abraca:public entry.spell int 1 run scoreboard players get @e[tag=ab.chosen,limit=1] ab_spell
execute store result storage abraca:public entry.seat int 1 run scoreboard players get @e[tag=ab.chosen,limit=1] ab_owner
execute store result storage abraca:public entry.id int 1 run scoreboard players get @e[tag=ab.chosen,limit=1] ab_card
function abraca:public/append with storage abraca:public entry
function abraca:public/refresh
