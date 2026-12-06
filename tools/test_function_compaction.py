"""Check exact command expansion, rebuild stability and every native macro variant."""
import json
import shutil
from collections import defaultdict
from pathlib import Path

import compact_game_functions as compact
from test_love_letter_engine import Suite as Base,run


def audit():
    count=compact.verify()
    manifest=compact.read_manifest()
    for namespace in compact.NAMESPACES:
        records,outputs,helpers,info=compact.plan(namespace,manifest['games'][namespace])
        assert info==manifest['games'][namespace],(namespace,'non-idempotent plan')
        for name,text in outputs.items():assert records[name]['raw']==text,(namespace,name)
        root=compact.PACK/f'data/{namespace}/function'
        for name,text in helpers.items():assert (root/(name+'.mcfunction')).read_text(encoding='utf8')==text,name
    print('Exact expansion and idempotent rebuild verified:',count,'functions',flush=True)


class Suite(Base):
    def build(self):
        manifest=compact.read_manifest()
        self.file('reset','return 0')
        for namespace,info in manifest['games'].items():
            root=compact.PACK/f'data/{namespace}/function'
            variants=defaultdict(set)
            for name in info['functions']:
                match=compact.CALL.fullmatch(compact.commands((root/(name+'.mcfunction')).read_text(encoding='utf8')).strip())
                variants[match[2]].add(match[3] or '{}')
            for helper,args in sorted(variants.items()):
                probe='probe/'+namespace+'_'+helper.split('/')[-1]
                source=(root/(helper+'.mcfunction')).read_text(encoding='utf8')
                lines=[]
                for line in source.splitlines():
                    if not line or line.startswith('#'):continue
                    macro=line.startswith('$')
                    lines.append(('$' if macro else '')+'execute if entity @a[tag=compact.never] run '+(line[1:] if macro else line))
                self.file(probe,lines+['return 1'])
                case=[]
                for index,argument in enumerate(sorted(args)):
                    case+=['scoreboard players set #compiled lt 0',
                           f'execute store success score #compiled lt run function love_letter_test:{probe} {argument}']
                    case+=self.score('#compiled','lt',1,namespace+'_'+helper.split('/')[-1]+'_'+str(index))
                self.case(namespace+'_'+helper.split('/')[-1],case)
        self.finish()


def prepare(target):
    # No gameplay adapters: use the production six namespaces unchanged.
    for namespace in compact.NAMESPACES:
        shutil.copytree(compact.PACK/f'data/{namespace}',target/f'data/{namespace}')


if __name__=='__main__':
    audit()
    suite=Suite();suite.build()
    raise SystemExit(run(suite,isolated=True,prefix='fimel-function-macros-',prepare_target=prepare))
