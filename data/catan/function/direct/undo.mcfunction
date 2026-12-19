execute unless score @s ca_edit matches 1 run return run function catan:direct/cancel
execute store result storage catan:ui side int 1 run scoreboard players get @s ca_side
function catan:direct/undo_pop with storage catan:ui
function catan:direct/private
function catan:direct/discard_progress
