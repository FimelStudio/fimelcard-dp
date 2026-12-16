data modify storage sanguosha:runtime prompt set from storage sanguosha:runtime frame
data modify storage sanguosha:runtime prompt.actor set from storage sanguosha:runtime frame.actor
# 原中文：["志继觉醒：选择回复1点体力，或摸两张牌。"]
data modify storage sanguosha:runtime prompt merge value {"prompt_kind":"zhiji","prompt_text":{"translate":"fimel_card.game.24.sanguosha.ext.zhiji_choice.text_001","fallback":"志继觉醒：选择回复1点体力，或摸两张牌。","color":"yellow"},"accept":"sanguosha:ext/zhiji_result","reject":"sanguosha:ext/zhiji_result"}
function sanguosha:prompt/open
