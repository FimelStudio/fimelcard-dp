"""便携的选游界面与字体间距生成；复用仓库原图，不读取个人素材。"""
from i18n import read_text as i18n_read_text
from i18n import write_text as i18n_write_text, write_bytes as i18n_write_bytes
from pathlib import Path
import copy
import json
import re
import math

PACK=Path(__file__).resolve().parents[1]
ICON_COLUMNS=6
ICON_SIZE=72
ICON_GAP=4
ICON_PITCH=ICON_SIZE+ICON_GAP
ICON_ROW_WIDTH=ICON_COLUMNS*ICON_PITCH+10


def icon_font(row):
    return 'card:game_icons'+(f'/row_{row}' if row else '')


def grid_padding(rows):
    # Shifted bitmap baselines add four pixels between icon rows. Reserve their
    # bottom extent inside the widget so the close button cannot overlap them.
    return [{'text':'\n'+chr(0xEFFF),'font':'card:game_icons'}
            for _ in range(math.ceil(max(0,rows-1)*ICON_GAP/9))]


def build_fonts(pack=PACK):
    """Adjust font metrics only; every row keeps the existing PNG files."""
    from PIL import Image
    rp=Path(pack).parents[3]/'resourcepacks/fimelcard-rp'
    path=rp/'assets/card/font/game_icons.json'
    font=json.loads(path.read_text(encoding='utf8'))
    spaces=next(p for p in font['providers'] if p['type']=='space')['advances']
    spaces[chr(0xEFFF)]=0
    bitmaps=[p for p in font['providers'] if p['type']=='bitmap']
    for provider in bitmaps:
        namespace,file=provider['file'].split(':',1)
        with Image.open(rp/'assets'/namespace/'textures'/file).convert('RGBA') as image:
            height=image.height//len(provider['chars'])
            for row,chars in enumerate(provider['chars']):
                assert len(chars)==1
                box=image.crop((0,row*height,image.width,(row+1)*height)).getchannel('A').getbbox()
                advance=math.floor((box[2] if box else 0)*provider['height']/height+.5)+1
                game=ord(chars)-0xE600
                spaces[chr(0xE800+game)]=ICON_PITCH-advance
    path.write_bytes((json.dumps(font,ensure_ascii=False,indent=2)+'\n').encode('utf8'))
    # Negative ascent is supported by BitmapProvider. It changes drawing only;
    # the shared eight 9px strips and their horizontal advances stay intact.
    maximum=max(len(load_picker(pack,cap)['actions']) for cap in (4,8))
    for row in range(1,math.ceil(maximum/ICON_COLUMNS)):
        providers=copy.deepcopy(bitmaps)
        for provider in providers:provider['ascent']-=row*ICON_GAP
        providers.append({'type':'reference','id':'card:game_icons'})
        target=rp/f'assets/card/font/game_icons/row_{row}.json'
        target.parent.mkdir(parents=True,exist_ok=True)
        target.write_bytes((json.dumps({'providers':providers},ensure_ascii=False,indent=2)+'\n').encode('utf8'))


def game_number(action):
    match=re.search(r'\$\(p(\d+)\)',action.get('action',{}).get('command',''))
    return int(match[1]) if match else 100000


def load_picker(pack,capacity):
    """提供注册脚本使用的动作元数据；支持旧按钮和新的八切片图标。"""
    pack=Path(pack);path=pack/f'data/cardtable/function/menu/picker/show{capacity}.mcfunction'
    text=path.read_text(encoding='utf-8');current=json.loads(text[text.index('{'):])
    if 'actions' in current:return current
    backup=pack/f'docs/game-icons/picker{capacity}-original.json'
    meta=json.loads(i18n_read_text(backup, encoding='utf-8')) if backup.exists() else {'type':'minecraft:multi_action','columns':3,'pause':False,'exit_action':{'label':{'text':'取消'}}}
    actions={}
    for block in current.get('body',[]):
        for tile in block.get('contents',{}).get('extra',[]):
            click=tile.get('click_event',{});hover=tile.get('hover_event',{})
            if click.get('action')!='run_command':continue
            match=re.search(r'\$\(p(\d+)\)',click['command'])
            if not match:continue  # 顶部筛选文字也有 click_event，并非游戏入口。
            number=int(match[1])
            action=copy.deepcopy(next((entry for entry in meta.get('actions',[]) if game_number(entry)==number),{'width':150}))
            action['label']=copy.deepcopy(hover.get('value',hover.get('contents')))
            action['action']={'type':'minecraft:run_command','command':click['command']}
            number=game_number(action)
            if number in actions:assert actions[number]==action,'同图标不同切片提交值或悬停文本不一致'
            actions[number]=action
    assert actions,'图标窗口没有可识别的游戏动作'
    meta['title']=current['title'];meta['actions']=[actions[key] for key in sorted(actions)]
    return meta


