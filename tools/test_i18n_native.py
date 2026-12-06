"""Load the complete pack in vanilla 26.2 and compile localized UI/item macros.

Macro copies guard every original command with a false condition, so Minecraft
parses the real expanded commands without opening dialogs or executing gameplay.
"""
from pathlib import Path
import argparse
import json
import re
import shutil
import subprocess
import tempfile
import time
import i18n


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--minecraft-root',type=Path,default=Path('D:/PCL2/MinecraftPcl'))
    parser.add_argument('--version',default='26.2-Fabric_0.19.3')
    parser.add_argument('--java',type=Path,default=Path.home()/'AppData/Roaming/.minecraft/runtime/java-runtime-epsilon/bin/java.exe')
    args=parser.parse_args()
    output=Path(tempfile.mkdtemp(prefix='fimel-i18n-native-'))
    target=output/'packs/fimel_cards'
    shutil.copytree(i18n.PACK/'data',target/'data')
    shutil.copy2(i18n.PACK/'pack.mcmeta',target/'pack.mcmeta')
    namespace='i18n_test'
    expected=[]
    def write(name,body):
        path=target/'data'/namespace/name
        path.parent.mkdir(parents=True,exist_ok=True)
        path.write_text(body,encoding='utf-8')
    def check(condition,name):
        expected.append(name)
        return [f'execute if {condition} run say I18N_PASS {name}',f'execute unless {condition} run say I18N_FAIL {name}']
    bootstrap=['scoreboard objectives add i18n_test dummy','summon minecraft:marker 0 80 0 {Tags:["i18n.fixture"]}']
    bootstrap.extend([
        'data modify storage i18n_test:state legacy set value {text:"old literal",translate:"old.key",fallback:"old fallback",with:[{text:"old argument"}],nbt:"old.path",storage:"old:source",interpret:true,color:"gold",extra:[{text:"kept sibling"}]}',
        'function cardtable:i18n/clear_content {source:"storage",target:"i18n_test:state",path:"legacy"}',
        'data modify storage i18n_test:state legacy merge value {translate:"new.key",with:[{keybind:"key.use"}]}',
    ])
    for field in ('text','fallback','nbt','storage','interpret'):
        expected.append('legacy_clears_'+field)
        bootstrap.extend([
            'execute unless data storage i18n_test:state legacy.'+field+' run say I18N_PASS legacy_clears_'+field,
            'execute if data storage i18n_test:state legacy.'+field+' run say I18N_FAIL legacy_clears_'+field])
    bootstrap+=check('data storage i18n_test:state legacy{color:"gold",extra:[{text:"kept sibling"}],with:[{keybind:"key.use"}]}','legacy_keeps_style_and_new_binding')
    marker='@e[type=minecraft:marker,tag=i18n.fixture,limit=1]'
    bootstrap.append('data modify storage fimel_title:io neg_text_buffer set value [{text:"",extra:[{text:"",extra:[]}]}]')
    font_write='data modify storage fimel_title:io neg_text_buffer[-1].extra[0].extra[].font set value "card:doudizhu/hand_neg"'
    bootstrap.append(i18n.guard_font_writes(font_write))
    expected.append('empty_hand_no_font_only_component')
    bootstrap.extend([
        'execute unless data storage fimel_title:io neg_text_buffer[-1].extra[0].extra[0] run say I18N_PASS empty_hand_no_font_only_component',
        'execute if data storage fimel_title:io neg_text_buffer[-1].extra[0].extra[0] run say I18N_FAIL empty_hand_no_font_only_component',
        'data modify storage fimel_title:io neg_text_buffer[-1].extra[0].extra append value {text:"card",font:"card:doudizhu/hand"}',
        i18n.guard_font_writes(font_write),
    ])
    bootstrap+=check('data storage fimel_title:io neg_text_buffer[-1].extra[0].extra[{text:"card",font:"card:doudizhu/hand_neg"}]','nonempty_hand_rewinds_font')
    bootstrap.extend([
        'data modify storage fimel_title:io text set value {text:"",extra:[]}',
        'data modify storage fimel_title:io font set value "minecraft:default_mod"',
        'data modify storage fimel_title:io neg_font set value "minecraft:default_neg"',
        'data modify storage fimel_title:io text_buffer set value []',
        'data modify storage fimel_title:io neg_text_buffer set value []',
        'function fimel_title:new_part',
    ])
    expected.append('empty_hand_extra_removed_before_panel')
    bootstrap.extend([
        'execute unless data storage fimel_title:io text_buffer[-1].extra[0].extra run say I18N_PASS empty_hand_extra_removed_before_panel',
        'execute if data storage fimel_title:io text_buffer[-1].extra[0].extra run say I18N_FAIL empty_hand_extra_removed_before_panel',
    ])
    item_checks = [
        'data merge entity @s {item:{id:"minecraft:gold_nugget",count:1,components:{"minecraft:item_name":{text:"stale bullet name"}}}}',
        'function liars_holdem:hud/init_bullet {rot:0,x:0,z:0,seat:1}',
        *check('data entity @s item.components."minecraft:item_name"{translate:"fimel_card.game.02.liars_holdem.items.text_001"}','nested_item_name_updated'),
        'execute unless data entity @s item.components."minecraft:item_name".text run say I18N_PASS nested_item_old_literal_removed',
        'execute if data entity @s item.components."minecraft:item_name".text run say I18N_FAIL nested_item_old_literal_removed',
        'kill @s',
    ]
    expected.append('nested_item_old_literal_removed')
    write('function/item_migration.mcfunction', '\n'.join(item_checks)+'\n')
    bootstrap.append('execute summon minecraft:item_display run function i18n_test:item_migration')
    for label,value,expected_value in [('number',7,'7'),('key','fimel_card.game.17.love_letter.items.text_001','fimel_card.game.17.love_letter.items.text_001'),('literal','Player supplied text','Player supplied text')]:
        bootstrap.extend(['data modify storage cardtable:i18n value set value '+i18n.js(value),'function cardtable:i18n/coerce'])
        bootstrap+=check('data storage cardtable:i18n component'+i18n.js({'translate':expected_value}),'coerce_'+label)
    bootstrap.extend(['data modify storage cardtable:i18n value set value {text:"Already a component",color:"red"}','function cardtable:i18n/coerce'])
    bootstrap+=check('data storage cardtable:i18n component{text:"Already a component",color:"red"}','coerce_component')
    bootstrap.extend(['data modify storage cardtable:i18n value set value {selector:"@s"}','function cardtable:i18n/coerce'])
    bootstrap+=check('data storage cardtable:i18n component{selector:"@s"}','coerce_player_selector')
    write('function/read_label.mcfunction','$data modify storage i18n_test:state received set value $(label)\ndata modify storage i18n_test:state sender set from entity @s UUID\nreturn 1\n')
    for source in ('storage','entity'):
        for path in ('args',''):
            target_id='i18n_test:state' if source=='storage' else marker
            prefix=path+'.' if path else ''
            bootstrap.append(f'data modify {source} {target_id} {prefix}label set value "Legacy label"')
            params={'fn':'i18n_test:read_label','source':source,'target':'@s' if source=='entity' else target_id,'path':path,'prefix':prefix,'label':1,'line_count':0,'count_text':0,'name':0,'estimate_note':0}
            bootstrap.append(f'execute as {marker} at @s store result score #returned i18n_test run function cardtable:i18n/call '+i18n.js(params))
            suffix=source+('_path' if path else '_root')
            bootstrap+=check('data storage i18n_test:state received{translate:"Legacy label"}','legacy_'+suffix)
            bootstrap+=check('score #returned i18n_test matches 1','return_value_'+suffix)
    bootstrap.append(f'data modify storage i18n_test:state expected_sender set from entity {marker} UUID')
    bootstrap.append('execute store success score #changed i18n_test run data modify storage i18n_test:state expected_sender set from storage i18n_test:state sender')
    bootstrap+=check('score #changed i18n_test matches 0','caller_entity_preserved')
    bootstrap.append(f'execute as {marker} run function skull:deck/init_seat {{seat:1}}')
    bootstrap+=check(f'data entity {marker} data.skull.seats.s1.owned[0].name.translate','skull_name_component')
    bootstrap.extend(['data modify storage decrypto:words selected set value ["alpha","bravo","charlie","delta","echo","foxtrot","golf","hotel"]',f'execute as {marker} run function decrypto:words/save'])
    bootstrap+=check(f'data entity {marker} data.decrypto.keywords.white.extra[{{translate:"alpha"}}]','decrypto_keyword_component')
    bootstrap.extend(['data modify storage ito:ui label set value {translate:"test.label",fallback:"Example label"}','data modify storage ito:ui dialog set value {actions:[]}','scoreboard players set #button it_ctx 1',f'execute as {marker} run function ito:ui/button'])
    bootstrap+=check('data storage ito:ui dialog.actions[0].label{translate:"test.label"}','ito_dynamic_label_component')
    bootstrap.extend(['data modify storage cardtable:i18n value set value {keybind:"key.drop"}','function cardtable:i18n/coerce'])
    bootstrap+=check('data storage cardtable:i18n component{keybind:"key.drop"}','coerce_keybind')
    write('function/check_keybind.mcfunction',
          'data modify storage i18n_test:state hint set value {translate:"test.keybind",fallback:"Press %1$s",with:[{keybind:"key.drop"}]}\nreturn 1\n')
    bootstrap.append('execute store success score #keybind i18n_test run function i18n_test:check_keybind')
    bootstrap+=check('score #keybind i18n_test matches 1','keybind_component_parse')

    # Exercise the actual HUD macro chain, with the previous row still present.
    # Parse-only copies cannot catch failed calls that leave stale display data.
    bootstrap.extend([
        'data modify storage fimel_title:io text set value {translate:"previous.row",fallback:"This round: ",extra:[]}',
        'data modify storage doudizhu:hud label set value {translate:"fimel_card.game.10.doudizhu.hud.build.label_001",fallback:"Previous "}',
        'data modify storage doudizhu:hud name set value {text:"HUD Player"}',
        'data modify storage doudizhu:hud count set value 9',
        'scoreboard players set #hud_out dd_ctx 0',
        f'scoreboard players set {marker} dd_seat 1',
        f'execute as {marker} run function cardtable:i18n/call '+i18n.js({'fn':'doudizhu:hud/row_text','source':'storage','target':'doudizhu:hud','path':'','prefix':'','label':1,'line_count':0,'count_text':0,'name':0,'estimate_note':0}),
    ])
    bootstrap+=check('data storage fimel_title:io text{translate:"fimel_card.game.10.doudizhu.hud.row_text.text_009"}','doudizhu_hud_replaces_previous_row')
    bootstrap+=check('data storage fimel_title:io text.extra[{text:"HUD Player"}]','doudizhu_hud_keeps_player_name')

    # Run the real Splendor -> BetterTitle chain. A syntactically valid
    # translation key still renders as a key when its required args are absent.
    bootstrap.extend([f'tag {marker} add sp.current',f'scoreboard players set {marker} sp_state 1',
        f'data modify entity {marker} data.splendor set value {{round:1,turn:1,p1:{{name:{{text:"HUD Player"}}}}}}',
        'data modify storage splendor:hud anchor set value {x:0,y:0,origin:"default",align:"middle"}',
        'scoreboard players set #hud_y sp_ctx 0'])
    for name,fonts in [('hud/status',('minecraft:default_mod','minecraft:default_neg')),
                       ('game/hud_show',('card:splendor/hud','card:splendor/hud_neg'))]:
        key='fimel_card.game.22.splendor.'+name.replace('/','.')+'.text_002'
        bindings=[{'keybind':'key.use'},{'keybind':'key.attack' if name=='hud/status' else 'key.drop'}]
        hint={'translate':key,'with':bindings}
        bootstrap.extend(['data modify storage fimel_title:io panel_buffer set value []',
            'data modify storage fimel_title:io text_buffer set value []',
            'data modify storage fimel_title:io neg_text_buffer set value []',
            'function splendor:'+name+' {round:1,turn:1}'])
        label='splendor_'+name.replace('/','_')
        bootstrap+=check('data storage fimel_title:io text.extra['+i18n.js(hint)+']',label+'_passes_keybinds')
        for index,font in enumerate(fonts):
            # BetterTitle appends each complete text_buffer as a nested list
            # between the displacement objects; inspect its inner entries.
            part={'font':font,'extra':[{'extra':[hint]}]}
            bootstrap+=check('data storage fimel_title:io panel_buffer[]['+i18n.js(part)+']',label+'_font_layer_'+str(index))
    bootstrap.append(f'tag {marker} remove sp.current')

    def compile_macro(function_id,source,arguments,label):
        name=f'macro/{len(expected):04d}'
        lines=[]
        for line in source.splitlines():
            if not line.strip() or line.lstrip().startswith('#'):continue
            macro=line.startswith('$')
            command=line[1:] if macro else line
            lines.append(('$' if macro else '')+'execute if entity @a[tag=i18n.never] run '+command)
        lines.append('return 1')
        write('function/'+name+'.mcfunction','\n'.join(lines)+'\n')
        bootstrap.append(f'execute as {marker} store success score #compiled i18n_test run function {namespace}:{name} '+i18n.js(arguments))
        bootstrap.extend(check('score #compiled i18n_test matches 1',label))
        if label.startswith('macro_'):
            # Exercise the same root-storage wrapper used by live HUD updates.
            bootstrap.append('data merge storage i18n_test:macro_root '+i18n.js(arguments))
            flags={field:int(field in i18n.typed_parameters().get(function_id,set())) for field in i18n.DISPLAY_FIELDS}
            params={'fn':namespace+':'+name,'source':'storage','target':'i18n_test:macro_root','path':'','prefix':'',**flags}
            bootstrap.append(f'execute as {marker} store success score #compiled i18n_test run function cardtable:i18n/call '+i18n.js(params))
            bootstrap.extend(check('score #compiled i18n_test matches 1','root_'+label))

    for function_id,fields in sorted(i18n.typed_parameters().items()):
        ns,name=function_id.split(':',1)
        path=i18n.PACK/'data'/ns/'function'/(name+'.mcfunction')
        source=path.read_text(encoding='utf-8-sig')
        quoted=set()
        for match in i18n.STRINGS.finditer(source):quoted.update(i18n.MACRO.findall(match[0]))
        arguments={}
        numeric={'table','owner','side','seat','code','epoch','round','points','count','choice','value',
                 'target','number','level','x','y','z','width','height','button_width','line_seat','nonce','amount'}
        for variable in set(i18n.MACRO.findall(source)):
            if variable in fields:arguments[variable]={'text':'Example label'}
            elif variable=='color':arguments[variable]='white'
            elif variable=='slot':arguments[variable]='hotbar.0' if 'entity @s $(slot)' in source else 1
            elif variable in numeric:arguments[variable]=1
            elif variable=='item':arguments[variable]='paper' if 'minecraft:$(item)' in source else 'minecraft:paper'
            elif variable=='model':arguments[variable]='guard' if function_id=='love_letter:direct/hand_item' else 'minecraft:paper'
            elif variable in ('key','field','kind'):arguments[variable]='example'
            elif variable in quoted:arguments[variable]='Example'
            elif 'name' in variable or variable in ('line_score','line_status','line_team','scoreline'):arguments[variable]={'text':'Example'}
            elif variable in ('buttons','actions'):
                arguments[variable]=[{'label':{'text':'Example'},'action':{'type':'minecraft:run_command','command':'say example'}}]
            elif variable=='cards':arguments[variable]=[]
            else:arguments[variable]=1
        compile_macro(function_id,source,arguments,'macro_'+function_id.replace(':','_').replace('/','_'))

    # Parse real serialized Splendor card items through the receiving macro.
    for path in sorted((i18n.PACK/'data/splendor/function/inventory').rglob('*.mcfunction')):
        source=path.read_text(encoding='utf-8')
        item=re.search(r'''\bstack set value\s*("(?:\\.|[^"\\])*"|'(?:\\.|[^'\\])*')''',source)
        if not item:continue
        value=i18n.unquote(item[1])
        value=i18n.MACRO.sub('1',value)
        function_id='splendor:inventory/place'
        receiver=i18n.PACK/'data/splendor/function/inventory/place.mcfunction'
        body=receiver.read_text(encoding='utf-8')
        arguments={variable:1 for variable in i18n.MACRO.findall(body)}
        arguments['stack']=value
        compile_macro(function_id,body,arguments,'item_'+path.relative_to(i18n.PACK/'data/splendor/function/inventory').with_suffix('').as_posix().replace('/','_'))
    bootstrap.append('say I18N_FINISHED')
    write('function/bootstrap.mcfunction','\n'.join(bootstrap)+'\n')
    write('test_environment/default.json',json.dumps({'type':'minecraft:function','setup':namespace+':bootstrap'}))
    write('test_instance/game.json',json.dumps({'type':'minecraft:function','environment':namespace+':default','function':'minecraft:always_pass','max_ticks':1,'required':True,'setup_ticks':40,'structure':'minecraft:empty'}))
    launch=args.minecraft_root/'versions'/args.version/(args.version+'.json')
    metadata=json.loads(launch.read_text(encoding='utf-8-sig'))
    classpath=[launch.with_suffix('.jar')]
    for library in metadata['libraries']:
        artifact=library.get('downloads',{}).get('artifact',{})
        if artifact.get('path'):
            path=args.minecraft_root/'libraries'/artifact['path']
            if path.is_file():classpath.append(path)
    # Java reads argument files using the Windows native encoding. Relative
    # ASCII paths avoid corrupting a Chinese world path before the JVM starts.
    options=['-Xms256M','-Xmx2048M','-Djava.awt.headless=true','-Dfile.encoding=UTF-8','--enable-native-access=ALL-UNNAMED','-cp',';'.join(map(str,classpath)),'net.minecraft.gametest.Main','--packs','packs','--universe','universe','--tests',namespace+':*','--report','gametest.xml']
    argfile=output/'java-args.txt'
    argfile.write_text('\n'.join('"'+value.replace('\\','\\\\').replace('"','\\"')+'"' for value in options),encoding='utf-8')
    print(f'Native localization: {output}; {len(expected)} assertions',flush=True)
    start=time.monotonic()
    process=subprocess.run([str(args.java),'@'+str(argfile)],cwd=output,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True,encoding='utf-8',errors='replace',timeout=240)
    (output/'game.log').write_text(process.stdout,encoding='utf-8')
    passed=set(re.findall(r'I18N_PASS ([a-z0-9_]+)',process.stdout))
    failed=sorted(set(re.findall(r'I18N_FAIL ([a-z0-9_]+)',process.stdout)))
    missing=sorted(set(expected)-passed)
    errors=[line for line in process.stdout.splitlines() if any(token in line for token in ('/ERROR]','[ERROR]','Failed to load function','Whilst parsing command','Failed to instantiate','Error whilst instantiating'))]
    report={'exit_code':process.returncode,'seconds':round(time.monotonic()-start,1),'assertions':len(expected),'passed':len(passed),'failed':failed,'missing':missing,'errors':errors,'finished':'I18N_FINISHED' in process.stdout,'output':str(output)}
    (output/'result.json').write_text(json.dumps(report,ensure_ascii=False,indent=2),encoding='utf-8')
    print(json.dumps(report,ensure_ascii=False,indent=2),flush=True)
    return int(bool(process.returncode or failed or missing or errors or not report['finished']))


if __name__=='__main__':raise SystemExit(main())
