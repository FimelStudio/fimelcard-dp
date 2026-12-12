# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
execute if score #code sgs_ctx matches 1501 run return run function sanguosha:ddz/click_feiyang
execute if score #code sgs_ctx matches 101..260 run return run function sanguosha:ui/click_card
execute if score #code sgs_ctx matches 301..399 run return run function sanguosha:ui/click_skill
execute if score #code sgs_ctx matches 401..408 run return run function sanguosha:ui/click_target
execute if score #code sgs_ctx matches 500..699 run return run function sanguosha:ui/click_option
execute if score #code sgs_ctx matches 701..745 run return run function sanguosha:ui/click_hero
execute if score #code sgs_ctx matches 800..803 run return run function sanguosha:ui/click_number
execute if score #code sgs_ctx matches 901..1060 run return run function sanguosha:ui/click_gx_top
execute if score #code sgs_ctx matches 1101..1260 run return run function sanguosha:ui/click_gx_bottom
execute if score #code sgs_ctx matches 1301..1460 run return run function sanguosha:ui/click_equipment
execute if score #code sgs_ctx matches 10 run return run function sanguosha:ui/play_selected
execute if score #code sgs_ctx matches 11 run return run function sanguosha:ui/discard_selected
execute if score #code sgs_ctx matches 12 run return run function sanguosha:ui/end_turn
execute if score #code sgs_ctx matches 13 if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_wait matches 1 if score @s sgs_seat = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_need run return run function sanguosha:ui/pass
execute if score #code sgs_ctx matches 14 if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_wait matches 1 if score @s sgs_seat = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_need run return run function sanguosha:ui/confirm
execute if score #code sgs_ctx matches 15 if score @s sgs_seat = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_need run return run function sanguosha:response/eight_diagram
execute if score #code sgs_ctx matches 16 if score @s sgs_seat = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_need run return run function sanguosha:response/lord_help
execute if score #code sgs_ctx matches 17 run return run function sanguosha:ui/cancel_selection
execute if score #code sgs_ctx matches 19 run return run function sanguosha:ui/open

execute if score #code sgs_ctx matches 18 run return run function sanguosha:targeting/begin_heads
