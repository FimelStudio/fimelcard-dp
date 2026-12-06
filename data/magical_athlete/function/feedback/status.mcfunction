# 原中文：["你的技能待回应：手持选项按Q一次，或右键目标"]
execute if score @s ma_side = @e[tag=ma.current,limit=1] ma_pending run function cardtable:i18n/clear_content {"source":"storage","target":"fimel_title:io","path":"text"}
execute if score @s ma_side = @e[tag=ma.current,limit=1] ma_pending run data modify storage fimel_title:io text merge value {"translate":"fimel_card.game.23.magical_athlete.feedback.status.text_001","fallback":"你的技能待回应：手持选项按%1$s一次，或%2$s目标","with":[{"keybind":"key.drop"},{"keybind":"key.use"}]}
# 原中文：["轮到你了：手持骰子按Q开始行动"]
execute if score @s ma_side = @e[tag=ma.current,limit=1] ma_pending if data entity @e[tag=ma.current,limit=1] data.magical_athlete.pending{kind:"ready"} run function cardtable:i18n/clear_content {"source":"storage","target":"fimel_title:io","path":"text"}
execute if score @s ma_side = @e[tag=ma.current,limit=1] ma_pending if data entity @e[tag=ma.current,limit=1] data.magical_athlete.pending{kind:"ready"} run data modify storage fimel_title:io text merge value {"translate":"fimel_card.game.23.magical_athlete.feedback.status.text_002","fallback":"轮到你了：手持骰子按%1$s开始行动","with":[{"keybind":"key.drop"}]}
# 原中文：["选择传送格：右键金色提示点两次，或选跳过"]
execute if score @s ma_side = @e[tag=ma.current,limit=1] ma_pending if data entity @e[tag=ma.current,limit=1] data.magical_athlete.pending{kind:"thirdwheel"} run function cardtable:i18n/clear_content {"source":"storage","target":"fimel_title:io","path":"text"}
execute if score @s ma_side = @e[tag=ma.current,limit=1] ma_pending if data entity @e[tag=ma.current,limit=1] data.magical_athlete.pending{kind:"thirdwheel"} run data modify storage fimel_title:io text merge value {"translate":"fimel_card.game.23.magical_athlete.feedback.status.text_003","fallback":"选择传送格：%1$s金色提示点两次，或选跳过","with":[{"keybind":"key.use"}]}
