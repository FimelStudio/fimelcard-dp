data modify storage sanguosha:runtime prompt set from storage sanguosha:runtime frame
execute store result storage sanguosha:runtime prompt.actor int 1 run scoreboard players get #rescuer sgs_ctx
data modify storage sanguosha:runtime prompt merge value {"prompt_kind":"rescue","prompt_text":{"text":"有人濒死：使用桃救援；若是自己濒死也可用酒。可以放弃本次救援。","color":"red"},"accept":"sanguosha:dying/healed","reject":"sanguosha:dying/advance"}
function sanguosha:prompt/open
