# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
scoreboard players set #option sgs_ctx 0
data modify storage sanguosha:ui zone_name set value "judge"
data modify storage sanguosha:ui zone_cards set from entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.judges
# 原中文：["你的判定区"]
function sanguosha:ui/zone_row {name:{"translate":"fimel_card.game.24.sanguosha.ui.prompt_ddz_feiyang_judge.name_001","fallback":"你的判定区"}}
# 原中文：["放弃飞扬"]
function sanguosha:ui/button {"label":{"translate":"fimel_card.game.24.sanguosha.ui.prompt_ddz_feiyang_judge.text_001","fallback":"放弃飞扬","color":"white"},"code":13}
