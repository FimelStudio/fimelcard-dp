function sanguosha:prompt/resume with storage sanguosha:runtime frame
data modify storage sanguosha:runtime frame set from entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt
function sanguosha:queue/context with storage sanguosha:runtime frame
function sanguosha:response/count with storage sanguosha:runtime frame
execute if data storage sanguosha:runtime frame{prompt_kind:"jink"} run function sanguosha:ext/leiji_offer
