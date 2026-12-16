data modify storage sanguosha:runtime prompt set from storage sanguosha:runtime frame
data modify storage sanguosha:runtime prompt.actor set from storage sanguosha:runtime frame.actor
# 原中文：["天妒：是否获得刚刚生效的判定牌？"]
data modify storage sanguosha:runtime prompt merge value {"prompt_kind":"optional","prompt_text":{"translate":"fimel_card.game.24.sanguosha.judge.offer_tiandu.text_001","fallback":"天妒：是否获得刚刚生效的判定牌？","color":"yellow"},"accept":"sanguosha:judge/gain","reject":"sanguosha:judge/discard"}
function sanguosha:prompt/open
