"""按固定提交下载三国杀公开素材；逐文件校验 Git blob，记录来源与缺失。

只取本游戏需要的插画、UI 和 Ogg；不复制上游引擎实现。
可通过 --proxy 使用现有网络代理，默认遵循 curl 的网络配置。
"""
from pathlib import Path
import argparse
import concurrent.futures
import hashlib
import json
import subprocess
import tempfile
from sanguosha_catalog import CARDS, HEROES, SKILLS

PACK=Path(__file__).resolve().parents[1]
RP=PACK.parents[3]/'resourcepacks/fimelcard-rp'
COMMIT='e8768851bd8054db9fd1b63cd6f1feca813590d7'
REPO='Mogara/QSanguosha-v2'
ROOT=RP/'.source/sanguosha'
IDENTITIES={
    'lord':('8/8d/c6p832fjtszwmsh6cyqewvs94xteil8','8b5ec18970c3ed2dee246d12edd17078968839c196db82acde5116464cf9fb39'),
    'loyalist':('8/80/1ytusn2wlgbt3ti7s5v783l5jfzk9nq','baf26d0a51045fcfcecdc92754ca58c6eb81a15adf44662e411dca036a665b8c'),
    'rebel':('5/55/7p25bhkc3y3y6ncpcic2egl41ufa43g','c36d5e97ef1bc63350a8815106b9b502f1ef11ddcdf45fb1c3ec73ecbff814c1'),
    'renegade':('d/da/5ahltzor6gab8vnvd0e4kfp9lz700qn','1442ba557186404ba7fd2146c6f1708f02c34a66050d810a1ae4e0f0ebce39ec'),
    'unknown':('d/db/mr9sczv7m7kri8lk6efxncrw0rln4bp','04eee16358c1da4705d6e1f97fbc3bd738eacad3c36fb71c88e2c24ddf77f581'),
}


def fetch_identities(common):
    """校验并保存原版四张身份牌和身份牌背，不以角色小图标代替。"""
    records=[]
    for key,(remote,digest) in IDENTITIES.items():
        target=ROOT/f'upstream/identity/{key}.png'
        target.parent.mkdir(parents=True,exist_ok=True)
        url=f'https://patchwiki.biligame.com/images/tg/{remote}.png'
        if not target.is_file() or hashlib.sha256(target.read_bytes()).hexdigest()!=digest:
            with tempfile.NamedTemporaryFile(delete=False,suffix='.png') as temporary:temp=Path(temporary.name)
            try:
                subprocess.run(common+['-o',str(temp),url],check=True)
                content=temp.read_bytes()
                if hashlib.sha256(content).hexdigest()!=digest:
                    raise ValueError(f'Identity source checksum changed: {key}')
                target.write_bytes(content)
            finally:temp.unlink(missing_ok=True)
        records.append({'path':f'identity/{key}.png','source':url,'sha256':digest,'status':'verified'})
    manifest={'source_page':'https://wiki.biligame.com/tg/三国杀',
              'official_reference':'https://www.yokaverse.com/sanguoshakapaijieshao/',
              'attribution':'原版三国杀身份牌美术归游卡／原权利人；BWIKI为公开获取来源，不随项目代码许可证重新授权。',
              'adaptation':'完整保留牌面和牌背，仅缩放至共享牌模型使用的256×368纹理。',
              'assets':records}
    (ROOT/'identity_sources.json').write_text(json.dumps(manifest,ensure_ascii=False,indent=2)+'\n',encoding='utf8')


