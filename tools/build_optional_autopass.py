"""五秒自动过牌独立开关：保留无牌可跟的缓存判断，不改变正常每手计时。"""
from i18n import read_text as i18n_read_text
from i18n import write_text as i18n_write_text, write_bytes as i18n_write_bytes
from pathlib import Path

PACK = Path(__file__).resolve().parents[1]


def normalize_autopass(game, name, text):
    if game not in ('doudizhu', 'guandan'): return text
    p = 'dd' if game == 'doudizhu' else 'gd'
    setting = p+'_fastpass'
    default = f'execute unless score @s {setting} matches 0..1 run scoreboard players set @s {setting} 1'
    if name == 'load':
        declaration=f'scoreboard objectives add {setting} dummy'
        text=text.replace(declaration+'\n','')
        guard='# uninstall-guard: end\n'
        text=(text.replace(guard,guard+declaration+'\n',1) if guard in text else declaration+'\n'+text).rstrip()+'\n'
    if name == 'game/init_table' and default not in text:
        text = default + '\n' + text
    if name == 'autopass/tick' and setting not in text:
        anchor = f'scoreboard players remove @s {p}_' + ('autopass' if p=='dd' else 'auto') + ' 1'
        text = text.replace(anchor, f'execute unless score @s {setting} matches 1 run return 0\n' + anchor)
        text = default + '\n' + text
    if name == 'autopass/finish' and game == 'doudizhu' and setting not in text:
        text = f'execute unless score @s {setting} matches 1 run return 0\n' + text
    if name == 'autopass/check' and game == 'guandan':
        text=text.replace('if score @s gd_fastpass matches 1 run tellraw', 'if score @e[tag=gd.current,limit=1] gd_fastpass matches 1 run tellraw')
        text=text.replace('unless score @s gd_fastpass matches 1 run tellraw', 'unless score @e[tag=gd.current,limit=1] gd_fastpass matches 1 run tellraw')
    if name == 'autopass/check' and setting not in text:
        lines=[]
        for line in text.splitlines():
            if 'run tellraw' in line and '5秒' in line:
                target = f'@e[tag={p}.current,limit=1]'
                lines.append(line.replace('run tellraw',f'if score {target} {setting} matches 1 run tellraw'))
                lines.append(line.replace('run tellraw',f'unless score {target} {setting} matches 1 run tellraw').replace('5秒后自动不出；也可提前选择不出。','按正常操作时限等待，也可选择不出。').replace('5秒后自动不出。','按正常操作时限等待，也可选择不出。'))
            else:lines.append(line)
        text='\n'.join(lines)+'\n'
    if game == 'doudizhu':
        if name == 'dialog/play_buttons':
            text=text.replace('"text":"出牌"}', '"text":"出牌","color":"aqua"}')
            if 'dd_fastpass' not in text:
                lines=[]
                for line in text.splitlines():
                    if 'run data modify storage doudizhu:ui status' in line and '5秒' in line:
                        lines.append(line.replace('run data modify', 'if score @e[tag=dd.current,limit=1] dd_fastpass matches 1 run data modify'))
                        lines.append(line.replace('run data modify', 'unless score @e[tag=dd.current,limit=1] dd_fastpass matches 1 run data modify').replace('本回合等待5秒后自动不出，也可立即选择“不出”。','按正常操作时限等待，也可选择“不出”。'))
                    else:lines.append(line)
                text='\n'.join(lines)+'\n'
        if name == 'hud/countdown' and setting not in text:
            text=text.replace('dd_state=3,dd_autopass=1..100','dd_state=3,dd_fastpass=1,dd_autopass=1..100')
        if name == 'duplicate/init_other' and setting not in text:
            line=next(x for x in text.splitlines() if 'operation @s dd_turn_limit =' in x)
            text=text.replace(line,line+'\n'+line.replace('dd_turn_limit','dd_fastpass'))
    elif name == 'ui/play_buttons':
        # 保留暂停护栏，统一新旧生成器输出的按钮与无牌可跟提示。
        marker='# table-pause: end\n'
        guard=text[:text.index(marker)+len(marker)] if marker in text else ''
        text=guard+'''execute as @e[tag=gd.current,limit=1] unless score @s gd_auto matches 0..100 run function guandan:autopass/check
execute if entity @e[tag=gd.current,scores={gd_auto=1..100,gd_fastpass=1},limit=1] run data modify storage guandan:ui phase set value {text:"没有可跟的牌，5秒后自动不出。",color:"yellow"}
execute if entity @e[tag=gd.current,scores={gd_auto=1..100},limit=1] unless score @e[tag=gd.current,limit=1] gd_fastpass matches 1 run data modify storage guandan:ui phase set value {text:"没有可跟的牌，按正常操作时限等待，也可选择不出。",color:"yellow"}
execute unless score @e[tag=gd.current,limit=1] gd_auto matches 1..100 run function guandan:ui/button {code:20,label:"出牌",color:"aqua"}
execute unless score @e[tag=gd.current,limit=1] gd_auto matches 1..100 run function guandan:ui/button {code:24,label:"提示",color:"white"}
execute unless score @e[tag=gd.current,limit=1] gd_lastkind matches 0 run function guandan:ui/button {code:21,label:"不出",color:"red"}
'''
    return text


