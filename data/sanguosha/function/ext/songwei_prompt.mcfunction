data modify storage sanguosha:runtime prompt set from storage sanguosha:runtime frame
data modify storage sanguosha:runtime prompt.actor set from storage sanguosha:runtime frame.actor
# 原中文：["颂威：你的黑色判定牌已生效，是否令主公曹丕摸一张牌？"]
data modify storage sanguosha:runtime prompt merge value {"prompt_kind":"optional","prompt_text":{"translate":"fimel_card.game.24.sanguosha.ext.songwei_prompt.text_001","fallback":"颂威：你的黑色判定牌已生效，是否令主公曹丕摸一张牌？","color":"yellow"},"accept":"sanguosha:ext/songwei_gain","reject":"sanguosha:engine/noop"}
function sanguosha:prompt/open
