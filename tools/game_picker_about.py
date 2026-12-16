"""选游作者入口与网站按钮；使用普通玩家trigger，返回时保留私人筛选。"""
from pathlib import Path
import json
import i18n

PACK=Path(__file__).resolve().parents[1]
FONT='card:authors'
KEYS=set()
LINKS=(
    ('studio','工作室作品','Studio works','https://studiofimel.com/works','\ue901'),
    ('qq','加入 QQ 群','Join QQ group','https://qm.qq.com/q/WVvNr3OocQ','\ue902'),
    ('discord','加入 Discord','Join Discord','https://discord.gg/FNPQY5wCGS','\ue903'),
    ('bilibili','关注 B 站','Follow on Bilibili','https://space.bilibili.com/313686648','\ue904'),
)


def tr(zh,en):
    record=i18n.entry('cardtable',zh,'menu/picker/about')
    if not record['en_us']:
        record['en_us']=en;i18n._dirty=True
    KEYS.add(record['key'])
    return {'translate':record['key'],'fallback':zh}


def js(value):return json.dumps(value,ensure_ascii=False,separators=(',',':'))


def player_head(name):
    return {'object':'player','player':{'name':name},'hat':True,'color':'white','shadow_color':0}


def entry_body():
    from game_picker_ui import ICON_ROW_WIDTH
    return {'type':'minecraft:plain_message','width':ICON_ROW_WIDTH,'contents':{
        **tr('数据包作者：Fimel Studio','Datapack by Fimel Studio'),'color':'white','underlined':True,
        'hover_event':{'action':'show_text','value':{
            **tr('了解作者、查看作品，或加入社区反馈问题。','Meet the authors, browse our work, or join the community to share feedback.'),'color':'yellow'}},
        'click_event':{'action':'run_command','command':'trigger ct_game_pick set $(about)'}}}


def dialog():
    from game_picker_ui import ICON_ROW_WIDTH
    return {'type':'minecraft:multi_action','title':tr('关于作者 · Fimel Studio','About the authors · Fimel Studio'),
        'body':[
            {'type':'minecraft:plain_message','width':ICON_ROW_WIDTH,
             'contents':{'text':'\ue900\n\uefff\n\uefff\n\uefff\n\uefff','font':FONT,'color':'white','shadow_color':0}},
            {'type':'minecraft:plain_message','width':ICON_ROW_WIDTH,'contents':{
                'text':'','extra':[
                    {**tr('Fimel Card · 数据包制作','Fimel Card · Datapack creators'),'color':'gold'},
                    {'text':'\n'},player_head('YYYlong'),{'text':' '},
                    {**tr('歪浪Ylong','歪浪Ylong'),'color':'white'},{'text':'  ·  '},
                    player_head('crystal215'),{'text':' '},
                    {**tr('水晶Cesmos','水晶Cesmos'),'color':'white'},{'text':'\n'},
                    {**tr('建筑与美术：','Building & art: '),'color':'white'},
                    player_head('chengzi_bucheng'),{'text':' '},
                    {**tr('橙子炒面包','橙子炒面包'),'color':'white'},{'text':'\n'},
                    {**tr('由 Fimel Studio 共同制作与维护。','Created and maintained together by Fimel Studio.'),'color':'white'}]}},
            {'type':'minecraft:plain_message','width':ICON_ROW_WIDTH,'contents':{
                **tr('欢迎到工作室作品页看看我们的其他作品。\n遇到 Bug、有建议或想交流玩法，欢迎加入 QQ 群或 Discord。\n喜欢这个数据包的话，也欢迎关注我们的 B 站账号！',
                     'Visit our studio page to discover more of our work.\nJoin QQ or Discord to report bugs, share ideas, or chat about the games.\nEnjoying the datapack? Follow us on Bilibili!'),'color':'white'}},
        ],'columns':2,'actions':[
            {'label':{'text':'','extra':[
                {'text':glyph,'font':FONT,'color':'white','shadow_color':0},{**tr(zh,en),'color':'white'}]},
             'width':210,'action':{'type':'minecraft:open_url','url':url}}
            for _,zh,en,url,glyph in LINKS],
        'exit_action':{'label':tr('返回选游','Back to game selection'),'width':210,
            'action':{'type':'minecraft:run_command','command':'trigger ct_game_pick set $(back)'}},
        'pause':False,'can_close_with_escape':True,'after_action':'none'}


