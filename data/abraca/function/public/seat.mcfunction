data modify storage abraca:public pending set value []
$data modify storage abraca:public pending append from entity @s data.abraca.played[{seat:$(seat)}]
execute unless data storage abraca:public pending[0] run return 0
execute store result storage abraca:public args.count int 1 run data get storage abraca:public pending
$data modify storage abraca:public args.seat set value $(seat)
function abraca:public/positions with storage abraca:public args
function abraca:public/loop
