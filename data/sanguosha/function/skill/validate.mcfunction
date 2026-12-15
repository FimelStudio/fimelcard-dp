scoreboard players set #selection_ok sgs_ctx 1
execute store result score #cost_count sgs_ctx run data get storage sanguosha:runtime frame.selected
execute store result score #target_count sgs_ctx run data get storage sanguosha:runtime frame.targets
function sanguosha:skill/check_counts with storage sanguosha:runtime frame.spec
data modify storage sanguosha:runtime check_cards set from storage sanguosha:runtime frame.selected
data modify storage sanguosha:runtime seen_cards set value []
function sanguosha:skill/check_card_loop
data modify storage sanguosha:runtime check_targets set from storage sanguosha:runtime frame.targets
data modify storage sanguosha:runtime seen_targets set value []
function sanguosha:skill/check_target_loop
# 原中文：["所选牌数、牌区或目标不符合技能要求；没有扣牌。请核对说明后重新选择。"]
execute unless score #selection_ok sgs_ctx matches 1 as @a[tag=sgs.operator,limit=1] run function sanguosha:feedback/notice {"text":{"translate":"fimel_card.game.24.sanguosha.skill.validate.text_001","fallback":"所选牌数、牌区或目标不符合技能要求；没有扣牌。请核对说明后重新选择。","color":"red"}}
function sanguosha:ext/check_selection with storage sanguosha:runtime frame
