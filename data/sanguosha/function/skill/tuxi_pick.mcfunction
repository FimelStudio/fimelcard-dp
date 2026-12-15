execute unless data entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.hand[0] run return 0
data modify storage sanguosha:runtime frame.flags set value 2
data modify storage sanguosha:runtime frame.kind set value 9
data modify storage sanguosha:runtime prompt set from storage sanguosha:runtime frame
data modify storage sanguosha:runtime prompt.actor set from storage sanguosha:runtime frame.actor
# 原中文：["突袭：选择对方的一张手牌牌背。"]
data modify storage sanguosha:runtime prompt merge value {"prompt_kind":"zone","prompt_text":{"translate":"fimel_card.game.24.sanguosha.skill.tuxi_pick.text_001","fallback":"突袭：选择对方的一张手牌牌背。","color":"yellow"},"accept":"sanguosha:response/zone","reject":"sanguosha:engine/noop"}
function sanguosha:prompt/open
