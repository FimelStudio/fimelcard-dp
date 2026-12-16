execute unless score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_alive matches 1 run return 0
data modify storage sanguosha:runtime prompt set from storage sanguosha:runtime frame
$data modify storage sanguosha:runtime prompt.accept set value "sanguosha:skill/$(skill)"
data modify storage sanguosha:runtime prompt.reject set from storage sanguosha:runtime frame.continuation
data modify storage sanguosha:runtime prompt.prompt_kind set value "optional"
# 原中文：["装备能力"]
data modify storage sanguosha:runtime skill_info set value {name:{"translate":"fimel_card.game.24.sanguosha.skill.offer.name_001","fallback":"装备能力"}}
$execute if data storage sanguosha:catalog card_types[{key:"$(skill)"}] run data modify storage sanguosha:runtime skill_info set from storage sanguosha:catalog card_types[{key:"$(skill)"}]
$execute if data storage sanguosha:catalog skills[{key:"$(skill)"}] run data modify storage sanguosha:runtime skill_info set from storage sanguosha:catalog skills[{key:"$(skill)"}]
# 原中文：["是否发动技能："]
data modify storage sanguosha:runtime prompt.prompt_text set value {"translate":"fimel_card.game.24.sanguosha.skill.offer.text_001","fallback":"是否发动技能：",color:"light_purple",extra:[]}
data modify storage sanguosha:runtime prompt.prompt_text.extra append value {text:""}
data modify storage cardtable:i18n value set from storage sanguosha:runtime skill_info.name
function sanguosha:i18n/coerce
function cardtable:i18n/clear_content {"source":"storage","target":"sanguosha:runtime","path":"prompt.prompt_text.extra[-1]"}
data modify storage sanguosha:runtime prompt.prompt_text.extra[-1] merge from storage cardtable:i18n component
function sanguosha:prompt/open
