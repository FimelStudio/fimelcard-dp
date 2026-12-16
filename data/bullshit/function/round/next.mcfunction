execute unless score @s bw_state matches 4 run return 0
execute unless score @s bw_timer matches ..0 run return 0
scoreboard players set @s bw_state 0
scoreboard players add @s bw_round 1
scoreboard players operation #need bw_ctx = @s ct_joined
execute if score @s bw_round > #need bw_ctx run function bullshit:game/finish
execute if score @s bw_round > #need bw_ctx run return 0
function bullshit:round/begin
