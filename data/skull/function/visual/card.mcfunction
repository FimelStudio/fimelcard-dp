$data modify storage skull:visual card set from entity @s data.skull.seats.s$(seat).visible[$(index)]
$execute if data storage skull:visual card{model:"card:skull/back"} run data modify storage skull:visual card.model set value "card:skull/set$(seat)/back"
$data modify storage skull:visual card merge value {seat:$(seat),x:$(x),y:$(y),z:$(z),yaw:$(yaw)}
function skull:visual/sync_card with storage skull:visual card
