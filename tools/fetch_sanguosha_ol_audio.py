"""Fetch only the twenty new generals' OL voices from the official game CDN.

The OL wiki supplies named skill/actor mappings; audio itself is downloaded
from web.sanguosha.com. Existing twenty-five generals are never replaced.
"""
from pathlib import Path
import concurrent.futures,hashlib,html,json,re,time,urllib.parse,urllib.request
from bs4 import BeautifulSoup
from sanguosha_catalog import HEROES,SKILLS
from sanguosha_codegen import RP

ROOT=RP/'.source/sanguosha'
NEW=HEROES[25:]
OLD_SKILLS={s['key'] for h in HEROES[:25] for s in h['skills']}


def fetch(url):
    for attempt in range(3):
        try:
            request=urllib.request.Request(url,headers={'User-Agent':'Mozilla/5.0','Referer':'https://web.sanguosha.com/'})
            return urllib.request.urlopen(request,timeout=30).read()
        except Exception:
            if attempt==2:raise
            time.sleep(1)


def general(hero):
    page='https://wiki.biligame.com/sgsol/'+urllib.parse.quote(hero['name'])
    cache=ROOT/'ol/pages'/(hero['key']+'.html');cache.parent.mkdir(parents=True,exist_ok=True)
    if not cache.exists():cache.write_bytes(fetch(page))
    soup=BeautifulSoup(cache.read_bytes(),'html.parser')
    names={s['name']:s['key'] for s in hero['skills'] if s['key'] not in OLD_SKILLS}
    if hero['key']=='sunce':names.update({'☆英姿':'sunce_yingzi','☆英魂':'sunce_yinghun'})
    if hero['key']=='jiangwei':names['☆观星']='jiangwei_guanxing'
    names['阵亡']='death/'+hero['key']
    groups={key:[] for key in names.values()}
    for row in soup.select('div.flex-container'):
        label=row.select_one('.basic-info-row-label')
        if not label:continue
        name=label.get_text('',strip=True)
        if name not in names:continue
        for audio in row.select('[data-src]'):
            url=html.unescape(audio['data-src'])
            if not re.match(r'https://web\.sanguosha\.com/220/[^\s]+\.mp3$',url):continue
            group=groups[names[name]]
            if url not in group:group.append(url)
    records=[]
    for key,urls in groups.items():
        # First named row is the default art voice. Never mix skin rows.
        limit=1 if key.startswith('death/') else 2
        for index,url in enumerate(urls[:limit],1):
            relative=key if key.startswith('death/') else 'skill/'+key+str(index)
            path=ROOT/'ol'/('audio/'+relative+'.mp3');path.parent.mkdir(parents=True,exist_ok=True)
            if not path.exists():path.write_bytes(fetch(url))
            content=path.read_bytes()
            if len(content)<256 or content.lstrip().startswith(b'<'):raise ValueError('Not an audio file: '+url)
            records.append(dict(hero=hero['key'],skill=key,source=url,reference=page,
                                path=path.relative_to(ROOT).as_posix(),destination=relative+'.ogg',
                                sha256=hashlib.sha256(content).hexdigest()))
    if not groups['death/'+hero['key']]:raise ValueError('Missing OL death voice: '+hero['name'])
    missing=[name for name,key in names.items() if not groups[key] and name!='阵亡']
    return records,dict(hero=hero['key'],without_voice=missing)


def main():
    records=[];notes=[]
    with concurrent.futures.ThreadPoolExecutor(max_workers=4) as pool:
        for assets,note in pool.map(general,NEW):
            records+=assets;notes.append(note);print(note,flush=True)
    manifest=dict(game='三国杀 OL',scope='new_generals_only',
                  attribution='配音版权归游卡及原权利人所有；武将与技能映射参考三国杀OL BWIKI，音频来自官方游戏CDN。',
                  assets=records,notes=notes)
    (ROOT/'ol_audio_sources.json').write_text(json.dumps(manifest,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
    print(json.dumps({'generals':len(NEW),'voices':len(records),'notes':notes},ensure_ascii=False),flush=True)


if __name__=='__main__':main()
