execute if score @s dc_review matches 1.. run return run function decrypto:review/resume
execute if score @s dc_state matches 5..8 at @s run function decrypto:table/show_telegrams
function decrypto:input/migrate_books
execute if score @s dc_state matches 1..8 at @s run function decrypto:marker/update
execute if score @s dc_sync matches 1 run return run function decrypto:sync/resume
# 不重发提示册、不重抽词条/密码、不清空电报或已输入的数字。
execute unless score @s dc_state matches 1..8 run return 0
function decrypto:roles/ensure
function decrypto:title/render_all
scoreboard players operation #ctx dc_ctx = @s dc_id
scoreboard players operation #resume_state dc_ctx = @s dc_state
scoreboard players operation #resume_mode dc_ctx = @s dc_mode
scoreboard players operation #resume_input dc_ctx = @s dc_input
execute as @a[tag=dc.player] if score @s dc_id = #ctx dc_ctx run function decrypto:game/resume_player
