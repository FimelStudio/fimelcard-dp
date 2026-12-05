data modify storage sanguosha:runtime prompt set from storage sanguosha:runtime frame
execute store result storage sanguosha:runtime prompt.actor int 1 run scoreboard players get @s sgs_seat
data modify storage sanguosha:runtime prompt merge value {"prompt_kind":"guicai","prompt_text":{"text":"鬼才：可用一张手牌替换当前判定牌；也可放弃。","color":"light_purple"},"accept":"sanguosha:engine/noop","reject":"sanguosha:engine/noop"}
function sanguosha:prompt/open
