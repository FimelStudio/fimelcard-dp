data modify storage sanguosha:runtime prompt set from storage sanguosha:runtime frame
execute store result storage sanguosha:runtime prompt.actor int 1 run scoreboard players get #holder sgs_ctx
# 原中文：["可以打出无懈可击，或选择不响应。"]
data modify storage sanguosha:runtime prompt merge value {"prompt_kind":"nullification","prompt_text":{"translate":"fimel_card.game.24.sanguosha.trick.ask.text_001","fallback":"可以打出无懈可击，或选择不响应。","color":"yellow"},"accept":"sanguosha:trick/nullify","reject":"sanguosha:trick/pass"}
function sanguosha:trick/describe_nullification with storage sanguosha:runtime prompt
function sanguosha:prompt/open
