$scoreboard players set #move_from ma_ctx $(from)
$scoreboard players set #move_to ma_ctx $(to)
scoreboard players operation #move_steps ma_ctx = #move_to ma_ctx
scoreboard players operation #move_steps ma_ctx -= #move_from ma_ctx
# 原中文：["原地停留"]
data modify storage magical_athlete:feedback event.direction set value "fimel_card.game.23.magical_athlete.feedback.move.value_001"
# 原中文：["前进"]
execute if score #move_steps ma_ctx matches 1.. run data modify storage magical_athlete:feedback event.direction set value "fimel_card.game.23.magical_athlete.feedback.move.value_002"
# 原中文：["后退"]
execute if score #move_steps ma_ctx matches ..-1 run data modify storage magical_athlete:feedback event.direction set value "fimel_card.game.23.magical_athlete.feedback.move.value_003"
function magical_athlete:feedback/move_message with storage magical_athlete:feedback event