def render_icons(meta):
    actions=meta['actions']
    from game_picker_filters import filter_rows
    from game_picker_about import entry_body
    rows=filter_rows()
    body=[entry_body(),{'type':'minecraft:plain_message','width':ICON_ROW_WIDTH,
        'contents':{'text':'','extra':[rows[0]['contents'],{'text':'\n'},rows[1]['contents'],{'text':'\n'},
            {'text':'点击图标选择游戏；悬停查看人数。','color':'gray'}]}}]
    extra=[]
    for row in range(0,len(actions),ICON_COLUMNS):
        if row:extra.append({'text':'\n'})
        for strip in range(8):
            for action in actions[row:row+ICON_COLUMNS]:
                game=game_number(action)
                assert 1<=game<64,'新编号超出当前图标字体编码范围，须先扩展字形协议'
                extra.append({'text':chr(0xE600+game*8+strip),'font':icon_font(row//ICON_COLUMNS),'color':'white','shadow_color':0,
                              'click_event':{'action':'run_command','command':action['action']['command']},
                              'hover_event':{'action':'show_text','value':action['label']}})
                extra.append({'text':chr(0xE800+game*8+strip),'font':'card:game_icons'})
            if strip<7:extra.append({'text':'\n'})
    extra.extend(grid_padding(math.ceil(len(actions)/ICON_COLUMNS)))
    body.append({'type':'minecraft:plain_message','width':ICON_ROW_WIDTH,'contents':{'text':'','extra':extra}})
    return {'type':'minecraft:notice','title':meta['title'],'body':body,
            'action':{'label':{'text':'取消'},'action':{'type':'minecraft:run_command','command':'trigger ct_ui_close set 1'}},
            'pause':False,'after_action':'none'}


def write_picker(pack,capacity,meta):
    pack=Path(pack);path=pack/f'data/cardtable/function/menu/picker/show{capacity}.mcfunction'
    text=path.read_text(encoding='utf-8');current=json.loads(text[text.index('{'):])
    meta=copy.deepcopy(meta);meta['actions'].sort(key=game_number)
    icon_mode=current.get('type')=='minecraft:notice'
    if icon_mode:
        backup=pack/f'docs/game-icons/picker{capacity}-original.json';backup.parent.mkdir(parents=True,exist_ok=True)
        i18n_write_text(backup, json.dumps(meta,ensure_ascii=False,separators=(',',':'))+'\n',encoding='utf-8')
    dialog=render_icons(meta) if icon_mode else meta
    i18n_write_text(path, '$dialog show @a[tag=ct.switch_actor,limit=1] '+json.dumps(dialog,ensure_ascii=False,separators=(',',':'))+'\n',encoding='utf-8')
    if icon_mode:
        from game_picker_filters import build_templates
        build_templates(pack,capacity,meta)


def set_label(pack,capacity,game,label):
    meta=load_picker(pack,capacity)
    entry=next(action for action in meta['actions'] if game_number(action)==game)
    entry['label']={'text':label};write_picker(pack,capacity,meta)


def build_picker(pack=PACK):
    """依据已提交的动作备份重建窗口；不生成或触碰任何纹理。"""
    for capacity in (4,8):
        source=Path(pack)/f'docs/game-icons/picker{capacity}-original.json'
        write_picker(pack,capacity,json.loads(i18n_read_text(source, encoding='utf-8')))
    from game_picker_filters import build_runtime
    build_runtime(pack)
    from game_picker_about import build
    build(pack)
    build_fonts(pack)


if __name__=='__main__':
    build_picker()
    print('已重建四人桌与八人桌图标窗口；复用原图，横向与纵向边缘间距均为4像素。')
