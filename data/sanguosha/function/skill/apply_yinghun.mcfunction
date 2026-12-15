data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.targets[0]
scoreboard players operation #lost_hp sgs_ctx = @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_maxhp
scoreboard players operation #lost_hp sgs_ctx -= @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_hp
execute store result storage sanguosha:runtime frame.amount int 1 run scoreboard players get #lost_hp sgs_ctx
data modify storage sanguosha:runtime prompt set from storage sanguosha:runtime frame
data modify storage sanguosha:runtime prompt.actor set from storage sanguosha:runtime frame.actor
# 原中文：["英魂：选择让目标摸X弃一，或摸一弃X；X为你已损失的体力值。"]
data modify storage sanguosha:runtime prompt merge value {"prompt_kind":"yinghun_mode","prompt_text":{"translate":"fimel_card.game.24.sanguosha.skill.apply_yinghun.text_001","fallback":"英魂：选择让目标摸X弃一，或摸一弃X；X为你已损失的体力值。","color":"yellow"},"accept":"sanguosha:ext/yinghun_mode","reject":"sanguosha:ext/yinghun_mode"}
function sanguosha:prompt/open
function sanguosha:feedback/skill {key:"yinghun"}
