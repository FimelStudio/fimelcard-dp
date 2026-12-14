scoreboard players set #opposite_gender sgs_ctx 0
execute if data entity @e[type=minecraft:marker,tag=sgs.source,limit=1] data.sgs.hero{gender:"male"} if data entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.hero{gender:"female"} run scoreboard players set #opposite_gender sgs_ctx 1
execute if data entity @e[type=minecraft:marker,tag=sgs.source,limit=1] data.sgs.hero{gender:"female"} if data entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.hero{gender:"male"} run scoreboard players set #opposite_gender sgs_ctx 1
execute unless score #opposite_gender sgs_ctx matches 1 run return 0
data modify storage sanguosha:runtime prompt set from storage sanguosha:runtime frame
data modify storage sanguosha:runtime prompt.actor set from storage sanguosha:runtime frame.target
# 原中文：["雌雄双股剑：弃一张手牌，否则让攻击者摸一张牌。"]
data modify storage sanguosha:runtime prompt merge value {"prompt_kind":"double_sword","prompt_text":{"translate":"fimel_card.game.24.sanguosha.skill.double_sword.text_001","fallback":"雌雄双股剑：弃一张手牌，否则让攻击者摸一张牌。","color":"yellow"},"accept":"sanguosha:combat/double_paid","reject":"sanguosha:combat/double_draw"}
function sanguosha:prompt/open
function sanguosha:combat/weapon_voice {key:"double_sword"}
