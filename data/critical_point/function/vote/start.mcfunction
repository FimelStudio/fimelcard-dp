scoreboard players operation #ctx cp_ctx = @s cp_id
scoreboard players set @s cp_state 3
scoreboard players set @s cp_vote_used 1
function critical_point:input/clear_tools
execute as @a[tag=cp.player] if score @s cp_id = #ctx cp_ctx run scoreboard players set @s cp_vote 0
execute as @a[tag=cp.player] if score @s cp_id = #ctx cp_ctx run scoreboard players set @s cp_locked 0
function critical_point:player/mark_audience
# 原中文：["════ 最终投票 ════"]
tellraw @a[tag=cp.audience] [{"translate":"fimel_card.game.07.critical_point.vote.start.text_001","fallback":"════ 最终投票 ════",color:'red',bold:true}]
# 原中文：["秘密选择一名其他玩家。请按Q丢出紫色染料打开投票；不可弃权、不可投自己，最高票平票或处决村民均为狼人获胜。"]
tellraw @a[tag=cp.audience] [{"translate":"fimel_card.game.07.critical_point.vote.start.text_002","fallback":"秘密选择一名其他玩家。请按%1$s丢出紫色染料打开投票；不可弃权、不可投自己，最高票平票或处决村民均为狼人获胜。","with":[{"keybind":"key.drop"}],color:'yellow'}]
execute as @a[tag=cp.audience] run function critical_point:input/give_vote_reopen
tag @a[tag=cp.audience] remove cp.audience
