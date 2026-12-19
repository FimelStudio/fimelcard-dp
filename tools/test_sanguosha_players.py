"""使用原版 GameTest 的真实 ServerPlayer 测试快捷栏、Q/F、窗口及完整双人对局。

Java 测试入口只在临时进程注册，不修改 Minecraft、模组或玩家存档。
"""
from pathlib import Path
import argparse,json,re,shutil,subprocess,tempfile,time
from sanguosha_codegen import PACK


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--minecraft-root',type=Path,default=Path('D:/PCL2/MinecraftPcl'))
    parser.add_argument('--version',default='26.2-Fabric_0.19.3')
    parser.add_argument('--java',type=Path,default=Path.home()/'AppData/Roaming/.minecraft/runtime/java-runtime-epsilon/bin/java.exe')
    parser.add_argument('--reuse',type=Path)
    parser.add_argument('--suite',choices=('sanguosha','picker','avalon','landlord','catan'),default='sanguosha',help='复用原版玩家夹具验证交互与结算。')
    parser.add_argument('--common-dialogs',action='store_true',help='Also run the independent legacy dialog smoke tests for other games.')
    args=parser.parse_args()
    output=args.reuse.resolve() if args.reuse else Path(tempfile.mkdtemp(prefix='fimel-sgs-players-'))
    if args.reuse and (not output.name.startswith('fimel-sgs-players-') or not (output/'result.json').is_file()):
        raise ValueError('Only completed disposable player fixtures may be reused.')
    if args.reuse:
        universe=(output/'universe').resolve()
        if not universe.is_relative_to(output):raise ValueError('Disposable world escaped temporary directory')
        if universe.exists():shutil.rmtree(universe)
    target=output/'packs/fimel_cards';target.mkdir(parents=True,exist_ok=True)
    if args.reuse:
        for namespace in ('sanguosha','cardtable','minecraft','sgs_playtest','uno','doudizhu','skull','catan','magical_athlete','avalon'):
            disposable=(target/'data'/namespace).resolve()
            if not disposable.is_relative_to(output):raise ValueError('Fixture escaped temporary directory')
            if disposable.exists():shutil.rmtree(disposable)
            source=PACK/'data'/namespace
            if source.exists():shutil.copytree(source,disposable)
    else:shutil.copytree(PACK/'data',target/'data')
    shutil.copy2(PACK/'pack.mcmeta',target/'pack.mcmeta')
    def write(name,value):
        p=target/'data/sgs_playtest'/name;p.parent.mkdir(parents=True,exist_ok=True)
        p.write_text(json.dumps(value) if isinstance(value,dict) else value,encoding='utf8')
    write('function/setup.mcfunction','gamerule minecraft:max_command_sequence_length 1000000\n')
    write('test_environment/players.json',{'type':'minecraft:function','setup':'sgs_playtest:setup'})
    write('test_instance/players.json',{'type':'minecraft:function','environment':'sgs_playtest:players','function':'sgs_playtest:players','max_ticks':600,'required':True,'setup_ticks':40,'structure':'minecraft:empty'})
    launch=args.minecraft_root/'versions'/args.version/(args.version+'.json')
    metadata=json.loads(launch.read_text(encoding='utf-8-sig'));classpath=[launch.with_suffix('.jar')]
    for library in metadata['libraries']:
        path=library.get('downloads',{}).get('artifact',{}).get('path')
        if path and (args.minecraft_root/'libraries'/path).is_file():classpath.append(args.minecraft_root/'libraries'/path)
    classes=output/'classes';classes.mkdir(exist_ok=True)
    def argfile(name,options):
        p=output/name;p.write_text('\n'.join('"'+str(s).replace('\\','\\\\').replace('"','\\"')+'"' for s in options),encoding='utf8');return p
    sources=[PACK/'tools/native/sanguosha/SanguoshaPlayTest.java']
    if args.suite=='picker':sources.append(PACK/'tools/native/sanguosha/GamePickerPlayTest.java')
    if args.suite=='avalon':sources.append(PACK/'tools/native/sanguosha/AvalonResultPlayTest.java')
    if args.suite=='landlord':sources.append(PACK/'tools/native/sanguosha/LandlordPlayTest.java')
    if args.suite=='catan':sources.append(PACK/'tools/native/sanguosha/CatanPlayTest.java')
    compile_args=argfile('javac-args.txt',['-encoding','UTF-8','-classpath',';'.join(map(str,classpath)),'-d',classes,*sources])
    compiled=subprocess.run([str(args.java.with_name('javac.exe')),'@'+str(compile_args)],capture_output=True,text=True,encoding='utf8',errors='replace')
    if compiled.returncode:
        print(compiled.stdout+compiled.stderr);return compiled.returncode
    entry={'picker':'GamePickerPlayTest','avalon':'AvalonResultPlayTest','landlord':'LandlordPlayTest','catan':'CatanPlayTest'}.get(args.suite,'SanguoshaPlayTest')
    options=['-Xms256M','-Xmx2048M','-Djava.awt.headless=true','-Dfile.encoding=UTF-8','--enable-native-access=ALL-UNNAMED','-cp',';'.join(map(str,[classes,*classpath])),entry,'--packs',str(output/'packs'),'--universe',str(output/'universe'),'--tests','sgs_playtest:*','--report',str(output/'gametest.xml')]
    if args.common_dialogs:options.insert(0,'-Dfimel.test.commonDialogs=true')
    java_args=argfile('java-args.txt',options)
    print(f'Real-player SGS fixture: {output}',flush=True);start=time.monotonic()
    with (output/'game.log').open('w',encoding='utf8') as log:
        process=subprocess.run([str(args.java),'@'+str(java_args)],cwd=output,stdout=log,stderr=subprocess.STDOUT,timeout=300)
    content=(output/'game.log').read_text(encoding='utf8',errors='replace')
    passed=re.findall(r'SGS_PLAY_PASS (\w+)',content)
    errors=[line for line in content.splitlines() if any(token in line for token in ('SGS_PLAY_FAILED','/ERROR]','Failed to decode value','Command execution stopped due to limit','Whilst parsing command'))]
    report={'exit_code':process.returncode,'seconds':round(time.monotonic()-start,1),'passed':len(passed),'checks':passed,'errors':errors,'finished':'SGS_PLAY_FINISHED' in content,'output':str(output)}
    (output/'result.json').write_text(json.dumps(report,ensure_ascii=False,indent=2),encoding='utf8')
    print(json.dumps(report,ensure_ascii=False,indent=2),flush=True)
    return int(bool(process.returncode or errors or not report['finished']))


if __name__=='__main__':raise SystemExit(main())
