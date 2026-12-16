"""Expand all three locales through the installed Minecraft translation renderer.

No game window or save is opened. Checks the actual component codec, format
arguments, keybind resolution and BetterTitle font inheritance, including
rebound keys. This complements server GameTests, which cannot resolve locales.
"""
import argparse
import json
from pathlib import Path
import subprocess
import i18n


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--minecraft-root', type=Path, default=Path.home()/'AppData/Roaming/.minecraft')
    parser.add_argument('--version', default='26.2-Fabric 0.19.3')
    parser.add_argument('--java',type=Path,default=Path.home()/'AppData/Roaming/.minecraft/runtime/java-runtime-epsilon/bin/java.exe')
    args = parser.parse_args()
    metadata = args.minecraft_root/'versions'/args.version/(args.version+'.json')
    data = json.loads(metadata.read_text(encoding='utf-8-sig'))
    classpath = [metadata.with_suffix('.jar')]
    for lib in data['libraries']:
        artifact = lib.get('downloads', {}).get('artifact', {})
        if artifact.get('path'):
            path = args.minecraft_root/'libraries'/artifact['path']
            if path.is_file(): classpath.append(path)
    components = []
    for record in i18n.catalog():
        fallback, arguments = i18n.template(record['zh_cn'], record['namespace'])
        if i18n.semantic_arguments(record):
            import re
            fallback=record['zh_cn']
            arguments=[{'keybind':'key.drop'} for _ in range(max(map(int,re.findall(r'(?<!%)%(\d+)\$s',fallback))))]
        component = {'translate':record['key'], 'fallback':fallback}
        if arguments: component['with'] = arguments
        # Substitute dynamic arguments, leaving the real translation and
        # keybind components intact for Minecraft to expand.
        component = json.loads(i18n.MACRO.sub('7', json.dumps(component, ensure_ascii=False)))
        components.append({'key':record['key'], 'component':component})
    # Exercise the nested status hint in the reported Splendor layout.
    prefix = 'fimel_card.game.22.splendor.hud.status.'
    components.append({'key':'nested_splendor_status', 'component':{
        'translate':prefix+'text_001', 'with':[{'text':'1'}], 'extra':[
            {'text':'crystal215'}, {'translate':prefix+'text_002', 'with':[
                {'keybind':'key.use'}, {'keybind':'key.attack'}]}]}})
    components.append({'key':'old_empty_hand', 'component':{'text':'', 'extra':[]}, 'invalid':True})
    components.append({'key':'old_font_only_node', 'component':{'font':'minecraft:default_neg'}, 'invalid':True})
    components.append({'key':'empty_hand', 'component':{'text':''}})
    fixture = {'components':components}
    for locale in ('zh_cn', 'en_us', 'ja_jp'):
        fixture[locale] = json.loads((i18n.RP/f'assets/card/lang/{locale}.json').read_text(encoding='utf8'))
    directory = i18n.PACK/'logs/translation-audit'
    directory.mkdir(parents=True, exist_ok=True)
    path = directory/'render-fixture.json'
    path.write_text(json.dumps(fixture, ensure_ascii=False), encoding='utf8')
    java = args.java
    result = subprocess.run([str(java), '-Dfile.encoding=UTF-8', '-cp', ';'.join(map(str, classpath)),
        str(i18n.PACK/'tools/I18nRenderProbe.java'), 'render-fixture.json'],
        cwd=directory, stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
        encoding='utf8', errors='replace', timeout=120)
    (directory/'render.log').write_text(result.stdout, encoding='utf8')
    if result.returncode == 0: path.unlink(missing_ok=True)
    print(result.stdout[-4000:])
    return result.returncode


if __name__ == '__main__': raise SystemExit(main())