def build():
    from build_table_pause_guards import write_guarded
    for game in ('doudizhu','guandan'):
        for name in ('load','game/init_table','autopass/tick','autopass/check','autopass/finish','dialog/play_buttons','ui/play_buttons','hud/countdown','duplicate/init_other'):
            path=PACK/f'data/{game}/function/{name}.mcfunction'
            if path.exists():write_guarded(path,normalize_autopass(game,name,i18n_read_text(path, encoding='utf-8')),encoding='utf-8')
    root=PACK/'data/cardtable/function/settings'
    path=root/'render_10.mcfunction';text=i18n_read_text(path, encoding='utf-8')
    if 'dd_fastpass' not in text:
        block='''execute unless score @s dd_fastpass matches 0..1 run scoreboard players set @s dd_fastpass 1
scoreboard players operation #setting_current ct_ctx = @s dd_fastpass
data modify storage cardtable:settings field11 set value {text:"要不起时5秒自动过牌：",color:"gray",extra:[]}
scoreboard players set #setting_fieldbase ct_ctx 11000
scoreboard players operation #setting_fieldbase ct_ctx += #setting_base ct_ctx
function cardtable:settings/choice {field:11,value:1,label:"开启"}
function cardtable:settings/choice {field:11,value:0,label:"关闭"}
'''
        text=text.replace('function cardtable:settings/show_10 with storage cardtable:settings',block+'function cardtable:settings/show_10 with storage cardtable:settings')
        i18n_write_text(path, text,encoding='utf-8')
    path=root/'apply_10.mcfunction';text=i18n_read_text(path, encoding='utf-8')
    if 'dd_fastpass' not in text:
        text='execute if score #setting_field ct_ctx matches 11 unless score #setting_value ct_ctx matches 0..1 run return 0\n'+text.replace('matches 1..10 run return 0','matches 1..11 run return 0')
        text=text.replace('scoreboard players add @s ct_ch_epoch 1','execute if score #setting_field ct_ctx matches 11 run scoreboard players operation @s dd_fastpass = #setting_value ct_ctx\nscoreboard players add @s ct_ch_epoch 1')
        i18n_write_text(path, text,encoding='utf-8')
    path=root/'show_10.mcfunction';text=i18n_read_text(path, encoding='utf-8')
    if '$(field11)' not in text:
        text=text.replace('"contents":$(field10)}','"contents":$(field10)},{"type":"minecraft:plain_message","width":440,"contents":$(field11)}')
        assert '$(field11)' in text
        i18n_write_text(path, text,encoding='utf-8')
    path=PACK/'data/cardtable/function/uninstall/finish.mcfunction';text=i18n_read_text(path, encoding='utf-8')
    for setting in ('dd_fastpass','gd_fastpass'):
        line=f'scoreboard objectives remove {setting}'
        if line not in text:text=text.replace('scoreboard objectives remove ct_ctx',line+'\nscoreboard objectives remove ct_ctx')
    i18n_write_text(path, text,encoding='utf-8')


if __name__=='__main__':build()
