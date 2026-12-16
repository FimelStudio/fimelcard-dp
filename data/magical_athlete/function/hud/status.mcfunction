# 原中文：["等待其他玩家行动"]
data modify storage fimel_title:io text set value {"translate":"fimel_card.game.23.magical_athlete.hud.status.text_001","fallback":"等待其他玩家行动","color":"yellow","bold":false}
# 原中文：["招募：右键角色选择／确认，左键取消"]
execute if entity @e[tag=ma.current,scores={ma_state=1},limit=1] run data modify storage fimel_title:io text set value {"translate":"fimel_card.game.23.magical_athlete.hud.status.text_002","fallback":"招募：%1$s角色选择／确认，%2$s取消","with":[{"keybind":"key.use"},{"keybind":"key.attack"}],"color":"yellow","bold":false}
# 原中文：["秘密出场：角色按Q选中，再按Q确认"]
execute if entity @e[tag=ma.current,scores={ma_state=2},limit=1] run data modify storage fimel_title:io text set value {"translate":"fimel_card.game.23.magical_athlete.hud.status.text_003","fallback":"秘密出场：角色按%1$s选中，再按%1$s确认","with":[{"keybind":"key.drop"}],"color":"yellow","bold":false}
# 原中文：["行动：骰子按Q；技能选项按Q或右键目标"]
execute if entity @e[tag=ma.current,scores={ma_state=3},limit=1] run data modify storage fimel_title:io text set value {"translate":"fimel_card.game.23.magical_athlete.hud.status.text_004","fallback":"行动：骰子按%1$s；技能选项按%1$s或%2$s目标","with":[{"keybind":"key.drop"},{"keybind":"key.use"}],"color":"yellow","bold":false}
# 原中文：["本场已结算，即将进入下一场"]
execute if entity @e[tag=ma.current,scores={ma_state=4},limit=1] run data modify storage fimel_title:io text set value {"translate":"fimel_card.game.23.magical_athlete.hud.status.text_005","fallback":"本场已结算，即将进入下一场","color":"yellow","bold":false}
# 原中文：["四场比赛结束"]
execute if entity @e[tag=ma.current,scores={ma_state=5},limit=1] run data modify storage fimel_title:io text set value {"translate":"fimel_card.game.23.magical_athlete.hud.status.text_006","fallback":"四场比赛结束","color":"yellow","bold":false}
function magical_athlete:hud/status_turn with entity @e[tag=ma.current,limit=1] data.magical_athlete
# 原中文：[" · 待回应："]
execute if entity @e[tag=ma.current,scores={ma_pending=1},limit=1] run data modify storage fimel_title:io text.extra append value {"translate":"fimel_card.game.23.magical_athlete.hud.status.text_007","fallback":" · 待回应：","color":"aqua","extra":[{"nbt":"data.magical_athlete.p1.name","entity":"@e[tag=ma.current,limit=1]","interpret":true}]}
# 原中文：[" · 待回应："]
execute if entity @e[tag=ma.current,scores={ma_pending=2},limit=1] run data modify storage fimel_title:io text.extra append value {"translate":"fimel_card.game.23.magical_athlete.hud.status.text_007","fallback":" · 待回应：","color":"aqua","extra":[{"nbt":"data.magical_athlete.p2.name","entity":"@e[tag=ma.current,limit=1]","interpret":true}]}
# 原中文：[" · 待回应："]
execute if entity @e[tag=ma.current,scores={ma_pending=3},limit=1] run data modify storage fimel_title:io text.extra append value {"translate":"fimel_card.game.23.magical_athlete.hud.status.text_007","fallback":" · 待回应：","color":"aqua","extra":[{"nbt":"data.magical_athlete.p3.name","entity":"@e[tag=ma.current,limit=1]","interpret":true}]}
# 原中文：[" · 待回应："]
execute if entity @e[tag=ma.current,scores={ma_pending=4},limit=1] run data modify storage fimel_title:io text.extra append value {"translate":"fimel_card.game.23.magical_athlete.hud.status.text_007","fallback":" · 待回应：","color":"aqua","extra":[{"nbt":"data.magical_athlete.p4.name","entity":"@e[tag=ma.current,limit=1]","interpret":true}]}
# 原中文：[" · 待回应："]
execute if entity @e[tag=ma.current,scores={ma_pending=5},limit=1] run data modify storage fimel_title:io text.extra append value {"translate":"fimel_card.game.23.magical_athlete.hud.status.text_007","fallback":" · 待回应：","color":"aqua","extra":[{"nbt":"data.magical_athlete.p5.name","entity":"@e[tag=ma.current,limit=1]","interpret":true}]}
# 原中文：[" · 待回应："]
execute if entity @e[tag=ma.current,scores={ma_pending=6},limit=1] run data modify storage fimel_title:io text.extra append value {"translate":"fimel_card.game.23.magical_athlete.hud.status.text_007","fallback":" · 待回应：","color":"aqua","extra":[{"nbt":"data.magical_athlete.p6.name","entity":"@e[tag=ma.current,limit=1]","interpret":true}]}
function magical_athlete:feedback/status
function magical_athlete:hud/center
