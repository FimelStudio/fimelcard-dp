execute if data storage sanguosha:runtime frame{pindian_won:1} run return 0
data modify storage sanguosha:runtime frame.actor set from storage sanguosha:runtime frame.pindian_target
function sanguosha:queue/context with storage sanguosha:runtime frame
data modify storage sanguosha:runtime prompt set from storage sanguosha:runtime frame
data modify storage sanguosha:runtime prompt.actor set from storage sanguosha:runtime frame.actor
# 原中文：["制霸：对方未赢，是否获得两张拼点牌？"]
data modify storage sanguosha:runtime prompt merge value {"prompt_kind":"optional","prompt_text":{"translate":"fimel_card.game.24.sanguosha.ext.pindian.zhiba.text_001","fallback":"制霸：对方未赢，是否获得两张拼点牌？","color":"yellow"},"accept":"sanguosha:ext/zhiba_gain","reject":"sanguosha:engine/noop"}
function sanguosha:prompt/open
