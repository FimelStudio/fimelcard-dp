data modify storage ito:public pending set value []
$data modify storage ito:public pending append from entity @s data.ito.history[{seat:$(seat)}]
execute unless data storage ito:public pending[0] run return 0
execute store result storage ito:public args.count int 1 run data get storage ito:public pending
$data modify storage ito:public args.seat set value $(seat)
function ito:public/positions with storage ito:public args
function ito:public/loop
