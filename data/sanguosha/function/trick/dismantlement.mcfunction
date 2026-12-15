data modify storage sanguosha:runtime prompt set from storage sanguosha:runtime frame
data modify storage sanguosha:runtime prompt.actor set from storage sanguosha:runtime frame.source
# 原中文：["选择目标手牌、装备区或判定区的一张牌。"]
data modify storage sanguosha:runtime prompt merge value {"prompt_kind":"zone","prompt_text":{"translate":"fimel_card.game.24.sanguosha.trick.dismantlement.text_001","fallback":"选择目标手牌、装备区或判定区的一张牌。","color":"yellow"},"accept":"sanguosha:response/zone","reject":"sanguosha:response/zone"}
function sanguosha:prompt/open
