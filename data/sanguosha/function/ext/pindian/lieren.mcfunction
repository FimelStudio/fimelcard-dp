execute unless data storage sanguosha:runtime frame{pindian_won:1} run return 0
data modify storage sanguosha:runtime frame.kind set value 9
data modify storage sanguosha:runtime frame.flags set value 1
data modify storage sanguosha:runtime prompt set from storage sanguosha:runtime frame
data modify storage sanguosha:runtime prompt.actor set from storage sanguosha:runtime frame.actor
# 原中文：["烈刃：获得对方一张手牌或装备。"]
data modify storage sanguosha:runtime prompt merge value {"prompt_kind":"zone","prompt_text":{"translate":"fimel_card.game.24.sanguosha.ext.pindian.lieren.text_001","fallback":"烈刃：获得对方一张手牌或装备。","color":"yellow"},"accept":"sanguosha:response/zone","reject":"sanguosha:engine/noop"}
function sanguosha:prompt/open
