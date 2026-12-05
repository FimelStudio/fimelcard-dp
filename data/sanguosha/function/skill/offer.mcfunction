execute unless score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_alive matches 1 run return 0
data modify storage sanguosha:runtime prompt set from storage sanguosha:runtime frame
$data modify storage sanguosha:runtime prompt.accept set value "sanguosha:skill/$(skill)"
data modify storage sanguosha:runtime prompt.reject set from storage sanguosha:runtime frame.continuation
data modify storage sanguosha:runtime prompt.prompt_kind set value "optional"
data modify storage sanguosha:runtime skill_info set value {name:"装备能力"}
$execute if data storage sanguosha:catalog card_types[{key:"$(skill)"}] run data modify storage sanguosha:runtime skill_info set from storage sanguosha:catalog card_types[{key:"$(skill)"}]
$execute if data storage sanguosha:catalog skills[{key:"$(skill)"}] run data modify storage sanguosha:runtime skill_info set from storage sanguosha:catalog skills[{key:"$(skill)"}]
data modify storage sanguosha:runtime prompt.prompt_text set value {text:"是否发动技能：",color:"light_purple",extra:[]}
data modify storage sanguosha:runtime prompt.prompt_text.extra append value {text:""}
data modify storage sanguosha:runtime prompt.prompt_text.extra[-1].text set from storage sanguosha:runtime skill_info.name
function sanguosha:prompt/open
