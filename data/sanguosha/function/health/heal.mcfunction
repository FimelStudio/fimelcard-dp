execute unless score @s sgs_alive matches 1 run return 0
scoreboard players operation #heal_before sgs_ctx = @s sgs_hp
$scoreboard players add @s sgs_hp $(n)
scoreboard players operation @s sgs_hp < @s sgs_maxhp
execute if score @s sgs_hp matches 1.. run scoreboard players set @s sgs_dying 0
function sanguosha:system/dirty
scoreboard players operation #heal_delta sgs_ctx = @s sgs_hp
scoreboard players operation #heal_delta sgs_ctx -= #heal_before sgs_ctx
function sanguosha:feedback/heal
