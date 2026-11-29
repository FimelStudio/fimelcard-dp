scoreboard players operation @s gd_botepoch = @s gd_epoch
scoreboard players set @s gd_botclock 0
scoreboard players set @s gd_best -1000000
scoreboard players set @e[tag=gd.cards] gd_botpick 0
function guandan:cards/context
function guandan:cards/reset_counts
execute as @e[tag=gd.cards] if score @s gd_owner = #actor gd_ctx run function guandan:cards/count
scoreboard players operation #bot_r2 gd_ctx = #r2 gd_ctx
scoreboard players operation #bot_r2 gd_ctx += #wild gd_ctx
scoreboard players operation #bot_r3 gd_ctx = #r3 gd_ctx
scoreboard players operation #bot_r3 gd_ctx += #wild gd_ctx
scoreboard players operation #bot_r4 gd_ctx = #r4 gd_ctx
scoreboard players operation #bot_r4 gd_ctx += #wild gd_ctx
scoreboard players operation #bot_r5 gd_ctx = #r5 gd_ctx
scoreboard players operation #bot_r5 gd_ctx += #wild gd_ctx
scoreboard players operation #bot_r6 gd_ctx = #r6 gd_ctx
scoreboard players operation #bot_r6 gd_ctx += #wild gd_ctx
scoreboard players operation #bot_r7 gd_ctx = #r7 gd_ctx
scoreboard players operation #bot_r7 gd_ctx += #wild gd_ctx
scoreboard players operation #bot_r8 gd_ctx = #r8 gd_ctx
scoreboard players operation #bot_r8 gd_ctx += #wild gd_ctx
scoreboard players operation #bot_r9 gd_ctx = #r9 gd_ctx
scoreboard players operation #bot_r9 gd_ctx += #wild gd_ctx
scoreboard players operation #bot_r10 gd_ctx = #r10 gd_ctx
scoreboard players operation #bot_r10 gd_ctx += #wild gd_ctx
scoreboard players operation #bot_r11 gd_ctx = #r11 gd_ctx
scoreboard players operation #bot_r11 gd_ctx += #wild gd_ctx
scoreboard players operation #bot_r12 gd_ctx = #r12 gd_ctx
scoreboard players operation #bot_r12 gd_ctx += #wild gd_ctx
scoreboard players operation #bot_r13 gd_ctx = #r13 gd_ctx
scoreboard players operation #bot_r13 gd_ctx += #wild gd_ctx
scoreboard players operation #bot_r14 gd_ctx = #r14 gd_ctx
scoreboard players operation #bot_r14 gd_ctx += #wild gd_ctx
scoreboard players operation #bot_r15 gd_ctx = #r15 gd_ctx
scoreboard players operation #bot_r16 gd_ctx = #r16 gd_ctx
data modify entity @s data.guandan.bot.todo set value []
function guandan:bot/queue
scoreboard players set #bot_team gd_ctx -1
scoreboard players set #last_team gd_ctx -2
execute as @e[tag=gd.board] if score @s gd_seat = #actor gd_ctx run scoreboard players operation #bot_team gd_ctx = @s gd_team
scoreboard players operation #bot_lastseat gd_ctx = @s gd_lastseat
execute as @e[tag=gd.board] if score @s gd_seat = #bot_lastseat gd_ctx run scoreboard players operation #last_team gd_ctx = @s gd_team
execute store result entity @s data.guandan.bot.partner int 1 run scoreboard players get #last_team gd_ctx
