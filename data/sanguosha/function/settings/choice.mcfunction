# 原中文：[" [$(label)] "]
$data modify storage sanguosha:settings option set value {"translate":"fimel_card.game.24.sanguosha.settings.choice.text_001","fallback":" [%1$s] ","with":[$(label)],color:"aqua"}
scoreboard players operation #setting_code sgs_ctx = #setting_base sgs_ctx
$scoreboard players add #setting_code sgs_ctx $(code)
execute store result storage sanguosha:settings command int 1 run scoreboard players get #setting_code sgs_ctx
$execute unless score @s sgs_$(key) matches $(value) run function sanguosha:settings/choice_command with storage sanguosha:settings
$execute if score @s sgs_$(key) matches $(value) run data modify storage sanguosha:settings option.color set value "gold"
$execute if score @s sgs_$(key) matches $(value) run data modify storage sanguosha:settings option.bold set value true
data modify storage sanguosha:settings row.extra append from storage sanguosha:settings option
