"""生成三国杀运行函数与规则文档；公共接入由 register_sanguosha.py 维护。"""
import importlib
from sanguosha_codegen import *

GENERATORS=('engine','cards','health','responses','judgments','skills','skill_actions','combat','feedback','lifecycle','input','ui','hud','visual','team','history','settings','experience','messages','gallery','expansion','landlord')


def build():
    for name in GENERATORS:importlib.import_module('build_sanguosha_'+name).build()
    from build_uninstall import BEGIN,END
    put('load',[BEGIN,'execute if data storage cardtable:uninstall active run return 0',END,'function sanguosha:system/load'])
    put('tick',[BEGIN,'execute if data storage cardtable:uninstall active run return 0','execute unless score #version ct_ctx matches 1.. run return 0',END,'function sanguosha:system/tick'])
    importlib.import_module('build_sanguosha_rules').build()
    importlib.import_module('build_sanguosha_i18n').build()
    print('Sanguosha runtime and rules generated; public hooks are maintained by register_sanguosha.py.')


if __name__=='__main__':build()
