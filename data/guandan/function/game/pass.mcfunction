function guandan:game/validate_actor
execute unless score #ok gd_ctx matches 1 run return 0
execute if score @s gd_lastkind matches 0 run return run function guandan:game/reject
# 过牌清除本人的选牌，不影响其他玩家尚未提交的选择。
execute as @e[tag=gd.cards] if score @s gd_owner = #actor gd_ctx run scoreboard players set @s gd_sel 0
execute as @e[tag=gd.cards] if score @s gd_owner = #actor gd_ctx run tag @s remove gd.selected
scoreboard players add @s gd_passes 1
scoreboard players set #remaining gd_ctx 0
execute as @e[tag=gd.board,scores={gd_rank=0}] run scoreboard players add #remaining gd_ctx 1
scoreboard players operation #leader gd_ctx = @s gd_lastseat
execute as @e[tag=gd.board,scores={gd_rank=0}] if score @s gd_seat = #leader gd_ctx run scoreboard players remove #remaining gd_ctx 1
function guandan:sound/pass
# 原中文：["[掼蛋] "," 不出。"]
execute as @e[tag=gd.board] if score @s gd_seat = #actor gd_ctx run tellraw @a[tag=gd.audience] [{"translate":"fimel_card.game.18.guandan.game.pass.text_002","fallback":"[掼蛋] ",color:"gold"},{nbt:"data.gd_name",entity:"@s",interpret:true,color:"aqua"},{"translate":"fimel_card.game.18.guandan.game.pass.text_001","fallback":" 不出。",color:"gray"}]
execute if score @s gd_passes >= #remaining gd_ctx run return run function guandan:game/new_trick
function guandan:game/next_turn
function guandan:game/bump_epoch
function guandan:hud/refresh
function guandan:ui/refresh
scoreboard players set #ok gd_ctx 1
