execute unless data entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.ext{hunzi:1b} run return run function sanguosha:ext/pindian/start
data modify storage sanguosha:runtime frame.challenger set from storage sanguosha:runtime frame.actor
data modify storage sanguosha:runtime frame.actor set from storage sanguosha:runtime frame.target
function sanguosha:queue/context with storage sanguosha:runtime frame
data modify storage sanguosha:runtime prompt set from storage sanguosha:runtime frame
data modify storage sanguosha:runtime prompt.actor set from storage sanguosha:runtime frame.actor
# 原中文：["制霸：你已经魂姿觉醒，是否接受这次拼点？"]
data modify storage sanguosha:runtime prompt merge value {"prompt_kind":"optional","prompt_text":{"translate":"fimel_card.game.24.sanguosha.ext.zhiba_request.text_001","fallback":"制霸：你已经魂姿觉醒，是否接受这次拼点？","color":"yellow"},"accept":"sanguosha:ext/zhiba_accepted","reject":"sanguosha:engine/noop"}
function sanguosha:prompt/open
