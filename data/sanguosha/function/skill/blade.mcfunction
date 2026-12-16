data modify storage sanguosha:runtime prompt set from storage sanguosha:runtime frame
data modify storage sanguosha:runtime prompt.actor set from storage sanguosha:runtime frame.source
# 原中文：["青龙偃月刀：可向同一目标再使用一张杀，不计出牌阶段次数。"]
data modify storage sanguosha:runtime prompt merge value {"prompt_kind":"blade_slash","prompt_text":{"translate":"fimel_card.game.24.sanguosha.skill.blade.text_001","fallback":"青龙偃月刀：可向同一目标再使用一张杀，不计出牌阶段次数。","color":"yellow"},"accept":"sanguosha:engine/noop","reject":"sanguosha:engine/noop"}
function sanguosha:prompt/open
function sanguosha:combat/weapon_voice {key:"blade"}
