execute if score #team_build sgs_ctx >= #half sgs_ctx run return 0
data modify storage sanguosha:shuffle pool append value 1
data modify storage sanguosha:shuffle pool append value 2
scoreboard players add #team_build sgs_ctx 1
function sanguosha:setup/team_pool
