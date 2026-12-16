"""Verify composed cards with vanilla client widgets and real line wrapping."""
from functools import lru_cache
from pathlib import Path
import argparse,json,math,re,subprocess,tempfile
from PIL import Image
from boardgame_assets import RP,PACK
from build_love_letter_shared import fragments
from sanguosha_catalog import HEROES


@lru_cache(None)
def metrics(identifier):
    namespace,name=identifier.split(':',1)
    path=RP/'assets'/namespace/'font'/(name+'.json')
    result={'advances':{},'bitmaps':{}}
    if identifier=='minecraft:default':
        # Only the original 3-space inter-card gap is used from this font.
        result['advances']['32']=4
        return result
    for provider in json.loads(path.read_text(encoding='utf8'))['providers']:
        if provider['type']=='space':
            for char,advance in provider['advances'].items():result['advances'].setdefault(str(ord(char)),advance)
        elif provider['type']=='bitmap':
            ns,file=provider['file'].split(':',1)
            with Image.open(RP/'assets'/ns/'textures'/file).convert('RGBA') as image:
                rows=provider['chars'];w=image.width//len(rows[0]);h=image.height//len(rows)
                for y,row in enumerate(rows):
                    for x,char in enumerate(row):
                        if char=='\0':continue
                        box=image.crop((x*w,y*h,(x+1)*w,(y+1)*h)).getchannel('A').getbbox()
                        key=str(ord(char));result['advances'].setdefault(key,math.floor((box[2] if box else 0)*provider['height']/h+.5)+1)
                        result['bitmaps'].setdefault(key,{'top':7-provider['ascent'],'height':provider['height']})
        elif provider['type']=='reference' and provider['id'].startswith('card:game_icons'):
            referenced=metrics(provider['id'])
            for key in ('advances','bitmaps'):
                for char,value in referenced[key].items():result[key].setdefault(char,value)
        elif provider['type']=='unihex':
            assert provider['size_overrides']==[{'from':'\0','to':'\uffff','left':0,'right':15}]
            result['fallback']=9
    return result


