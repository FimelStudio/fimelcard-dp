data modify storage sanguosha:runtime frame.niepan_asked set value true
data modify storage sanguosha:runtime prompt set from storage sanguosha:runtime frame
data modify storage sanguosha:runtime prompt.actor set from storage sanguosha:runtime frame.target
# 原中文：["涅槃：每局一次，是否弃置全部牌、解除连环并翻回正面，摸三张牌并回复至3点体力？"]
data modify storage sanguosha:runtime prompt merge value {"prompt_kind":"optional","prompt_text":{"translate":"fimel_card.game.24.sanguosha.ext.niepan_offer.text_001","fallback":"涅槃：每局一次，是否弃置全部牌、解除连环并翻回正面，摸三张牌并回复至3点体力？","color":"yellow"},"accept":"sanguosha:skill/niepan","reject":"sanguosha:dying/check"}
function sanguosha:prompt/open
