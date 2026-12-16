data modify storage sanguosha:runtime prompt set from storage sanguosha:runtime frame
data modify storage sanguosha:runtime prompt.actor set from storage sanguosha:runtime frame.source
# 原中文：["选择这张群体锦囊的结算方向。"]
data modify storage sanguosha:runtime prompt merge value {"prompt_kind":"direction","prompt_text":{"translate":"fimel_card.game.24.sanguosha.trick.mass_direction.text_001","fallback":"选择这张群体锦囊的结算方向。","color":"yellow"},"accept":"sanguosha:trick/direction_chosen","reject":"sanguosha:trick/direction_chosen"}
function sanguosha:prompt/open
