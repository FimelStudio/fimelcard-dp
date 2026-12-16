"""只读卡牌图鉴；所有字形和PNG都复用现有资源。"""
from sanguosha_codegen import *
from sanguosha_catalog import CARDS,HEROES,DISPLAY_HEROES,SUIT_NAMES,SUIT_CHARS,RANKS,deck


CATEGORIES=(('basic','基本牌'),('trick','普通锦囊'),('delayed','延时锦囊'),
            ('weapon','武器'),('armor','防具'),('offhorse','进攻马'),('defhorse','防御马'))
KINGDOMS={'wei':'魏','shu':'蜀','wu':'吴','qun':'群'}
def gallery_button(origin=1):
    return {'label':{'text':'卡牌图鉴','color':'gold'},'width':200,
            'action':{'type':'minecraft:run_command','command':'trigger sgs_gallery set '+str(origin)}}


GALLERY_BUTTON=gallery_button()


def entry(model,tooltip,font,parts,step):
    return {'model':model,'tooltip':tooltip,'font':font,'parts':parts,'step':step}


def sections():
    manifest=json.loads((RP/'.source/sanguosha/glyph_manifest.json').read_text(encoding='utf8'))
    inspection=manifest['inspection'];physical=deck();groups=[]
    for category,label in CATEGORIES:
        entries=[]
        for card in CARDS.values():
            if card['category']!=category:continue
            copies=[c for c in physical if c['key']==card['key']]
            tooltip={'text':card['name'],'color':'yellow','extra':[
                {'text':'\n'+label+' · '+str(len(copies))+'张','color':'gray'},
                description_component('\n'+card['description'])]}
            if category=='weapon':tooltip['extra'].append({'text':'\n攻击范围：'+str(card['range']),'color':'aqua'})
            for suit in range(4):
                ranks=[RANKS[c['rank']] for c in copies if c['suit']==suit]
                if ranks:tooltip['extra'].append({'text':'\n'+SUIT_NAMES[suit]+SUIT_CHARS[suit]+'：'+'、'.join(ranks),
                                                 'color':'red' if suit in (1,3) else 'dark_gray'})
            model='cards/'+card['key'];index=inspection['models'][model]
            # Generic faces use ordinary spacing, without a physical card's
            # pip reset/overlay. These slots already exist in dialog.json.
            parts=[chr(manifest['dialog']['base']+index*8+j)+chr(0xF400+index*8+j) for j in range(8)]
            entries.append(entry(model,tooltip,'card:sanguosha/dialog',parts,54))
        groups.append((label,entries))
    for kingdom,label in KINGDOMS.items():
        entries=[]
        for hero in DISPLAY_HEROES:
            if hero['kingdom']!=kingdom:continue
            index=hero['id']-1
            tooltip={'text':hero['name'],'color':'gold','extra':[
                {'text':f'\n阵营：{label}势力 · 基础体力：{hero["hp"]} · '+('女' if hero['gender']=='female' else '男'),'color':'aqua'},
                *[{'text':'\n【'+s['name']+'】','color':'light_purple',
                   'extra':[{'text':s['description'],'color':'white'}]} for s in hero['skills']]]}
            parts=[chr(manifest['hero_dialog']['base']+index*8+j)+chr(manifest['hero_dialog']['spacing_base']+index*8+j) for j in range(8)]
            entries.append(entry('heroes/'+hero['key'],tooltip,'card:sanguosha/hero_dialog',parts,54))
        groups.append(('武将 · '+label,entries))
    def auxiliary(model,name,description):
        return entry(model,{'text':name,'color':'gold','extra':[{'text':'\n'+description,'color':'white'}]},
                     'card:sanguosha/inspect',inspection['fragments'][model],110)
    roles=[]
    for key,name,description in (
        ('lord','主公','与忠臣一起消灭所有反贼和内奸；主公阵亡通常使反贼获胜。身份向全桌公开。'),
        ('loyalist','忠臣','保护主公，消灭反贼和内奸。自己的阵亡不会妨碍主公阵营继续取胜。'),
        ('rebel','反贼','消灭主公即可获胜；内奸独自与主公决胜的特殊情形除外。'),
        ('renegade','内奸','先消灭除主公以外所有人，再击杀主公，成为唯一存活者。'),
        ('unknown','未公开身份','身份尚未公开，其他玩家阵亡后或对局结束才会亮出。'),
    ):roles.append(auxiliary('roles/'+key,name,description))
    for key,name,description in (
        ('landlord','地主','斗地主中独自击败两名农民获胜，体力及上限＋1并先行动。飞扬：判定阶段开始时，可弃两张手牌并弃置自己一张判定牌。跋扈：准备阶段摸1张牌，出杀次数上限＋1。不启用主公技。'),
        ('farmer','农民','斗地主中与另一名农民合作击败地主获胜。共苦：队友阵亡后，可回复1点体力或摸两张牌，满体力时只能摸牌。不启用主公技。'),
    ):roles.append(auxiliary('roles/'+key,name,description))
    groups.append(('身份牌',roles));teams=[]
    for key,name in (('red','红队'),('blue','蓝队')):
        for suffix,label,description in (
            ('','队员','普通团战消灭对方全队即获胜。'),
            ('_commander','主帅','六人团战主帅额外增加1点体力上限，单独构成行动单元；主帅阵亡本队立即失败。'),
            ('_vanguard','先锋','六人团战中，两名先锋组成一个行动单元并连续行动，双方交替选择行动单元。'),
        ):teams.append(auxiliary('roles/'+key+suffix,name+' · '+label,'团战身份公开。'+description))
    groups.append(('队伍牌',teams));health=[]
    for maximum in range(3,6):
        for hp in range(maximum,-1,-1):
            health.append(auxiliary(f'health/{maximum}_{hp}',f'体力 {hp}／{maximum}',
                '降到0或以下进入濒死并依次询问救援；无人救回才会阵亡。弃牌阶段通常需将手牌弃至当前体力值。'))
    groups.append(('体力牌',health))
    groups.append(('牌背',[auxiliary('back','三国杀 · 牌背','隐藏尚未公开的牌面，不透露对方手牌。')]))
    models=[e['model'] for _,entries in groups for e in entries]
    assert len(models)==len(set(models))==72+len(HEROES)
    assert set(models)=={key for key in inspection['models'] if not key.startswith('public/')}
    assert sum(len([c for c in physical if c['key']==card['key']]) for card in CARDS.values())==160
    return groups


