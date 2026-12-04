$data modify storage magical_athlete:hud racer set from entity @e[tag=ma.current,limit=1] data.magical_athlete.racers[$(index)]
$execute unless data storage magical_athlete:hud racer{owner:$(side)} run return 0
execute if data storage magical_athlete:hud racer{char:-1} run return 0
data modify storage magical_athlete:hud racer.state set value ""
# 原中文：["（绊倒）"]
execute if data storage magical_athlete:hud racer{trip:1} run data modify storage magical_athlete:hud racer.state set value "fimel_card.game.23.magical_athlete.hud.racer_read.value_001"
# 原中文：["（到达）"]
execute if data storage magical_athlete:hud racer{status:1} run data modify storage magical_athlete:hud racer.state set value "fimel_card.game.23.magical_athlete.hud.racer_read.value_002"
# 原中文：["（出局）"]
execute if data storage magical_athlete:hud racer{status:2} run data modify storage magical_athlete:hud racer.state set value "fimel_card.game.23.magical_athlete.hud.racer_read.value_003"
function magical_athlete:hud/racer_name with storage magical_athlete:hud racer
function magical_athlete:hud/racer_text with storage magical_athlete:hud racer
