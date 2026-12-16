function decrypto:sync/bind
execute unless score #sync_ok dc_ctx matches 1 run return 0
execute unless score @s dc_id = #notice_table dc_ctx run return 0
execute unless score @e[tag=dc.sync_controller,limit=1] dc_round = #notice_round dc_ctx run return 0
execute unless score @e[tag=dc.sync_controller,limit=1] dc_form = #notice_token dc_ctx run return 0
execute unless score @e[tag=dc.sync_controller,limit=1] dc_state matches 5 run return 0
execute if entity @s[tag=dc.notice_opened] run return 0
tag @s add dc.notice_opened
clear @s minecraft:purple_dye[minecraft:custom_data~{decrypto:{tool:'timeout'}}]
function decrypto:guess/bind
execute if score #guess_phase dc_ctx matches 5..8 run return run function decrypto:timer/recover_guess
function decrypto:timer/show_notice with storage decrypto:timer notice
