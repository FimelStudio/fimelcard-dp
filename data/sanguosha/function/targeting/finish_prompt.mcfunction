execute if data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt{prompt_kind:"skill_select"} run return run function sanguosha:ui/confirm
# 原中文：["请先Q选择目标，再按F确认。"]
execute unless data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt.targets[0] run return run function sanguosha:feedback/notice {"text":{"translate":"fimel_card.game.24.sanguosha.targeting.finish_prompt.text_001","fallback":"请先%1$s选择目标，再按%2$s确认。","with":[{"keybind":"key.drop"},{"keybind":"key.swapOffhand"}],"color":"yellow"}}
data modify storage sanguosha:ui picked.seat set from entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt.targets[0]
execute if data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt{prompt_kind:"collateral_target"} run return run function sanguosha:ui/collateral_target with storage sanguosha:ui picked
execute if data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt{prompt_kind:"team_unit"} run function sanguosha:team/choose_unit with storage sanguosha:ui picked