def build(pack=PACK):
    root=Path(pack)/'data/cardtable/function/menu/picker'
    def put(name,lines):
        i18n.write_text(root/(name+'.mcfunction'),'\n'.join(lines)+'\n',encoding='utf8',newline='\n')
    put('about_open',[
        '# 玩家执行；新nonce废弃上一页点击，保留本人的两项筛选。',
        'scoreboard players add #pick_nonce ct_ctx 100',
        'execute if score #pick_nonce ct_ctx matches 2000000000.. run scoreboard players set #pick_nonce ct_ctx 10',
        'scoreboard players operation @s ct_pick_base = #pick_nonce ct_ctx',
        'scoreboard players operation #pick_button ct_ctx = #pick_nonce ct_ctx',
        'scoreboard players add #pick_button ct_ctx 50',
        'execute store result storage cardtable:picker_about back int 1 run scoreboard players get #pick_button ct_ctx',
        'scoreboard players set @s ct_game_pick 0','scoreboard players enable @s ct_game_pick',
        'scoreboard players set @s ct_ui_close 0','scoreboard players enable @s ct_ui_close',
        'function cardtable:menu/picker/about_show with storage cardtable:picker_about',
        'tag @e[tag=ct.switch_controller] remove ct.switch_controller',
    ])
    put('about_show',['$dialog show @s '+js(dialog())])
    path=root/'open.mcfunction';text=path.read_text(encoding='utf8')
    if 'cardtable:picker about int 1' not in text:
        anchor='function cardtable:menu/picker/filters with storage cardtable:picker'
        text=text.replace(anchor,'\n'.join([
            'scoreboard players operation #pick_button ct_ctx = #pick_nonce ct_ctx',
            'scoreboard players add #pick_button ct_ctx 49',
            'execute store result storage cardtable:picker about int 1 run scoreboard players get #pick_button ct_ctx',anchor]))
        i18n.write_text(path,text,encoding='utf8',newline='\n')
    path=root/'handle.mcfunction';text=path.read_text(encoding='utf8')
    anchor='execute unless score #pick_valid ct_ctx matches 1 run return run function cardtable:menu/picker/invalid'
    if 'matches 49..50 run scoreboard players set #pick_valid' not in text:
        text=text.replace(anchor,'execute if score #pick_choice ct_ctx matches 49..50 run scoreboard players set #pick_valid ct_ctx 1\n'+anchor)
    anchor='execute if score #pick_choice ct_ctx matches 30..48 run return run function cardtable:menu/picker/apply_filter'
    if 'run return run function cardtable:menu/picker/about_open' not in text:
        text=text.replace(anchor,'\n'.join([
            'execute if score #pick_choice ct_ctx matches 49 run return run function cardtable:menu/picker/about_open',
            'execute if score #pick_choice ct_ctx matches 50 run return run function cardtable:menu/picker/apply_filter',anchor]))
    i18n.write_text(path,text,encoding='utf8',newline='\n')
    i18n.flush()
    for locale in ('zh_cn','en_us'):
        path=i18n.RP/f'assets/card/lang/{locale}.json'
        language=json.loads(path.read_text(encoding='utf8'))
        for record in i18n.catalog():
            if record['key'] in KEYS:language[record['key']]=i18n.language_template(record,locale)
        ordered={key:value for key,value in language.items() if not key.startswith('fimel_card.')}
        ordered.update((record['key'],language[record['key']]) for record in sorted(i18n.catalog(),key=i18n.sort_key) if record['key'] in language)
        ordered.update((key,value) for key,value in language.items() if key not in ordered)
        path.write_bytes((json.dumps(ordered,ensure_ascii=False,indent=2)+'\n').encode('utf8'))


if __name__=='__main__':build()
