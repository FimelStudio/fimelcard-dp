data modify storage sanguosha:runtime prompt set from storage sanguosha:runtime frame
data modify storage sanguosha:runtime prompt.actor set from storage sanguosha:runtime frame.actor
data modify storage sanguosha:runtime prompt merge value {"prompt_kind":"optional","prompt_text":{"text":"颂威：你的黑色判定牌已生效，是否令主公曹丕摸一张牌？","color":"yellow"},"accept":"sanguosha:ext/songwei_gain","reject":"sanguosha:engine/noop"}
function sanguosha:prompt/open
