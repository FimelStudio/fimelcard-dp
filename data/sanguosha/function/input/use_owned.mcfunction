# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["当前正在等待另一名玩家响应，请稍候。"]
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_wait matches 1 unless score @s sgs_seat = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_need run return run function sanguosha:feedback/notice {"text":{"translate":"fimel_card.game.24.sanguosha.input.use_owned.text_001","fallback":"当前正在等待另一名玩家响应，请稍候。","color":"red"}}
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_wait matches 1 run return run function sanguosha:response/card
function sanguosha:input/prepare
execute if score #conversion_bad sgs_ctx matches 1 run return 0
execute if data storage sanguosha:runtime frame{kind:18} run return run function sanguosha:trick/chain_selection
execute if data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.ext{tianyi:1b} if data storage sanguosha:runtime frame{kind:1} run return run function sanguosha:ext/tianyi_select
execute if data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.ext{tianyi:1b} if data storage sanguosha:runtime frame{kind:5} run return run function sanguosha:ext/tianyi_select
execute if data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.ext{tianyi:1b} if data storage sanguosha:runtime frame{kind:6} run return run function sanguosha:ext/tianyi_select
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_aimmode matches 1 if score #needs_target sgs_ctx matches 1 run return run function sanguosha:targeting/start
function sanguosha:action/commit with storage sanguosha:runtime frame
