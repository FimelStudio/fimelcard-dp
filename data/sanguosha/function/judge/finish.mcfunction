data modify storage sanguosha:runtime result set from entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.judgment
execute if data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.hero.skills[{key:"hongyan"}] if data storage sanguosha:runtime result{suit:0} run data modify storage sanguosha:runtime result merge value {suit:1,red:1}
data modify storage sanguosha:runtime frame.jcard set from storage sanguosha:runtime result.id
data modify storage sanguosha:runtime frame.jsuit set from storage sanguosha:runtime result.suit
data modify storage sanguosha:runtime frame.jrank set from storage sanguosha:runtime result.rank
data modify storage sanguosha:runtime frame.jred set from storage sanguosha:runtime result.red
function sanguosha:feedback/chat_card with storage sanguosha:runtime result
function sanguosha:feedback/judgment_result
data modify storage sanguosha:runtime saved_judgment set from storage sanguosha:runtime frame
data modify storage sanguosha:runtime frame.fn set from storage sanguosha:runtime frame.continuation
function sanguosha:queue/copy
data modify storage sanguosha:runtime frame set from storage sanguosha:runtime saved_judgment
function sanguosha:ext/songwei_check
execute if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_hero matches 6 unless data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.judgment{id:0} run return run function sanguosha:judge/offer_tiandu with storage sanguosha:runtime frame
function sanguosha:judge/discard