def blob_hash(content):
    return hashlib.sha1(f'blob {len(content)}\0'.encode()+content).hexdigest()


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--proxy')
    parser.add_argument('--tree',type=Path)
    args=parser.parse_args()
    ROOT.mkdir(parents=True,exist_ok=True)
    overrides=json.loads((ROOT/'audio_overrides.json').read_text(encoding='utf8'))
    common=['curl.exe','--ssl-no-revoke','--silent','--show-error','--fail','--location','--connect-timeout','8','--max-time','25','--retry','2','--retry-all-errors','--retry-delay','1']
    if args.proxy:common+=['--proxy',args.proxy]
    fetch_identities(common)
    tree=ROOT/'upstream_tree.json'
    if args.tree:tree.write_bytes(args.tree.read_bytes())
    if not tree.exists():
        subprocess.run(common+['-o',str(tree),f'https://api.github.com/repos/{REPO}/git/trees/{COMMIT}?recursive=1'],check=True)
    data=json.loads(tree.read_text(encoding='utf8'))
    assert data['sha']==COMMIT and not data.get('truncated')
    rows={r['path']:r for r in data['tree'] if r['type']=='blob'}
    wanted=set()
    for key in CARDS:
        wanted.update((f'image/card/{key}.png',f'image/big-card/{key}.png'))
    wanted.update(f'image/fullskin/generals/full/{h["key"]}.png' for h in HEROES)
    wanted.update(f'audio/death/{h["key"]}.ogg' for h in HEROES[:25])
    # Additional generals use OL's official CDN, fetched separately.
    for skill in {s['key'] for h in HEROES[:25] for s in h['skills']}:
        wanted.update(p for p in rows if p.startswith('audio/skill/'+skill) and p.endswith('.ogg') and p.rsplit('/',1)[-1][:-4].removeprefix(skill) in ('','1','2','3'))
    for key in ('slash','jink','peach','analeptic','fire_slash','thunder_slash','duel','dismantlement','snatch','ex_nihilo','savage_assault','archery_attack','god_salvation','amazing_grace','collateral','nullification','fire_attack','iron_chain','indulgence','supply_shortage','lightning'):
        wanted.update(f'audio/card/{gender}/{key}.ogg' for gender in ('male','female'))
    wanted.update(f'audio/card/common/{key}.ogg' for key in ('armor','chain','horse','weapon'))
    wanted.update(p for p in rows if p.startswith('audio/equip/') and p.endswith('.ogg'))
    wanted.update(f'audio/system/{key}.ogg' for key in ('background','prelude','win','lose','hplost','injure1','injure2','injure3'))
    wanted.update(f'image/system/roles/{key}.png' for key in ('lord','loyalist','rebel','renegade','unknown'))
    wanted.update(f'image/system/cardsuit/{key}.png' for key in ('spade','heart','club','diamond'))
    wanted.update(f'image/fullskin/system/magatamas/{key}.png' for key in ('0','1','2','3','4','5','bg1','bg2','bg3','bg4','bg5'))
    wanted.update(('image/system/card-back.png','image/system/chain.png','image/fullskin/generals/faceturned.png','image/system/backdrop/default.jpg'))
    wanted.difference_update(overrides['excluded'])
    def download(path):
        target=ROOT/'upstream'/path
        if path in overrides['replacements']:
            local=overrides['replacements'][path]
            valid=target.is_file() and hashlib.sha256(target.read_bytes()).hexdigest()==local['sha256']
            return dict(local,path=path,status='verified' if valid else 'local_source_missing_or_changed')
        row=rows.get(path)
        record={'path':path,'source':f'https://github.com/{REPO}/blob/{COMMIT}/{path}'}
        if not row:return dict(record,status='not_in_upstream')
        target.parent.mkdir(parents=True,exist_ok=True)
        if target.is_file() and blob_hash(target.read_bytes())==row['sha']:
            return dict(record,status='verified',sha256=hashlib.sha256(target.read_bytes()).hexdigest())
        # Download atomically: an interrupted fetch must not replace a good file.
        with tempfile.NamedTemporaryFile(delete=False,suffix=target.suffix) as temporary:temp=Path(temporary.name)
        result=subprocess.run(common+['-o',str(temp),f'https://raw.githubusercontent.com/{REPO}/{COMMIT}/{path}'],capture_output=True)
        content=temp.read_bytes()
        temp.unlink()
        if result.returncode or blob_hash(content)!=row['sha']:
            return dict(record,status='download_failed',error=result.stderr.decode('utf8',errors='replace')[-300:])
        target.write_bytes(content)
        return dict(record,status='verified',sha256=hashlib.sha256(content).hexdigest())
    results=[]
    with concurrent.futures.ThreadPoolExecutor(max_workers=6) as pool:
        for record in pool.map(download,sorted(wanted)):
            results.append(record)
            if len(results)%25==0:print(f'素材下载 {len(results)}/{len(wanted)}',flush=True)
    manifest={'upstream':f'https://github.com/{REPO}','commit':COMMIT,
              'attribution':'三国杀原作、美术、音乐与配音归游卡／原权利人；QSanguosha 公开素材仅为获取来源。素材不随 Fimel Card 代码许可证重新授权。',
              'assets':results}
    (ROOT/'asset_sources.json').write_text(json.dumps(manifest,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
    missing=[r['path'] for r in results if r['status']!='verified']
    print(json.dumps({'requested':len(results),'verified':len(results)-len(missing),'missing':missing},ensure_ascii=False),flush=True)


if __name__=='__main__':main()
