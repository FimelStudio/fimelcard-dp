# uninstall-guard: begin (tools/build_uninstall.py)
execute if data storage cardtable:uninstall active run return 0
# uninstall-guard: end
execute as @e[type=minecraft:marker,tag=ct.controller,tag=!gm.controller,scores={ct_game=14,ct_capacity=8}] run scoreboard players set @s ct_game 16
execute as @e[type=minecraft:marker,tag=ct.controller,tag=av.controller,scores={ct_game=14}] run scoreboard players set @s ct_game 16
scoreboard objectives add ct_meme trigger
scoreboard objectives add ct_meme_cd dummy
scoreboard objectives add ct_voice_cd dummy
scoreboard players reset * ct_meme
tag @a remove ct.meme_jump
# 创建通用牌桌模块的安装标记
scoreboard objectives add ct_ctx dummy

# 仅在首次安装或通用模块升级时创建其余记分项
execute unless score #version ct_ctx matches 1.. run function cardtable:system/install
execute if score #version ct_ctx matches 1 run function cardtable:system/upgrade_v2
execute if score #version ct_ctx matches 2 run function cardtable:system/upgrade_v3
execute if score #version ct_ctx matches 3 run function cardtable:system/upgrade_v4
execute if score #version ct_ctx matches 4 run function cardtable:system/upgrade_v5

# BEGIN public session load
function cardtable:settings/load
function cardtable:chairs/settings/load
function cardtable:session/load
# END public session load
# 重载后旧选择窗口失效；保留所有实际游戏设置和进度。
scoreboard players reset * ct_game_pick
scoreboard players reset * ct_pick_table
scoreboard players reset * ct_pick_base
function cardtable:menu/picker/load

# 当前注册游戏编号必须连续排列
scoreboard players set #game_count ct_ctx 24

# 重载时升级已加载牌桌；尚未加载的牌桌会由低频维护逻辑补做
execute as @e[type=minecraft:marker,tag=ct.controller] at @s unless data entity @s {data:{cardtable:{menu_version:13}}} run function cardtable:table/migrate_v13

# 将旧八人桌的实体座位与椅子更新为每侧间隔1格的布局。
execute as @e[type=minecraft:marker,tag=ct.controller,scores={ct_capacity=8}] at @s unless data entity @s {data:{cardtable:{chairs_version:1}}} run function cardtable:table/migrate_chairs8

# 规则按钮独立刷新，已建桌也立即采用当前桌型的外沿坐标。
execute as @e[type=minecraft:marker,tag=ct.controller] at @s run function cardtable:table/ensure_seats

# 新点击区与结束按钮文字即时应用到已加载的四座／八座桌。
execute as @e[type=minecraft:marker,tag=ct.controller] at @s run function cardtable:table/repair_buttons

# 立即修复重载前已经存在的牌桌与游戏文本，避免必须重建牌桌才能获得方块遮挡
function cardtable:display/repair_occlusion

# 修复旧版牌盒未成功绑定标签而遗留的微小模型，不中断正常发牌动画。
execute as @e[type=minecraft:marker,tag=ct.controller] at @s run function cardtable:animation/deal/box/cleanup_legacy


scoreboard objectives add ct_skin dummy
scoreboard objectives add ct_skin_pick trigger
scoreboard objectives add ct_skin_table dummy
scoreboard players reset * ct_skin_pick
scoreboard players reset * ct_skin_table

# 旧典雅沙发转向，保留正在进行的游戏。
execute as @e[type=minecraft:item_display,tag=ct.skin,tag=!ct.sofa_v2] at @s if items entity @s contents minecraft:paper[minecraft:item_model="card:table_skin/sofa"] run function cardtable:skin/rotate_sofa

execute as @e[type=minecraft:item_display,tag=ct.skin,tag=!ct.theme_chair_v2] at @s if items entity @s contents minecraft:paper[minecraft:item_model="card:table_skin/bamboo_chair"] run function cardtable:skin/rotate_theme_chair
execute as @e[type=minecraft:item_display,tag=ct.skin,tag=!ct.theme_chair_v2] at @s if items entity @s contents minecraft:paper[minecraft:item_model="card:table_skin/garden_chair"] run function cardtable:skin/rotate_theme_chair

# 关闭已有牌桌家具的亮度覆盖。
function cardtable:display/repair_furniture_brightness
# dialog-cursor: explicit self-close
scoreboard objectives add ct_ui_close trigger
