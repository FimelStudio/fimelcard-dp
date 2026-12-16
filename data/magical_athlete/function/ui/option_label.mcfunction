# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["选项 $(target)"]
$data modify storage magical_athlete:ui option.label set value {"translate":"fimel_card.game.23.magical_athlete.ui.option_label.label_001","fallback":"选项 %1$s","with":[{"translate":"$(target)","fallback":"$(target)"}]}
# 原中文：["放弃技能"]
$execute if predicate {condition:"minecraft:value_check",value:$(target),range:-1} run data modify storage magical_athlete:ui option.label set value {"translate":"fimel_card.game.23.magical_athlete.ui.option_label.label_002","fallback":"放弃技能"}
# 原中文：["投骰／开始移动"]
execute if data storage magical_athlete:ui option{kind:"ready"} run data modify storage magical_athlete:ui option.label set value {"translate":"fimel_card.game.23.magical_athlete.ui.option_label.label_003","fallback":"投骰／开始移动"}
# 原中文：["接受骰值"]
execute if data storage magical_athlete:ui option{kind:"reroll",target:0} run data modify storage magical_athlete:ui option.label set value {"translate":"fimel_card.game.23.magical_athlete.ui.option_label.label_004","fallback":"接受骰值"}
# 原中文：["再掷一次"]
execute if data storage magical_athlete:ui option{kind:"reroll",target:1} run data modify storage magical_athlete:ui option.label set value {"translate":"fimel_card.game.23.magical_athlete.ui.option_label.label_005","fallback":"再掷一次"}
# 原中文：["保留骰值"]
execute if data storage magical_athlete:ui option{kind:"alchemist",target:0} run data modify storage magical_athlete:ui option.label set value {"translate":"fimel_card.game.23.magical_athlete.ui.option_label.label_006","fallback":"保留骰值"}
# 原中文：["改为4点"]
execute if data storage magical_athlete:ui option{kind:"alchemist",target:1} run data modify storage magical_athlete:ui option.label set value {"translate":"fimel_card.game.23.magical_athlete.ui.option_label.label_007","fallback":"改为4点"}
# 原中文：["正常前进"]
execute if data storage magical_athlete:ui option{kind:"rocket",target:0} run data modify storage magical_athlete:ui option.label set value {"translate":"fimel_card.game.23.magical_athlete.ui.option_label.label_008","fallback":"正常前进"}
# 原中文：["移动翻倍并绊倒"]
execute if data storage magical_athlete:ui option{kind:"rocket",target:1} run data modify storage magical_athlete:ui option.label set value {"translate":"fimel_card.game.23.magical_athlete.ui.option_label.label_009","fallback":"移动翻倍并绊倒"}
# 原中文：["不加油"]
execute if data storage magical_athlete:ui option{kind:"cheerleader",target:0} run data modify storage magical_athlete:ui option.label set value {"translate":"fimel_card.game.23.magical_athlete.ui.option_label.label_010","fallback":"不加油"}
# 原中文：["加油"]
execute if data storage magical_athlete:ui option{kind:"cheerleader",target:1} run data modify storage magical_athlete:ui option.label set value {"translate":"fimel_card.game.23.magical_athlete.ui.option_label.label_011","fallback":"加油"}
# 原中文：["正常投骰"]
execute if data storage magical_athlete:ui option{kind:"legs",target:0} run data modify storage magical_athlete:ui option.label set value {"translate":"fimel_card.game.23.magical_athlete.ui.option_label.label_012","fallback":"正常投骰"}
# 原中文：["直接前进5格"]
execute if data storage magical_athlete:ui option{kind:"legs",target:1} run data modify storage magical_athlete:ui option.label set value {"translate":"fimel_card.game.23.magical_athlete.ui.option_label.label_013","fallback":"直接前进5格"}
# 原中文：["不预测"]
execute if data storage magical_athlete:ui option{kind:"genius",target:0} run data modify storage magical_athlete:ui option.label set value {"translate":"fimel_card.game.23.magical_athlete.ui.option_label.label_014","fallback":"不预测"}
# 原中文：["不跟随"]
execute if data storage magical_athlete:ui option{kind:"suckerfish",target:0} run data modify storage magical_athlete:ui option.label set value {"translate":"fimel_card.game.23.magical_athlete.ui.option_label.label_015","fallback":"不跟随"}
# 原中文：["跟随移动"]
execute if data storage magical_athlete:ui option{kind:"suckerfish",target:1} run data modify storage magical_athlete:ui option.label set value {"translate":"fimel_card.game.23.magical_athlete.ui.option_label.label_016","fallback":"跟随移动"}
execute if data storage magical_athlete:ui option{kind:"hypnotist"} run function magical_athlete:ui/target_label with storage magical_athlete:ui option
execute if data storage magical_athlete:ui option{kind:"flip"} run function magical_athlete:ui/target_label with storage magical_athlete:ui option
execute if data storage magical_athlete:ui option{kind:"duel"} run function magical_athlete:ui/target_label with storage magical_athlete:ui option
execute if data storage magical_athlete:ui option{kind:"mastermind"} run function magical_athlete:ui/target_label with storage magical_athlete:ui option
execute if data storage magical_athlete:ui option{kind:"copycat"} run function magical_athlete:ui/target_label with storage magical_athlete:ui option
execute if data storage magical_athlete:ui option{kind:"egg"} run function magical_athlete:ui/character_label with storage magical_athlete:ui option
execute if data storage magical_athlete:ui option{kind:"twin"} run function magical_athlete:ui/character_label with storage magical_athlete:ui option
execute if data storage magical_athlete:ui option{kind:"genius"} unless score #option ma_ctx matches 0 run function magical_athlete:ui/guess_label with storage magical_athlete:ui option
execute if data storage magical_athlete:ui option{kind:"thirdwheel"} unless score #option ma_ctx matches -1 run function magical_athlete:ui/space_label with storage magical_athlete:ui option
function magical_athlete:direct/option_finish with storage magical_athlete:ui option
