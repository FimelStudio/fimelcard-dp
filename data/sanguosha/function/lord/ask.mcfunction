data modify storage sanguosha:runtime prompt set from storage sanguosha:runtime frame
execute store result storage sanguosha:runtime prompt.actor int 1 run scoreboard players get #helper sgs_ctx
data modify storage sanguosha:runtime prompt.prompt_kind set from storage sanguosha:runtime frame.help_kind
data modify storage sanguosha:runtime prompt.need set value 1
data modify storage sanguosha:runtime prompt.ignore_armor set value 0
data remove storage sanguosha:runtime prompt.diagram_used
data remove storage sanguosha:runtime prompt.lord_used
data modify storage sanguosha:runtime prompt.accept set value "sanguosha:lord/helped"
data modify storage sanguosha:runtime prompt.reject set value "sanguosha:lord/advance"
# 原中文：["主公请求帮助：打出对应的杀或闪，也可放弃。"]
data modify storage sanguosha:runtime prompt.prompt_text set value {"translate":"fimel_card.game.24.sanguosha.lord.ask.text_001","fallback":"主公请求帮助：打出对应的杀或闪，也可放弃。",color:"gold"}
function sanguosha:prompt/open
