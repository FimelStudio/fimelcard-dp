data modify storage sanguosha:runtime frame.kind set value 8
data modify storage sanguosha:runtime frame.flags set value 1
function sanguosha:feedback/skill {key:"mengjin"}
data modify storage sanguosha:runtime prompt set from storage sanguosha:runtime frame
data modify storage sanguosha:runtime prompt.actor set from storage sanguosha:runtime frame.actor
# 原中文：["猛进：弃置目标的一张手牌或装备。"]
data modify storage sanguosha:runtime prompt merge value {"prompt_kind":"zone","prompt_text":{"translate":"fimel_card.game.24.sanguosha.skill.mengjin.text_001","fallback":"猛进：弃置目标的一张手牌或装备。","color":"yellow"},"accept":"sanguosha:response/zone","reject":"sanguosha:engine/noop"}
function sanguosha:prompt/open
