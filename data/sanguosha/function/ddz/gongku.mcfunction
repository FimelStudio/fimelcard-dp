execute unless score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_alive matches 1 run return 0
data modify storage sanguosha:runtime prompt set from storage sanguosha:runtime frame
data modify storage sanguosha:runtime prompt.actor set from storage sanguosha:runtime frame.actor
# 原中文：["农民队友阵亡：选择回复1点体力或摸两张牌。满体力时只能摸牌。"]
data modify storage sanguosha:runtime prompt merge value {"prompt_kind":"ddz_gongku","prompt_text":{"translate":"fimel_card.game.24.sanguosha.ddz.gongku.text_001","fallback":"农民队友阵亡：选择回复1点体力或摸两张牌。满体力时只能摸牌。","color":"yellow"},"accept":"sanguosha:ddz/gongku_accept","reject":"sanguosha:ddz/gongku_draw"}
function sanguosha:prompt/open
