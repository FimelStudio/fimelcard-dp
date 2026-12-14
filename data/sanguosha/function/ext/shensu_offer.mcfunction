data modify storage sanguosha:runtime frame.skill set value "shensu"
execute if data storage sanguosha:runtime frame{stage:1} run return run function sanguosha:ext/shensu_offer_first
data modify storage sanguosha:runtime prompt set from storage sanguosha:runtime frame
data modify storage sanguosha:runtime prompt.actor set from storage sanguosha:runtime frame.actor
# 原中文：["神速②：是否弃一张装备牌并跳过出牌阶段，视为使用一张无距离限制的杀？"]
data modify storage sanguosha:runtime prompt merge value {"prompt_kind":"optional","prompt_text":{"translate":"fimel_card.game.24.sanguosha.ext.shensu_offer.text_001","fallback":"神速②：是否弃一张装备牌并跳过出牌阶段，视为使用一张无距离限制的杀？","color":"yellow"},"accept":"sanguosha:skill/shensu_second","reject":"sanguosha:ext/normal_play"}
function sanguosha:prompt/open
