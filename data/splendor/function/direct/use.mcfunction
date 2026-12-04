function splendor:input/context
execute unless entity @s[tag=sp.actor] run return 0
$execute unless score @s sp_table matches $(table) run return run function splendor:direct/stale
$execute unless score @e[tag=sp.current,limit=1] sp_epoch matches $(epoch) run return run function splendor:direct/stale
# 原中文：["尚未轮到你行动。"]
execute unless score @s sp_side = @e[tag=sp.current,limit=1] sp_turn run return run function splendor:hud/notice {"text":{"translate":"fimel_card.game.22.splendor.direct.use.text_003","fallback":"尚未轮到你行动。","color":"yellow"}}
# 原中文：["正在结算上次行动，请稍候。"]
execute unless entity @e[tag=sp.current,scores={sp_anim=0},limit=1] run return run function splendor:hud/notice {"text":{"translate":"fimel_card.game.22.splendor.direct.use.text_004","fallback":"正在结算上次行动，请稍候。","color":"yellow"}}
# 原中文：["游戏已经结束。"]
execute if entity @e[tag=sp.current,scores={sp_state=4},limit=1] run return run function splendor:hud/notice {"text":{"translate":"fimel_card.game.22.splendor.direct.use.text_005","fallback":"游戏已经结束。","color":"yellow"}}
execute unless score @s sp_select_epoch = @e[tag=sp.current,limit=1] sp_epoch run function splendor:direct/reset
$scoreboard players set @s sp_target $(id)
$execute if predicate {condition:"minecraft:value_check",value:$(kind),range:4} run return run function splendor:direct/gem
# 原中文：["筹码超过十颗，请右键宝石选择退回，左键取消，恰好退到十颗。"]
execute if entity @e[tag=sp.current,scores={sp_state=2},limit=1] run return run function splendor:hud/notice {"text":{"translate":"fimel_card.game.22.splendor.direct.use.text_001","fallback":"筹码超过十颗，请%1$s宝石选择退回，%2$s取消，恰好退到十颗。","with":[{"keybind":"key.use"},{"keybind":"key.attack"}],"color":"yellow"}}
$execute if predicate {condition:"minecraft:value_check",value:$(kind),range:3} run return run function splendor:direct/noble
# 原中文：["有多位贵族符合要求，请右键选择一位来访。"]
execute if entity @e[tag=sp.current,scores={sp_state=3},limit=1] run return run function splendor:hud/notice {"text":{"translate":"fimel_card.game.22.splendor.direct.use.text_002","fallback":"有多位贵族符合要求，请%1$s选择一位来访。","with":[{"keybind":"key.use"}],"color":"yellow"}}
$execute if predicate {condition:"minecraft:value_check",value:$(kind),range:2} run return run function splendor:direct/card
$execute if predicate {condition:"minecraft:value_check",value:$(kind),range:5} run return run function splendor:direct/deck
