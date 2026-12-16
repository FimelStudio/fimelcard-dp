data modify storage sanguosha:runtime prompt set from storage sanguosha:runtime frame
data modify storage sanguosha:runtime prompt.actor set from storage sanguosha:runtime frame.lender
# 原中文：["借刀杀人：向指定目标使用杀，否则把武器交给锦囊使用者。"]
data modify storage sanguosha:runtime prompt merge value {"prompt_kind":"collateral_slash","prompt_text":{"translate":"fimel_card.game.24.sanguosha.collateral.ask.text_001","fallback":"借刀杀人：向指定目标使用杀，否则把武器交给锦囊使用者。","color":"yellow"},"accept":"sanguosha:collateral/used","reject":"sanguosha:collateral/surrender"}
function sanguosha:prompt/open
