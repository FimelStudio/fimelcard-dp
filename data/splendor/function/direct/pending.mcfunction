# 原中文：["筹码超过十颗：右键宝石选择退回，左键取消，选够数量后自动退到十颗。"]
execute if entity @e[tag=sp.current,scores={sp_state=2},limit=1] run function splendor:hud/notice {"text":{"translate":"fimel_card.game.22.splendor.direct.pending.text_001","fallback":"筹码超过十颗：%1$s宝石选择退回，%2$s取消，选够数量后自动退到十颗。","with":[{"keybind":"key.use"},{"keybind":"key.attack"}],"color":"yellow"}}
# 原中文：["多位贵族符合要求，请直接右键选择一位来访。"]
execute if entity @e[tag=sp.current,scores={sp_state=3},limit=1] run function splendor:hud/notice {"text":{"translate":"fimel_card.game.22.splendor.direct.pending.text_002","fallback":"多位贵族符合要求，请直接%1$s选择一位来访。","with":[{"keybind":"key.use"}],"color":"yellow"}}
