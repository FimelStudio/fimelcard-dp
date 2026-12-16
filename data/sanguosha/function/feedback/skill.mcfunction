$data modify storage sanguosha:runtime announced_skill set from storage sanguosha:catalog skills[{key:"$(key)"}]
function sanguosha:feedback/chat_skill with storage sanguosha:runtime announced_skill
# 原中文：["[三国杀] "," 发动 "]
tellraw @a[tag=sgs.audience] [{"translate":"fimel_card.game.24.sanguosha.feedback.skill.text_001","fallback":"[三国杀] ",color:"gold"},{nbt:"data.sgs.name",entity:"@e[type=minecraft:marker,tag=sgs.actor,limit=1]",interpret:true},{"translate":"fimel_card.game.24.sanguosha.feedback.skill.text_002","fallback":" 发动 ",color:"light_purple"},{nbt:"chat_skill",storage:"sanguosha:runtime",interpret:true}]
$function sanguosha:audio/skill_$(key)
execute if entity @e[type=minecraft:marker,tag=sgs.target,limit=1] run function sanguosha:feedback/skill_target
