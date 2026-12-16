scoreboard players operation @a[tag=ct.settings_actor,limit=1] ct_skin_table = @s ct_id
scoreboard players set @a[tag=ct.settings_actor,limit=1] ct_skin_pick 0
scoreboard players enable @a[tag=ct.settings_actor,limit=1] ct_skin_pick
# 原中文：["默认"]
execute if score @s ct_skin matches 0 run function cardtable:skin/dialog {current:"fimel_card.common.cardtable.skin.picker.current_001"}
# 原中文：["典雅"]
execute if score @s ct_skin matches 1 run function cardtable:skin/dialog {current:"fimel_card.common.cardtable.skin.picker.current_002"}
# 原中文：["电音"]
execute if score @s ct_skin matches 2 run function cardtable:skin/dialog {current:"fimel_card.common.cardtable.skin.picker.current_003"}
# 原中文：["玩偶"]
execute if score @s ct_skin matches 3 run function cardtable:skin/dialog {current:"fimel_card.common.cardtable.skin.picker.current_004"}
# 原中文：["复古"]
execute if score @s ct_skin matches 4 run function cardtable:skin/dialog {current:"fimel_card.common.cardtable.skin.picker.current_005"}
# 原中文：["竹影"]
execute if score @s ct_skin matches 5 run function cardtable:skin/dialog {current:"fimel_card.common.cardtable.skin.picker.current_006"}
# 原中文：["春日"]
execute if score @s ct_skin matches 6 run function cardtable:skin/dialog {current:"fimel_card.common.cardtable.skin.picker.current_007"}
