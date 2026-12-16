data modify storage sanguosha:runtime prompt set from storage sanguosha:runtime frame
execute store result storage sanguosha:runtime prompt.actor int 1 run scoreboard players get #rescuer sgs_ctx
# 原中文：["有人濒死：使用桃救援；若是自己濒死也可用酒。可以放弃本次救援。"]
data modify storage sanguosha:runtime prompt merge value {"prompt_kind":"rescue","prompt_text":{"translate":"fimel_card.game.24.sanguosha.dying.ask.text_001","fallback":"有人濒死：使用桃救援；若是自己濒死也可用酒。可以放弃本次救援。","color":"red"},"accept":"sanguosha:dying/healed","reject":"sanguosha:dying/advance"}
function sanguosha:prompt/open
