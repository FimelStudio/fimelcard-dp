$execute unless data entity @s data.skull.seats.s$(seat).owned[{slot:$(slot)}] run return 0
scoreboard players set #played sk_ctx 1
function skull:discard/remove with storage skull:io action
