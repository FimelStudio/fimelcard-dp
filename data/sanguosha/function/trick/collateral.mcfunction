data modify storage sanguosha:runtime prompt set from storage sanguosha:runtime frame
data modify storage sanguosha:runtime prompt.actor set from storage sanguosha:runtime frame.source
data modify storage sanguosha:runtime prompt merge value {"prompt_kind":"collateral_target","prompt_text":{"text":"借刀杀人：指定持刀者攻击范围内的第二目标。","color":"yellow"},"accept":"sanguosha:collateral/chosen","reject":"sanguosha:collateral/chosen"}
function sanguosha:prompt/open
