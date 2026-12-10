data modify storage sanguosha:runtime prompt set from storage sanguosha:runtime frame
data modify storage sanguosha:runtime prompt.actor set from storage sanguosha:runtime frame.actor
data modify storage sanguosha:runtime prompt merge value {"prompt_kind":"optional","prompt_text":{"text":"神速①：是否跳过本回合判定与摸牌阶段，视为使用一张无距离限制的杀？","color":"yellow"},"accept":"sanguosha:skill/shensu_first","reject":"sanguosha:engine/noop"}
function sanguosha:prompt/open