def fixture():
    cases=[];fonts={'minecraft:default':metrics('minecraft:default')}
    def body_width(function):
        text=(PACK/'data'/(function+'.mcfunction')).read_text(encoding='utf8')
        line=next(line for line in text.splitlines() if 'plain_message' in line)
        return int(re.search(r'"?width"?\s*:\s*(\d+)',line)[1])
    widths={'hand':body_width('sanguosha/function/ui/card_grid'),
            'hero':body_width('sanguosha/function/ui/prompt_hero'),
            'back':body_width('sanguosha/function/ui/zone_row'),
            'love_letter':body_width('love_letter/function/ui/show')}
    def add(name,body,lines,row_width,bitmap_x,**extra):
        cases.append({'name':name,**body,'lines':lines,'row_width':row_width,'bitmap_x':bitmap_x,**extra})
    languages={locale:json.loads((RP/f'assets/card/lang/{locale}.json').read_text(encoding='utf8')) for locale in ('zh_cn','en_us','ja_jp')}
    def resolve(value,language):
        if isinstance(value,list):return [resolve(v,language) for v in value]
        if not isinstance(value,dict):return value
        value={k:resolve(v,language) for k,v in value.items()}
        if 'translate' in value:
            value['text']=language.get(value.pop('translate'),value.get('fallback',''))
            value.pop('fallback',None);value.pop('with',None)
        return value
    panels=list((PACK/'data/sanguosha/function/inspect/images').rglob('*.mcfunction'))
    panels+=list((PACK/'data/sanguosha/function/ddz').glob('panel_*.mcfunction'))
    for path in sorted(panels):
        from compact_game_functions import expand
        command=next(line for line in expand(path).splitlines() if 'dialog.body append value ' in line)
        original=json.loads(command.split('dialog.body append value ',1)[1]);original.pop('type')
        for locale,language in languages.items():
            body=resolve(original,language)
            text=''.join(component.get('text','') for component in body['contents']['extra'])
            rows=text.count('\n')+1
            image=[0,0] if path.parent.name=='public' else [0]
            add('inspect/'+locale+'/'+path.stem+'/'+path.parent.name,body,rows,434,image,bitmap_x_rows=[image if n<16 else [] for n in range(rows)])
    fonts['card:sanguosha/inspect_text']=metrics('card:sanguosha/inspect_text')
    manifest=json.loads((RP/'.source/sanguosha/glyph_manifest.json').read_text(encoding='utf8'))
    def grid(name,font,parts,count,step,layered=False,selected=None):
        fonts[font]=metrics(font);extra=[]
        for row in range(len(parts)):
            for column in range(count):
                if selected:
                    current=selected[column%len(selected)];fonts[current]=metrics(current)
                else:current=font
                extra.append({'text':parts[row],'font':current,'color':'white','bold':False,'shadow_color':0})
                if selected:extra.append({'text':'   ','font':'minecraft:default'})
            if row+1<len(parts):extra.append({'text':'\n'})
        positions=[]
        for column in range(count):
            positions.append(column*step)
            if layered or selected and selected[column%len(selected)].endswith('_selected'):positions.append(column*step)
        add(name,{'width':widths[name.split('/')[0]],'contents':{'text':'','extra':extra}},len(parts),count*step,positions)
    fonts['card:sanguosha/inspect']=metrics('card:sanguosha/inspect')
    for key,parts in manifest['dialog']['fragments'].items():
        for count in range(1,7):grid('hand/'+key+'/'+str(count),'card:sanguosha/dialog',parts,count,54,layered=True)
    for index in range(len(HEROES)):
        parts=[chr(0xEC00+index*8+j)+chr(0xEE00+index*8+j) for j in range(8)]
        for count in range(1,7):grid('hero/'+str(index)+'/'+str(count),'card:sanguosha/hero_dialog',parts,count,54)
    for count in range(1,9):
        grid('back/'+str(count),'card:sanguosha/back_dialog',[chr(0xE100+j)+chr(0xF100+j) for j in range(8)],count,54)
    for index in range(10):
        for count in range(1,4):
            for chosen in range(2):
                selection=['card:love_letter/dialog'+('_selected' if (i+chosen)%2 else '') for i in range(count)]
                grid('love_letter/'+str(index)+'/'+str(count)+'/'+str(chosen),'card:love_letter/dialog',fragments(index),count,49,selected=selection)
    from game_picker_ui import render_icons,icon_font,ICON_PITCH,ICON_GAP,ICON_SIZE
    for capacity in (4,8):
        meta=json.loads((PACK/f'docs/game-icons/picker{capacity}-original.json').read_text(encoding='utf8'))
        # Include one partial final row and a single filtered row.
        for count in (2,7,19,24):
            current={**meta,'actions':meta['actions'][:count]}
            body=render_icons(current)['body'][-1];body.pop('type')
            groups=math.ceil(count/6);xs=[];ys=[]
            for row in range(groups):
                font=icon_font(row);fonts[font]=metrics(font)
                columns=min(6,count-row*6)
                # A partial last row is centered independently by vanilla.
                x=[(6-columns)*ICON_PITCH/2+c*ICON_PITCH for c in range(columns)]
                for strip in range(8):
                    xs.append(x);ys.append([row*(ICON_SIZE+ICON_GAP)+strip*9-1]*columns)
            for _ in range(math.ceil((groups-1)*ICON_GAP/9)):
                xs.append([]);ys.append([])
            add(f'picker/{capacity}/{count}',body,len(xs),6*ICON_PITCH,[],bitmap_x_rows=xs,bitmap_y_rows=ys)
    gallery=None
    for line in (PACK/'data/sanguosha/function/gallery/data.mcfunction').read_text(encoding='utf8').splitlines():
        if 'dialog set value ' in line:gallery=json.loads(line.split('dialog set value ',1)[1])
        elif 'dialog.body append value ' in line:gallery['body'].append(json.loads(line.split('dialog.body append value ',1)[1]))
        elif 'dialog.body[-1].contents.extra append value ' in line:
            gallery['body'][-1]['contents']['extra'].append(json.loads(line.split('dialog.body[-1].contents.extra append value ',1)[1]))
    assert gallery is not None
    for index,block in enumerate(gallery['body']):
        pieces=block.get('contents',{}).get('extra',[])
        images=[part for part in pieces if part.get('font','').startswith('card:sanguosha/')]
        if not images:continue
        for part in images:fonts[part['font']]=metrics(part['font'])
        rows=16 if images[0]['font'].endswith('/inspect') else 8
        step=110 if rows==16 else 54
        count=len(images)//rows
        add('gallery/'+str(index),{'width':block['width'],'contents':block['contents']},rows,count*step,[n*step for n in range(count)])
    from game_picker_about import dialog as author_dialog
    fonts['card:authors']=metrics('card:authors')
    logo=author_dialog()['body'][0].copy();logo.pop('type')
    width=fonts['card:authors']['advances'][str(0xE900)]
    add('authors/studio_logo',logo,5,width,[],bitmap_x_rows=[[0],[],[],[],[]])
    return {'fonts':fonts,'cases':cases}


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--java',type=Path,default=Path.home()/'AppData/Roaming/.minecraft/runtime/java-runtime-epsilon/bin/java.exe')
    parser.add_argument('--output',type=Path)
    args=parser.parse_args();output=args.output or Path(tempfile.mkdtemp(prefix='fimel-dialog-layout-'))
    output.mkdir(parents=True,exist_ok=True)
    source=fixture();(output/'input.json').write_bytes(json.dumps(source,ensure_ascii=False).encode('utf8'))
    version=PACK.parents[3];minecraft=version.parents[1]
    metadata=json.loads((version/(version.name+'.json')).read_text(encoding='utf-8-sig'))
    classpath=[version/(version.name+'.jar')]
    for library in metadata['libraries']:
        path=library.get('downloads',{}).get('artifact',{}).get('path')
        if path and (minecraft/'libraries'/path).is_file():classpath.append(minecraft/'libraries'/path)
    classes=output/'classes';classes.mkdir(exist_ok=True)
    def arguments(name,values):
        path=output/name;path.write_bytes(('\n'.join('"'+str(v).replace('\\','\\\\').replace('"','\\"')+'"' for v in values)+'\n').encode('utf8'));return '@'+str(path)
    compile_args=arguments('javac.args',['-encoding','UTF-8','-cp',';'.join(map(str,classpath)),'-d',classes,PACK/'tools/native/client/DialogGlyphLayoutTest.java'])
    subprocess.run([str(args.java.with_name('javac.exe')),compile_args],check=True)
    run_args=arguments('java.args',['-Djava.awt.headless=true','-Dfile.encoding=UTF-8','-cp',';'.join(map(str,[classes,*classpath])),'DialogGlyphLayoutTest',output/'input.json',output/'result.json'])
    with (output/'game.log').open('w',encoding='utf8') as log:
        result=subprocess.run([str(args.java),run_args],stdout=log,stderr=subprocess.STDOUT,cwd=output,timeout=60)
    if result.returncode:
        print((output/'game.log').read_text(encoding='utf8',errors='replace')[-6000:]);raise SystemExit(result.returncode)
    print((output/'result.json').read_text(encoding='utf8').strip());print('Native client layout fixture:',output)


if __name__=='__main__':main()
