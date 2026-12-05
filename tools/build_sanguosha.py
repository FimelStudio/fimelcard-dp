"""生成三国杀运行函数与规则文档；公共接入由 register_sanguosha.py 维护。"""
import importlib
from sanguosha_codegen import *

GENERATORS=('engine','cards','health','responses','judgments','skills','skill_actions','combat','feedback','lifecycle','input','ui','hud','visual','team','history','settings','experience','messages','gallery')


def build():
    for name in GENERATORS:importlib.import_module('build_sanguosha_'+name).build()
    put('load','function sanguosha:system/load')
    put('tick','function sanguosha:system/tick')
    importlib.import_module('build_sanguosha_rules').build()
    print('Sanguosha runtime and rules generated; public hooks are maintained by register_sanguosha.py.')


if __name__=='__main__':build()
