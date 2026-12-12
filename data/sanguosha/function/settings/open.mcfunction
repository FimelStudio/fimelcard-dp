execute unless score @s ct_state matches 0 run return 0
execute unless score @s ct_game matches 24 run return 0
execute unless entity @a[tag=ct.settings_actor,tag=ct.player,limit=1] run return 0
scoreboard players operation #setting_table sgs_ctx = @s ct_id
execute unless score @a[tag=ct.settings_actor,tag=ct.player,limit=1] ct_id = #setting_table sgs_ctx run return 0
function sanguosha:game/init_table
execute unless score @s ct_ch_epoch matches 0.. run scoreboard players set @s ct_ch_epoch 0
scoreboard players add #setting_serial sgs_ctx 1
execute if score #setting_serial sgs_ctx matches 1000001.. run scoreboard players set #setting_serial sgs_ctx 1
scoreboard players operation @a[tag=ct.settings_actor,tag=ct.player,limit=1] sgs_setnonce = #setting_serial sgs_ctx
scoreboard players operation @a[tag=ct.settings_actor,tag=ct.player,limit=1] sgs_settable = @s ct_id
scoreboard players operation @a[tag=ct.settings_actor,tag=ct.player,limit=1] sgs_setload = #load sgs_ctx
scoreboard players operation @a[tag=ct.settings_actor,tag=ct.player,limit=1] sgs_setseat = @a[tag=ct.settings_actor,tag=ct.player,limit=1] ct_seat
scoreboard players operation @a[tag=ct.settings_actor,tag=ct.player,limit=1] sgs_setlayout = @s ct_ch_epoch
scoreboard players set @a[tag=ct.settings_actor,tag=ct.player,limit=1] sgs_settings 0
scoreboard players enable @a[tag=ct.settings_actor,tag=ct.player,limit=1] sgs_settings
scoreboard players enable @a[tag=ct.settings_actor,tag=ct.player,limit=1] sgs_gallery
scoreboard players set @a[tag=ct.settings_actor,tag=ct.player,limit=1] ct_ui_close 0
scoreboard players enable @a[tag=ct.settings_actor,tag=ct.player,limit=1] ct_ui_close
scoreboard players set #setting_factor sgs_ctx 100
scoreboard players operation #setting_base sgs_ctx = #setting_serial sgs_ctx
scoreboard players operation #setting_base sgs_ctx *= #setting_factor sgs_ctx
data modify storage sanguosha:settings dialog set value {title:{text:"三国杀 · 游戏设置",color:"gold"},body:[]}
data modify storage sanguosha:settings dialog.body append value {"type":"minecraft:plain_message","width":440,"contents":{"text":"","extra":[{"text":"【牌桌皮肤】","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"trigger ct_skin_pick set 4"}},{"text":"      ","underlined":false},{"text":"【椅子数量】","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"trigger ct_chair_pick set 1"}}]}}
data modify storage sanguosha:settings row set value {"text":"游戏模式\n","color":"white","extra":[]}
function sanguosha:settings/choice {"key":"mode","value":0,"code":10,"label":"身份模式（5～8人）"}
function sanguosha:settings/choice {"key":"mode","value":1,"code":11,"label":"团战模式（偶数人数）"}
function sanguosha:settings/choice {"key":"mode","value":2,"code":12,"label":"斗地主（3人）"}
data modify storage sanguosha:settings dialog.body append value {type:"minecraft:plain_message",width:440,contents:{text:""}}
data modify storage sanguosha:settings dialog.body[-1].contents set from storage sanguosha:settings row
data modify storage sanguosha:settings row set value {"text":"武将选择\n","color":"white","extra":[]}
function sanguosha:settings/choice {"key":"heromode","value":0,"code":50,"label":"经典随机"}
function sanguosha:settings/choice {"key":"heromode","value":1,"code":51,"label":"自选（所有未选武将）"}
data modify storage sanguosha:settings dialog.body append value {type:"minecraft:plain_message",width:440,contents:{text:""}}
data modify storage sanguosha:settings dialog.body[-1].contents set from storage sanguosha:settings row
data modify storage sanguosha:settings row set value {"text":"团战分队\n","color":"white","extra":[]}
function sanguosha:settings/choice {"key":"teams","value":0,"code":20,"label":"随机分队"}
function sanguosha:settings/choice {"key":"teams","value":1,"code":21,"label":"按座号前后各半分队"}
data modify storage sanguosha:settings dialog.body append value {type:"minecraft:plain_message",width:440,contents:{text:""}}
data modify storage sanguosha:settings dialog.body[-1].contents set from storage sanguosha:settings row
data modify storage sanguosha:settings row set value {"text":"指定玩家\n","color":"white","extra":[]}
function sanguosha:settings/choice {"key":"aimmode","value":0,"code":30,"label":"瞄准玩家或桌上武将牌，保留2.5秒"}
function sanguosha:settings/choice {"key":"aimmode","value":1,"code":31,"label":"玩家头颅精准选择"}
data modify storage sanguosha:settings dialog.body append value {type:"minecraft:plain_message",width:440,contents:{text:""}}
data modify storage sanguosha:settings dialog.body[-1].contents set from storage sanguosha:settings row
data modify storage sanguosha:settings row set value {"text":"背景音乐\n","color":"white","extra":[]}
function sanguosha:settings/choice {"key":"music","value":0,"code":40,"label":"关闭"}
function sanguosha:settings/choice {"key":"music","value":1,"code":41,"label":"开启"}
data modify storage sanguosha:settings dialog.body append value {type:"minecraft:plain_message",width:440,contents:{text:""}}
data modify storage sanguosha:settings dialog.body[-1].contents set from storage sanguosha:settings row
data modify storage sanguosha:settings dialog.body append value {type:"minecraft:plain_message",width:440,contents:{text:"身份局5～8人；团战2／4／6／8人；斗地主固定3人，地主对抗两名农民。六人团战保留主帅／先锋行动规则。金色为当前选项，点击青色选项立即生效。",color:"white"}}
function sanguosha:settings/show with storage sanguosha:settings dialog
