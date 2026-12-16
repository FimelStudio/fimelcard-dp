function sanguosha:system/context
function sanguosha:visual/clear
execute as @a[tag=ct.player] if score @s ct_id = #table sgs_ctx run function sanguosha:settings/clear_session
execute as @a[tag=sgs.audience] run function sanguosha:player/clear_state
execute as @e[type=minecraft:marker,tag=sgs.board] run kill @s
data remove entity @s data.sgs
tag @s remove sgs.controller
