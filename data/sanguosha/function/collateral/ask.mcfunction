data modify storage sanguosha:runtime prompt set from storage sanguosha:runtime frame
data modify storage sanguosha:runtime prompt.actor set from storage sanguosha:runtime frame.lender
data modify storage sanguosha:runtime prompt merge value {"prompt_kind":"collateral_slash","prompt_text":{"text":"借刀杀人：向指定目标使用杀，否则把武器交给锦囊使用者。","color":"yellow"},"accept":"sanguosha:collateral/used","reject":"sanguosha:collateral/surrender"}
function sanguosha:prompt/open
