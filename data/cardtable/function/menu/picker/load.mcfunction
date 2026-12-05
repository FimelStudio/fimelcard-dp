# 筛选属于每位玩家的临时窗口状态，重载后失效。
scoreboard objectives add ct_pick_kind dummy
scoreboard objectives add ct_pick_count dummy
scoreboard players reset * ct_pick_kind
scoreboard players reset * ct_pick_count
