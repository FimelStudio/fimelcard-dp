"""公开的最近出牌快照；不是牌区，不参与实体牌守恒计算。"""
from sanguosha_codegen import *
from sanguosha_catalog import SKILLS


def build():
    put('history/action',[f'execute as {S} run function sanguosha:history/set with storage sanguosha:runtime frame'])
    put('history/response',[
        'data modify storage sanguosha:runtime history_action set value '+js(FRAME),
        'data modify storage sanguosha:runtime history_action.card set from storage sanguosha:runtime response.id',
        'data modify storage sanguosha:runtime history_action.kind set from storage sanguosha:runtime response.effective_kind',
        f'execute as {A} run function sanguosha:history/set with storage sanguosha:runtime history_action',
    ])
    put('history/set',[
        '$data modify entity @s data.sgs.last_play set value {kind:$(kind),cards:[],public_label:"",key:"",description:""}',
        '$data modify storage sanguosha:runtime played_type set from storage sanguosha:catalog card_types[{kind:$(kind)}]',
        'data modify entity @s data.sgs.last_play.public_label set from storage sanguosha:runtime played_type.name',
        'data modify entity @s data.sgs.last_play.key set from storage sanguosha:runtime played_type.key',
        'data modify entity @s data.sgs.last_play.description set from storage sanguosha:runtime played_type.description',
        '$execute unless predicate {condition:"minecraft:value_check",value:$(card),range:0} run data modify entity @s data.sgs.last_play.cards append from storage sanguosha:catalog cards[{id:$(card)}]',
        '$data modify storage sanguosha:runtime played_materials set value $(materials)',
        '$data modify storage sanguosha:runtime played_skill set value {skill:"$(skill)"}',
        'function sanguosha:history/materials',
        *[f'execute if data storage sanguosha:runtime played_skill{{skill:"{key}"}} run data modify entity @s data.sgs.last_play.public_label set value "{skill["name"]} → '+name+'"' for key,skill,name in [(key,SKILLS[key],name) for key,name in [('wusheng','杀'),('longdan','杀'),('qixi','过河拆桥'),('guose','乐不思蜀'),('jijiang','杀'),('spear','杀'),] if key in SKILLS]],
        'function sanguosha:system/dirty',
    ])
    put('history/materials',[
        'execute unless data storage sanguosha:runtime played_materials[0] run return 0',
        'data modify storage sanguosha:runtime played_material set from storage sanguosha:runtime played_materials[0]',
        'data remove storage sanguosha:runtime played_materials[0]',
        'function sanguosha:history/material with storage sanguosha:runtime played_material',
        'function sanguosha:history/materials',
    ])
    put('history/material',[
        '$execute unless data entity @s data.sgs.last_play.cards[{id:$(id)}] run data modify entity @s data.sgs.last_play.cards append from storage sanguosha:catalog cards[{id:$(id)}]',
    ])


if __name__=='__main__':build()