def make_dialog():
    body=[{'type':'minecraft:plain_message','width':440,'contents':{
        'text':f'按类别展示43种手牌、{len(HEROES)}名武将及全部身份、队伍、体力牌。鼠标悬停查看介绍；同名手牌合并，悬浮中列出整副160张牌的数量与花色点数。',
        'color':'gray'}}]
    for label,entries in sections():
        body.append({'type':'minecraft:plain_message','width':440,
                     'contents':{'text':label+'（'+str(len(entries))+'）','color':'aqua','bold':True}})
        columns=6 if entries[0]['step']==54 else 4
        for offset in range(0,len(entries),columns):
            row=entries[offset:offset+columns];extra=[]
            for strip in range(len(row[0]['parts'])):
                if strip:extra.append({'text':'\n'})
                for e in row:
                    extra.append({'text':e['parts'][strip],'font':e['font'],'color':'white','bold':False,'shadow_color':0,
                                  'hover_event':{'action':'show_text','value':e['tooltip']}})
            body.append({'type':'minecraft:plain_message','width':columns*row[0]['step']+8,
                         'contents':{'text':'','extra':extra}})
    return {'type':'minecraft:notice','title':{'text':'三国杀 · 卡牌图鉴','color':'gold'},
            'body':body,'action':{'label':{'text':'返回'},'width':200},
            'pause':False,'can_close_with_escape':True,'after_action':'close'}


def build():
    # Dialog registry entries require reopening the world in 26.2. Keep this
    # public, read-only catalog in command storage instead, rebuilt by /reload.
    dialog=make_dialog();body=dialog.pop('body');dialog['body']=[]
    lines=['data modify storage sanguosha:gallery dialog set value '+js(dialog)]
    for block in body:
        parts=block['contents'].pop('extra',None)
        if parts is not None:block['contents']['extra']=[]
        lines.append('data modify storage sanguosha:gallery dialog.body append value '+js(block))
        for part in parts or []:
            lines.append('data modify storage sanguosha:gallery dialog.body[-1].contents.extra append value '+js(part))
    put('gallery/data',lines)
    put('gallery/load',[
        'scoreboard objectives add sgs_gallery trigger','scoreboard players reset * sgs_gallery',
        'function sanguosha:gallery/data',
    ])
    put('gallery/receive',[
        'scoreboard players operation #gallery_request sgs_ctx = @s sgs_gallery',
        'scoreboard players set @s sgs_gallery 0','scoreboard players enable @s sgs_gallery',
        'execute if score #gallery_request sgs_ctx matches 3 run return run function sanguosha:gallery/back_settings',
        'execute if score #gallery_request sgs_ctx matches 4 run return run function sanguosha:gallery/back_rules',
        'execute unless score #gallery_request sgs_ctx matches 1..2 run return 0',
        'data modify storage sanguosha:gallery dialog.action set value '+js({'label':{'text':'返回设置'},'width':200,
            'action':{'type':'minecraft:run_command','command':'trigger sgs_gallery set 3'}}),
        'execute if score #gallery_request sgs_ctx matches 2 run data modify storage sanguosha:gallery dialog.action set value '+js({
            'label':{'text':'返回规则'},'width':200,'action':{'type':'minecraft:run_command','command':'trigger sgs_gallery set 4'}}),
        'function sanguosha:gallery/show with storage sanguosha:gallery',
    ])
    put('gallery/show','$dialog show @s $(dialog)')
    for name,tag,condition,endpoint in (
        ('settings','ct.settings_actor','{ct_state=0,ct_game=24}','settings/open'),
        ('rules','ct.rules_actor','{ct_game=24}','rules/show'),
    ):
        put('gallery/back_'+name,[
            'execute unless entity @s[tag=ct.player] run return 0',
            'scoreboard players operation #gallery_table sgs_ctx = @s ct_id',
            f'tag @a[tag={tag}] remove {tag}',f'tag @s add {tag}',
            f'execute as @e[type=minecraft:marker,tag=ct.controller,scores={condition}] if score @s ct_id = #gallery_table sgs_ctx at @s run function sanguosha:{endpoint}',
            f'tag @s remove {tag}',
        ])
    from build_sanguosha_experience import append
    append('system/load',['function sanguosha:gallery/load'])
    append('system/tick',['execute as @a[scores={sgs_gallery=1..}] run function sanguosha:gallery/receive'])
    # Remove only this generator's obsolete registry artifact, if present.
    (ROOT/'dialog/gallery.json').unlink(missing_ok=True)


if __name__=='__main__':build()
