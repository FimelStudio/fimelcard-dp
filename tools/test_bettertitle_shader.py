"""Verify vanilla/mod UI transforms and every BetterTitle Y glyph on the GPU."""
from pathlib import Path
import argparse
import json
import re
import subprocess
import tempfile
from boardgame_assets import PACK, RP
from build_bettertitle_displacement import marked_advance


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--output',type=Path)
    parser.add_argument('--java',type=Path,default=Path.home()/'AppData/Roaming/.minecraft/runtime/java-runtime-epsilon/bin/java.exe')
    args=parser.parse_args()
    output=args.output or Path(tempfile.mkdtemp(prefix='fimel-title-shader-'))
    output.mkdir(parents=True,exist_ok=True)
    font=lambda suffix:json.loads((RP/f'assets/title/font/y_displace{suffix}.json').read_text(encoding='utf8'))['providers'][0]['advances']
    advances=font('');negative=font('_neg')
    assert len(advances)==len(negative)==3001
    for key,value in advances.items():
        raw=(int(f'{ord(key):x}')-2500)*15000
        assert value==marked_advance(raw)
        assert negative[key]==-value, 'A complete HUD part must retain zero net advance'
    shader=(RP/'assets/minecraft/shaders/core/text.vsh').read_text(encoding='utf8')
    # Use standalone uniforms for the transform-feedback harness; the resource
    # shader's executable GUI code is unchanged. Other imports are inactive.
    shader=shader.replace('#moj_import <minecraft:dynamictransforms.glsl>','uniform mat4 ModelViewMat;')
    shader=shader.replace('#moj_import <minecraft:projection.glsl>','uniform mat4 ProjMat;')
    shader=re.sub(r'^#moj_import .*$', '', shader,flags=re.M)
    shader=shader.replace('#version 330','#version 330\n#define IS_GUI')
    (output/'input.json').write_text(json.dumps({'shader':shader,'advances':advances}),encoding='utf8')
    version=PACK.parents[3];minecraft=version.parents[1]
    metadata=json.loads((version/(version.name+'.json')).read_text(encoding='utf-8-sig'))
    classpath=[version/(version.name+'.jar')]
    for library in metadata['libraries']:
        path=library.get('downloads',{}).get('artifact',{}).get('path')
        if path and (minecraft/'libraries'/path).is_file():classpath.append(minecraft/'libraries'/path)
    classes=output/'classes';classes.mkdir(exist_ok=True)
    def arguments(name,values):
        path=output/name
        path.write_text('\n'.join('"'+str(value).replace('\\','\\\\').replace('"','\\"')+'"' for value in values)+'\n',encoding='utf8')
        return '@'+str(path)
    options=arguments('javac.args',['-encoding','UTF-8','-cp',';'.join(map(str,classpath)),'-d',classes,PACK/'tools/native/client/BetterTitleShaderTest.java'])
    subprocess.run([str(args.java.with_name('javac.exe')),options],check=True)
    options=arguments('java.args',['--enable-native-access=ALL-UNNAMED','-Dfile.encoding=UTF-8','-cp',';'.join(map(str,[classes,*classpath])),'BetterTitleShaderTest',output/'input.json',output/'result.json'])
    process=subprocess.run([str(args.java),options],cwd=output,capture_output=True,text=True,encoding='utf8',errors='replace',timeout=60)
    (output/'game.log').write_text(process.stdout+process.stderr,encoding='utf8')
    if process.returncode:
        print((process.stdout+process.stderr)[-7000:]);return process.returncode
    print((output/'result.json').read_text(encoding='utf8').strip());print('GPU shader fixture:',output)
    return 0


if __name__=='__main__':raise SystemExit(main())
