"""开局前同桌即时设置，使用独立一次性窗口与重载代号。"""
from sanguosha_codegen import *
from table_chair_settings import APPEARANCE_ROW
from build_sanguosha_gallery import GALLERY_BUTTON


P='@a[tag=ct.settings_actor,tag=ct.player,limit=1]'
FIELDS=[('mode','游戏模式',('身份模式（5～8人）','团战模式（偶数人数）','斗地主（3人）')),
        ('teams','团战分队',('随机分队','按座号前后各半分队')),
        ('aimmode','指定玩家',('瞄准玩家或桌上武将牌，保留2.5秒','玩家头颅精准选择')),
        ('music','背景音乐',('关闭','开启')),
        ('heromode','武将选择',('经典随机','自选（所有未选武将）'))]


def build():
    put('settings/load',[
        *[f'scoreboard objectives add sgs_{name} dummy' for name in ('setnonce','settable','setload','setseat','setlayout')],
        'scoreboard objectives add sgs_settings trigger',
    ])
    put('settings/open',[
        'execute unless score @s ct_state matches 0 run return 0',
        'execute unless score @s ct_game matches 24 run return 0',
        f'execute unless entity {P} run return 0',
        'scoreboard players operation #setting_table sgs_ctx = @s ct_id',
        f'execute unless score {P} ct_id = #setting_table sgs_ctx run return 0',
        'function sanguosha:game/init_table',
        'execute unless score @s ct_ch_epoch matches 0.. run scoreboard players set @s ct_ch_epoch 0',
        'scoreboard players add #setting_serial sgs_ctx 1',
        'execute if score #setting_serial sgs_ctx matches 1000001.. run scoreboard players set #setting_serial sgs_ctx 1',
        f'scoreboard players operation {P} sgs_setnonce = #setting_serial sgs_ctx',
        f'scoreboard players operation {P} sgs_settable = @s ct_id',
        f'scoreboard players operation {P} sgs_setload = #load sgs_ctx',
        f'scoreboard players operation {P} sgs_setseat = {P} ct_seat',
        f'scoreboard players operation {P} sgs_setlayout = @s ct_ch_epoch',
        f'scoreboard players set {P} sgs_settings 0',f'scoreboard players enable {P} sgs_settings',
        f'scoreboard players enable {P} sgs_gallery',
        f'scoreboard players set {P} ct_ui_close 0',f'scoreboard players enable {P} ct_ui_close',
        'scoreboard players set #setting_factor sgs_ctx 100',
        'scoreboard players operation #setting_base sgs_ctx = #setting_serial sgs_ctx',
        'scoreboard players operation #setting_base sgs_ctx *= #setting_factor sgs_ctx',
        'data modify storage sanguosha:settings dialog set value {title:{text:"三国杀 · 游戏设置",color:"gold"},body:[]}',
        'data modify storage sanguosha:settings dialog.body append value '+APPEARANCE_ROW,
        *[line for i in (1,5,2,3,4) for key,label,choices in [FIELDS[i-1]] for line in (
            'data modify storage sanguosha:settings row set value '+js({'text':label+'\n','color':'white','extra':[]}),
            *[f'function sanguosha:settings/choice '+js({'key':key,'value':value,'code':i*10+value,'label':name}) for value,name in enumerate(choices)],
            'data modify storage sanguosha:settings dialog.body append value {type:"minecraft:plain_message",width:440,contents:{text:""}}',
            'data modify storage sanguosha:settings dialog.body[-1].contents set from storage sanguosha:settings row',
        )],
        'data modify storage sanguosha:settings dialog.body append value {type:"minecraft:plain_message",width:440,contents:{text:"身份局5～8人；团战2／4／6／8人；斗地主固定3人，地主对抗两名农民。六人团战保留主帅／先锋行动规则。金色为当前选项，点击青色选项立即生效。",color:"white"}}',
        'function sanguosha:settings/show with storage sanguosha:settings dialog',
    ])
    put('settings/choice',[
        '$data modify storage sanguosha:settings option set value {text:" [$(label)] ",color:"aqua"}',
        'scoreboard players operation #setting_code sgs_ctx = #setting_base sgs_ctx',
        '$scoreboard players add #setting_code sgs_ctx $(code)',
        'execute store result storage sanguosha:settings command int 1 run scoreboard players get #setting_code sgs_ctx',
        '$execute unless score @s sgs_$(key) matches $(value) run function sanguosha:settings/choice_command with storage sanguosha:settings',
        '$execute if score @s sgs_$(key) matches $(value) run data modify storage sanguosha:settings option.color set value "gold"',
        '$execute if score @s sgs_$(key) matches $(value) run data modify storage sanguosha:settings option.bold set value true',
        'data modify storage sanguosha:settings row.extra append from storage sanguosha:settings option',
    ])
    put('settings/choice_command','$data modify storage sanguosha:settings option.click_event set value {action:"run_command",command:"trigger sgs_settings set $(command)"}')
    # 文本选项保留鼠标位置；底部返回按钮通过通用独立 trigger 关窗。
    put('settings/show',f'$dialog show {P} {{type:"minecraft:multi_action",title:$(title),body:$(body),columns:1,actions:['+js(GALLERY_BUTTON)+',{label:{text:"返回游戏"},width:200,action:{type:"minecraft:run_command",command:"trigger ct_ui_close set 1"}}],pause:false,can_close_with_escape:true,after_action:"none"}')
    put('settings/save',[
        'scoreboard players operation #setting_received sgs_ctx = @s sgs_settings','scoreboard players set @s sgs_settings 0',
        'execute unless entity @s[tag=ct.player] run return 0',
        'execute unless score @s ct_id = @s sgs_settable run return 0',
        'execute unless score @s sgs_setload = #load sgs_ctx run return 0',
        'execute unless score @s sgs_setseat = @s ct_seat run return 0',
        'scoreboard players set #setting_factor sgs_ctx 100',
        'scoreboard players operation #setting_nonce sgs_ctx = #setting_received sgs_ctx',
        'scoreboard players operation #setting_nonce sgs_ctx /= #setting_factor sgs_ctx',
        'execute unless score #setting_nonce sgs_ctx = @s sgs_setnonce run return 0',
        'scoreboard players reset @s sgs_setnonce',
        'scoreboard players operation #setting_choice sgs_ctx = #setting_received sgs_ctx',
        'scoreboard players operation #setting_choice sgs_ctx %= #setting_factor sgs_ctx',
        'scoreboard players operation #setting_table sgs_ctx = @s sgs_settable',
        'tag @a[tag=ct.settings_actor] remove ct.settings_actor','tag @s add ct.settings_actor',
        'execute as @e[type=minecraft:marker,tag=ct.controller,scores={ct_state=0,ct_game=24}] if score @s ct_id = #setting_table sgs_ctx at @s run function sanguosha:settings/apply',
    ])
    put('settings/apply',[
        f'execute unless score @s ct_ch_epoch = {P} sgs_setlayout run return 0',
        'scoreboard players set #setting_ten sgs_ctx 10',
        'scoreboard players operation #setting_value sgs_ctx = #setting_choice sgs_ctx',
        'scoreboard players operation #setting_value sgs_ctx %= #setting_ten sgs_ctx',
        'scoreboard players operation #setting_choice sgs_ctx /= #setting_ten sgs_ctx',
        f'execute unless score #setting_choice sgs_ctx matches 1..{len(FIELDS)} run return 0',
        'execute unless score #setting_value sgs_ctx matches 0..2 run return 0',
        'execute unless score #setting_choice sgs_ctx matches 1 if score #setting_value sgs_ctx matches 2 run return 0',
        *[line for i,(key,_,_) in enumerate(FIELDS,1) for line in (
            f'execute if score #setting_choice sgs_ctx matches {i} run scoreboard players operation @s sgs_{key} = #setting_value sgs_ctx',)],
        'function sanguosha:settings/open',
    ])
    put('settings/clear_session',[
        *[f'scoreboard players reset @s sgs_{key}' for key in ('setnonce','settable','setload','setseat','setlayout','settings')],
    ])


if __name__=='__main__':build()
