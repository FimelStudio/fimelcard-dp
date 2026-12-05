execute unless data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.market[0] run return 0
data modify storage sanguosha:runtime prompt set from storage sanguosha:runtime frame
data modify storage sanguosha:runtime prompt.actor set from storage sanguosha:runtime frame.target
data modify storage sanguosha:runtime prompt merge value {"prompt_kind":"grace","prompt_text":{"text":"五谷丰登：从亮出的牌中选择一张获得。","color":"yellow"},"accept":"sanguosha:grace/chosen","reject":"sanguosha:grace/first"}
function sanguosha:prompt/open
