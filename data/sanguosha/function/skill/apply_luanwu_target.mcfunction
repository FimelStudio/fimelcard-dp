data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.targets[0]
data modify storage sanguosha:runtime frame.source set from storage sanguosha:runtime frame.actor
data modify storage sanguosha:runtime frame.kind set value 1
data modify storage sanguosha:runtime frame.card set value 0
data modify storage sanguosha:runtime frame.materials set value []
data modify storage sanguosha:runtime frame.targets set value []
function sanguosha:queue/context with storage sanguosha:runtime frame
data modify storage sanguosha:runtime prompt set from storage sanguosha:runtime frame
data modify storage sanguosha:runtime prompt.actor set from storage sanguosha:runtime frame.actor
# 原中文：["乱武：请对选中的最近角色使用一张杀，否则失去1点体力。"]
data modify storage sanguosha:runtime prompt merge value {"prompt_kind":"collateral_slash","prompt_text":{"translate":"fimel_card.game.24.sanguosha.skill.apply_luanwu_target.text_001","fallback":"乱武：请对选中的最近角色使用一张杀，否则失去1点体力。","color":"yellow"},"accept":"sanguosha:engine/noop","reject":"sanguosha:ext/luanwu_lose"}
function sanguosha:prompt/open
