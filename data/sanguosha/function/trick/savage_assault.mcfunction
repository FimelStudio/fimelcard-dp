data modify storage sanguosha:runtime prompt set from storage sanguosha:runtime frame
data modify storage sanguosha:runtime prompt.actor set from storage sanguosha:runtime frame.target
# 原中文：["南蛮入侵：打出一张杀，否则受到1点伤害。"]
data modify storage sanguosha:runtime prompt merge value {"prompt_kind":"slash","prompt_text":{"translate":"fimel_card.game.24.sanguosha.trick.savage_assault.text_001","fallback":"南蛮入侵：打出一张杀，否则受到1点伤害。","color":"yellow"},"accept":"sanguosha:response/avoided","reject":"sanguosha:response/hit"}
function sanguosha:prompt/open
