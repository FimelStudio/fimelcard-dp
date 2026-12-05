"""杀的持久结算、武器触发、护驾／激将与八卦阵。

攻击记录按唯一流水号保存；流离、铁骑和朱雀羽扇修改该记录，不修改已经
排队的临时副本。嵌套响应通过保存父提示恢复，避免覆盖连续闪或无懈链。
"""
from sanguosha_codegen import *
from sanguosha_catalog import CARDS
from build_sanguosha_cards import prompt


def copy_offer(skill,actor='source'):
    return [
        'data modify storage sanguosha:runtime offered set from storage sanguosha:runtime frame',
        f'data modify storage sanguosha:runtime offered.actor set from storage sanguosha:runtime frame.{actor}',
        f'data modify storage sanguosha:runtime offered.skill set value "{skill}"',
        'data modify storage sanguosha:runtime offered.fn set value "sanguosha:skill/offer"',
        f'data modify entity {C} data.sgs.queue prepend from storage sanguosha:runtime offered',
    ]


def build():
    put('slash/enqueue_targets',[
        'execute unless data storage sanguosha:runtime frame.targets[0] run function sanguosha:slash/single_target',
        'data modify storage sanguosha:runtime attack_targets set from storage sanguosha:runtime frame.targets',
        'data modify storage sanguosha:runtime attack_action set from storage sanguosha:runtime frame',
        'function sanguosha:slash/enqueue_loop',
    ])
    put('slash/single_target',[
        'data modify storage sanguosha:runtime frame.targets append from storage sanguosha:runtime frame.target',
    ])
    put('slash/enqueue_loop',[
        'execute unless data storage sanguosha:runtime attack_targets[-1] run return 0',
        'data modify storage sanguosha:runtime frame set from storage sanguosha:runtime attack_action',
        'data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime attack_targets[-1]',
        'data remove storage sanguosha:runtime attack_targets[-1]',
        'data modify storage sanguosha:runtime frame.fn set value "sanguosha:slash/start"',
        'function sanguosha:queue/copy','function sanguosha:slash/enqueue_loop',
    ])
    put('slash/start',[
        f'execute unless score {T} sgs_alive matches 1 run return 0',
        f'scoreboard players add {C} sgs_seq 1',
        f'execute store result storage sanguosha:runtime frame.attack int 1 run scoreboard players get {C} sgs_seq',
        'data modify storage sanguosha:runtime frame.ignore_armor set value 0',
        f'execute if data entity {S} data.sgs.equipment.weapon{{key:"qinggang_sword"}} run data modify storage sanguosha:runtime frame.ignore_armor set value 1',
        'data modify storage sanguosha:runtime frame.actor set from storage sanguosha:runtime frame.source',
        'function sanguosha:slash/save with storage sanguosha:runtime frame',
        'data modify storage sanguosha:runtime frame.fn set value "sanguosha:slash/load_armor"',
        'function sanguosha:queue/copy',
        'function sanguosha:hooks/slash with storage sanguosha:runtime frame',
    ])
    put('slash/save',f'$data modify entity {C} data.sgs.attacks.a$(attack) set from storage sanguosha:runtime frame')
    put('slash/load_armor',[
        f'$execute unless data entity {C} data.sgs.attacks.a$(attack) run return 0',
        f'$data modify storage sanguosha:runtime frame set from entity {C} data.sgs.attacks.a$(attack)',
        f'$data remove entity {C} data.sgs.attacks.a$(attack)',
        'function sanguosha:queue/context with storage sanguosha:runtime frame',
        'function sanguosha:slash/armor with storage sanguosha:runtime frame',
    ])
    put('hooks/slash',[
        # LIFO: fan -> double sword -> Tieqi -> Liuli -> armor response.
        f'execute if score {T} sgs_hero matches 20 run function sanguosha:combat/offer_liuli',
        f'execute if score {S} sgs_hero matches 13 run function sanguosha:combat/offer_tieji',
        f'execute if data entity {S} data.sgs.equipment.weapon{{key:"double_sword"}} run function sanguosha:combat/offer_double_sword',
        f'execute if data entity {S} data.sgs.equipment.weapon{{key:"fan"}} if data storage sanguosha:runtime frame{{element:"normal"}} run function sanguosha:combat/offer_fan with storage sanguosha:runtime frame',
    ])
    for skill,actor in [('liuli','target'),('tieji','source'),('double_sword','source'),('fan','source')]:
        checks=[]
        if skill=='fan':
            checks=[f'$execute unless data entity {C} data.sgs.processing[{{id:$(card),key:"slash"}}] run return 0',
                    'execute if data storage sanguosha:runtime frame{skill:"wusheng"} run return 0',
                    'execute if data storage sanguosha:runtime frame{skill:"longdan"} run return 0']
        if skill=='double_sword':
            checks=['scoreboard players set #opposite_gender sgs_ctx 0',
                    f'execute if data entity {S} data.sgs.hero{{gender:"male"}} if data entity {T} data.sgs.hero{{gender:"female"}} run scoreboard players set #opposite_gender sgs_ctx 1',
                    f'execute if data entity {S} data.sgs.hero{{gender:"female"}} if data entity {T} data.sgs.hero{{gender:"male"}} run scoreboard players set #opposite_gender sgs_ctx 1',
                    'execute unless score #opposite_gender sgs_ctx matches 1 run return 0']
        if skill=='liuli':
            checks=[f'execute unless data entity {T} data.sgs.hand[0] unless data entity {T} data.sgs.equipment.weapon.id unless data entity {T} data.sgs.equipment.armor.id unless data entity {T} data.sgs.equipment.offhorse.id unless data entity {T} data.sgs.equipment.defhorse.id run return 0']
        put('combat/offer_'+skill,checks+copy_offer(skill,actor))
    put('skill/fan',[
        f'$data modify entity {C} data.sgs.attacks.a$(attack).element set value "fire"',
        'function sanguosha:combat/weapon_voice {key:"fan"}',
    ])
    put('skill/tieji',[
        'data modify storage sanguosha:runtime frame.reason set value "tieji"',
        'data modify storage sanguosha:runtime frame.continuation set value "sanguosha:combat/tieji_result"',
        'function sanguosha:judge/start with storage sanguosha:runtime frame',
        'function sanguosha:feedback/skill {key:"tieji"}',
    ])
    put('combat/tieji_result',[
        f'$execute if predicate {{condition:"minecraft:value_check",value:$(jred),range:1}} run data modify entity {C} data.sgs.attacks.a$(attack).unavoidable set value 1',
    ])
    put('skill/liuli',[
        # Reload: an earlier trigger could have changed the target.
        f'$execute unless data entity {C} data.sgs.attacks.a$(attack) run return 0',
        f'$data modify storage sanguosha:runtime frame set from entity {C} data.sgs.attacks.a$(attack)',
        'data modify storage sanguosha:runtime frame.actor set from storage sanguosha:runtime frame.target',
        'data modify storage sanguosha:runtime frame.skill set value "liuli"',
        'function sanguosha:queue/context with storage sanguosha:runtime frame',
        'function sanguosha:skill/select with storage sanguosha:runtime frame',
    ])
    put('skill/apply_liuli',[
        'data modify storage sanguosha:runtime redirected set from storage sanguosha:runtime frame.targets[0]',
        f'$data modify entity {C} data.sgs.attacks.a$(attack).target set from storage sanguosha:runtime redirected',
        'function sanguosha:skill/discard_selected',
        'function sanguosha:feedback/skill {key:"liuli"}',
    ])
    put('skill/double_sword',[
        'scoreboard players set #opposite_gender sgs_ctx 0',
        f'execute if data entity {S} data.sgs.hero{{gender:"male"}} if data entity {T} data.sgs.hero{{gender:"female"}} run scoreboard players set #opposite_gender sgs_ctx 1',
        f'execute if data entity {S} data.sgs.hero{{gender:"female"}} if data entity {T} data.sgs.hero{{gender:"male"}} run scoreboard players set #opposite_gender sgs_ctx 1',
        'execute unless score #opposite_gender sgs_ctx matches 1 run return 0',
        *prompt('double_sword','雌雄双股剑：弃一张手牌，否则让攻击者摸一张牌。','combat/double_paid','combat/double_draw'),
        'function sanguosha:combat/weapon_voice {key:"double_sword"}',
    ])
    put('combat/double_paid','function sanguosha:system/dirty')
    put('combat/double_draw',[f'execute as {S} run function sanguosha:deck/draw {{n:1}}'])
    put('slash/armor',[
        f'execute unless score {T} sgs_alive matches 1 run return 0',
        '$scoreboard players set #ignore_armor sgs_ctx $(ignore_armor)',
        f'$execute if score #ignore_armor sgs_ctx matches 0 if data entity {T} data.sgs.equipment.armor{{key:"renwang_shield"}} if predicate {{condition:"minecraft:value_check",value:$(red),range:0}} run return run function sanguosha:combat/armor_stopped {{key:"renwang_shield"}}',
        f'execute if score #ignore_armor sgs_ctx matches 0 if data entity {T} data.sgs.equipment.armor{{key:"vine"}} if data storage sanguosha:runtime frame{{element:"normal"}} run return run function sanguosha:combat/armor_stopped {{key:"vine"}}',
        'execute if data storage sanguosha:runtime frame{unavoidable:1} run return run function sanguosha:slash/hit with storage sanguosha:runtime frame',
        'data modify storage sanguosha:runtime frame.need set value 1',
        f'execute if score {S} sgs_hero matches 24 run data modify storage sanguosha:runtime frame.need set value 2',
        'data modify storage sanguosha:runtime frame.responded set value 0',
        *prompt('jink','打出闪抵消这张杀；也可使用合法技能、八卦阵或选择不响应。','slash/avoided','slash/hit'),
    ])
    put('combat/armor_stopped',[
        '$function sanguosha:combat/weapon_voice {key:"$(key)"}',
        tell('防具抵消了这张杀。','gray'),
    ])
    put('combat/weapon_voice','$function sanguosha:audio/equip_$(key)')
    available={r['key'] for r in json.loads((RP/'.source/sanguosha/audio_manifest.json').read_text(encoding='utf8'))}
    for key,card in CARDS.items():
        if card['category'] not in ('weapon','armor'):continue
        sound='sanguosha.equip.'+key
        if sound not in available:sound='sanguosha.card.common.'+card['category']
        put('audio/equip_'+key,f'execute as {U} at @s run playsound card:{sound} master @s ~ ~ ~ 0.55 1')
    put('hooks/slash_missed',[
        f'execute unless score {S} sgs_alive matches 1 run return 0',
        f'execute if data entity {S} data.sgs.equipment.weapon{{key:"blade"}} run function sanguosha:combat/offer_blade',
        f'execute if data entity {S} data.sgs.equipment.weapon{{key:"axe"}} run function sanguosha:combat/offer_axe_cost',
    ])
    for key in ('blade','axe_cost'):
        put('combat/offer_'+key,copy_offer(key))
    put('skill/blade',[
        *prompt('blade_slash','青龙偃月刀：可向同一目标再使用一张杀，不计出牌阶段次数。','engine/noop','engine/noop',actor='$(source)'),
        'function sanguosha:combat/weapon_voice {key:"blade"}',
    ])
    put('skill/axe_cost',[
        'data modify storage sanguosha:runtime frame.actor set from storage sanguosha:runtime frame.source',
        'data modify storage sanguosha:runtime frame.skill set value "axe_cost"',
        'function sanguosha:queue/context with storage sanguosha:runtime frame',
        'function sanguosha:skill/select with storage sanguosha:runtime frame',
    ])
    put('skill/apply_axe_cost',[
        'data modify storage sanguosha:runtime frame.fn set value "sanguosha:slash/hit"',
        'function sanguosha:queue/copy','function sanguosha:skill/discard_selected',
        'function sanguosha:combat/weapon_voice {key:"axe"}',
    ])
    put('hooks/before_damage',[
        'execute if data storage sanguosha:runtime frame{chain_damage:1} run return 0',
        f'execute unless data entity {S} data.sgs.equipment.weapon{{key:"ice_sword"}} run return 0',
        'execute unless data storage sanguosha:runtime frame{prompt_kind:"jink"} run return 0',
        f'execute unless data entity {T} data.sgs.hand[0] unless data entity {T} data.sgs.equipment.weapon.id unless data entity {T} data.sgs.equipment.armor.id unless data entity {T} data.sgs.equipment.offhorse.id unless data entity {T} data.sgs.equipment.defhorse.id run return 0',
        *copy_offer('ice_sword'),
    ])
    put('skill/ice_sword',[
        # The immediate pending apply belongs to this damage; preserve the
        # continuation beneath it, which includes dying and chained damage.
        f'data modify storage sanguosha:runtime pending_damage set from entity {C} data.sgs.queue[0]',
        f'execute if data storage sanguosha:runtime pending_damage{{fn:"sanguosha:damage/apply"}} run data remove entity {C} data.sgs.queue[0]',
        'data modify storage sanguosha:runtime frame.actor set from storage sanguosha:runtime frame.source',
        'data modify storage sanguosha:runtime frame.kind set value 8',
        'data modify storage sanguosha:runtime frame.flags set value 1',
        'data modify storage sanguosha:runtime frame.amount set value 2',
        'data modify storage sanguosha:runtime frame.fn set value "sanguosha:combat/ice_pick"',
        'function sanguosha:queue/copy','function sanguosha:combat/weapon_voice {key:"ice_sword"}',
    ])
    put('combat/ice_pick',[
        '$execute if predicate {condition:"minecraft:value_check",value:$(amount),range:{max:0}} run return 0',
        f'execute unless data entity {T} data.sgs.hand[0] unless data entity {T} data.sgs.equipment.weapon.id unless data entity {T} data.sgs.equipment.armor.id unless data entity {T} data.sgs.equipment.offhorse.id unless data entity {T} data.sgs.equipment.defhorse.id run return 0',
        *prompt('zone','寒冰剑：依次弃置目标的两张手牌或装备；替代本次伤害。','combat/ice_discard','engine/noop',actor='$(source)'),
    ])
    put('combat/ice_discard',[
        '$scoreboard players set #ice_left sgs_ctx $(amount)','scoreboard players remove #ice_left sgs_ctx 1',
        'execute store result storage sanguosha:runtime frame.amount int 1 run scoreboard players get #ice_left sgs_ctx',
        'data modify storage sanguosha:runtime frame.fn set value "sanguosha:combat/ice_pick"',
        'function sanguosha:queue/copy','function sanguosha:response/zone',
    ])
    # Kylin triggers after actual Slash damage, before generic damaged skills.
    put('combat/kylin_offer',[
        f'execute unless data entity {S} data.sgs.equipment.weapon{{key:"kylin_bow"}} run return 0',
        'execute unless data storage sanguosha:runtime frame{prompt_kind:"jink",chain_damage:0} run return 0',
        f'execute unless data entity {T} data.sgs.equipment.offhorse.id unless data entity {T} data.sgs.equipment.defhorse.id run return 0',
        *copy_offer('kylin_bow'),
    ])
    put('skill/kylin_bow',prompt('horse','麒麟弓：选择目标的一匹马弃置。','combat/kylin_discard','engine/noop',actor='$(source)'))
    put('combat/kylin_discard',[
        f'data modify storage sanguosha:runtime choice set from entity {C} data.sgs.chosen_option',
        'function sanguosha:combat/kylin_remove with storage sanguosha:runtime choice',
        'function sanguosha:combat/weapon_voice {key:"kylin_bow"}',
    ])
    put('combat/kylin_remove',[f'$execute as {T} run function sanguosha:equipment/remove {{slot:"$(zone)",to:0}}'])
    # Defensive helpers are explicit buttons in a response window. They do not
    # auto-fire, do not consume a card, and cannot bypass ignored armor.
    put('response/eight_diagram',[
        f'data modify storage sanguosha:runtime frame set from entity {C} data.sgs.prompt',
        'function sanguosha:queue/context with storage sanguosha:runtime frame',
        'execute unless data storage sanguosha:runtime frame{prompt_kind:"jink",ignore_armor:0} run return 0',
        'execute if data storage sanguosha:runtime frame{diagram_used:1} run return 0',
        f'execute unless data entity {A} data.sgs.equipment.armor{{key:"eight_diagram"}} run return 0',
        f'data modify entity {C} data.sgs.prompt.diagram_used set value 1',
        'function sanguosha:prompt/suspend',
        'data modify storage sanguosha:runtime frame set from storage sanguosha:runtime prompt',
        'data modify storage sanguosha:runtime frame.reason set value "eight_diagram"',
        'data modify storage sanguosha:runtime frame.continuation set value "sanguosha:combat/eight_result"',
        'function sanguosha:judge/start with storage sanguosha:runtime frame',
        'function sanguosha:combat/weapon_voice {key:"eight_diagram"}',
    ])
    put('combat/eight_result',[
        'execute unless data storage sanguosha:runtime frame{jred:1} run return 0',
        'function sanguosha:combat/parent_answer with storage sanguosha:runtime frame',
    ])
    put('combat/parent_answer',[
        'function sanguosha:prompt/resume with storage sanguosha:runtime frame',
        f'data modify storage sanguosha:runtime frame set from entity {C} data.sgs.prompt',
        'function sanguosha:queue/context with storage sanguosha:runtime frame',
        'function sanguosha:response/count with storage sanguosha:runtime frame',
    ])
    put('response/lord_help',[
        f'execute unless score {C} sgs_mode matches 0 run return 0',
        f'data modify storage sanguosha:runtime frame set from entity {C} data.sgs.prompt',
        'function sanguosha:queue/context with storage sanguosha:runtime frame',
        f'execute unless score {A} sgs_role matches 1 run return 0',
        'execute if data storage sanguosha:runtime frame{lord_used:1} run return 0',
        'scoreboard players set #help_valid sgs_ctx 0',
        f'execute if score {A} sgs_hero matches 1 if data storage sanguosha:runtime frame{{prompt_kind:"jink"}} run scoreboard players set #help_valid sgs_ctx 1',
        f'execute if score {A} sgs_hero matches 8 if data storage sanguosha:runtime frame{{prompt_kind:"slash"}} run scoreboard players set #help_valid sgs_ctx 1',
        f'execute if score {A} sgs_hero matches 8 if data storage sanguosha:runtime frame{{prompt_kind:"duel"}} run scoreboard players set #help_valid sgs_ctx 1',
        'execute unless score #help_valid sgs_ctx matches 1 run return 0',
        f'data modify entity {C} data.sgs.prompt.lord_used set value 1',
        'function sanguosha:prompt/suspend',
        'data modify storage sanguosha:runtime frame set from storage sanguosha:runtime prompt',
        'data modify storage sanguosha:runtime frame.lord set from storage sanguosha:runtime frame.actor',
        'data modify storage sanguosha:runtime frame.help_cursor set value 0',
        'data modify storage sanguosha:runtime frame.help_kind set value "slash"',
        'data modify storage sanguosha:runtime frame.help_kingdom set value "shu"',
        f'execute if score {A} sgs_hero matches 1 run data modify storage sanguosha:runtime frame.help_kind set value "jink"',
        f'execute if score {A} sgs_hero matches 1 run data modify storage sanguosha:runtime frame.help_kingdom set value "wei"',
        'function sanguosha:lord/seek with storage sanguosha:runtime frame',
    ])
    put('lord/seek',[
        '$scoreboard players set #help_cursor sgs_ctx $(help_cursor)',
        f'execute if score #help_cursor sgs_ctx >= {C} sgs_count run return 0',
        'scoreboard players set #helper sgs_ctx 0',
        f'$execute as {B} if score @s sgs_alive matches 1 if score @s sgs_order matches $(help_cursor) unless score @s sgs_seat matches $(lord) if data entity @s data.sgs.kingdom{{key:"$(help_kingdom)"}} run scoreboard players operation #helper sgs_ctx = @s sgs_seat',
        'execute if score #helper sgs_ctx matches 1.. run return run function sanguosha:lord/ask with storage sanguosha:runtime frame',
        'function sanguosha:lord/advance with storage sanguosha:runtime frame',
    ])
    put('lord/advance',[
        '$scoreboard players set #help_cursor sgs_ctx $(help_cursor)','scoreboard players add #help_cursor sgs_ctx 1',
        'execute store result storage sanguosha:runtime frame.help_cursor int 1 run scoreboard players get #help_cursor sgs_ctx',
        'data modify storage sanguosha:runtime frame.fn set value "sanguosha:lord/seek"','function sanguosha:queue/copy',
    ])
    put('lord/ask',[
        'data modify storage sanguosha:runtime prompt set from storage sanguosha:runtime frame',
        'execute store result storage sanguosha:runtime prompt.actor int 1 run scoreboard players get #helper sgs_ctx',
        'data modify storage sanguosha:runtime prompt.prompt_kind set from storage sanguosha:runtime frame.help_kind',
        'data modify storage sanguosha:runtime prompt.need set value 1',
        'data modify storage sanguosha:runtime prompt.ignore_armor set value 0',
        'data remove storage sanguosha:runtime prompt.diagram_used',
        'data remove storage sanguosha:runtime prompt.lord_used',
        'data modify storage sanguosha:runtime prompt.accept set value "sanguosha:lord/helped"',
        'data modify storage sanguosha:runtime prompt.reject set value "sanguosha:lord/advance"',
        'data modify storage sanguosha:runtime prompt.prompt_text set value {text:"主公请求帮助：打出对应的杀或闪，也可放弃。",color:"gold"}',
        'function sanguosha:prompt/open',
    ])
    put('lord/helped',[
        'execute if data storage sanguosha:runtime frame{suspended:0} run return run function sanguosha:lord/active_helped with storage sanguosha:runtime frame',
        'function sanguosha:combat/parent_answer with storage sanguosha:runtime frame',
    ])
    put('lord/jijiang_active',[
        f'execute unless score {C} sgs_mode matches 0 run return 0',
        f'execute unless score {A} sgs_role matches 1 run return 0',
        'data modify storage sanguosha:runtime frame.skill set value "jijiang_target"',
        'function sanguosha:skill/select with storage sanguosha:runtime frame',
    ])
    put('skill/apply_jijiang_target',[
        'data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.targets[0]',
        'data modify storage sanguosha:runtime frame.lord set from storage sanguosha:runtime frame.actor',
        'data modify storage sanguosha:runtime frame.help_cursor set value 0',
        'data modify storage sanguosha:runtime frame.help_kind set value "slash"',
        'data modify storage sanguosha:runtime frame.help_kingdom set value "shu"',
        'data modify storage sanguosha:runtime frame.suspended set value 0',
        'function sanguosha:lord/seek with storage sanguosha:runtime frame',
        'function sanguosha:feedback/skill {key:"jijiang"}',
    ])
    put('lord/active_helped',[
        'data modify storage sanguosha:runtime frame.actor set from storage sanguosha:runtime frame.lord',
        'data modify storage sanguosha:runtime frame.source set from storage sanguosha:runtime frame.lord',
        'data modify storage sanguosha:runtime frame.kind set value 1',
        'data modify storage sanguosha:runtime frame.card set value 0',
        'function sanguosha:queue/context with storage sanguosha:runtime frame',
        'function sanguosha:effect/kind_1 with storage sanguosha:runtime frame',
    ])
    put('lord/active_response',[
        # A helper's actual card stays in processing for Jianxiong and retains
        # its nature/colour. It is used by the lord, not discarded before use.
        'function sanguosha:prompt/close',
        'function sanguosha:feedback/response with storage sanguosha:runtime response',
        'data modify storage sanguosha:runtime frame.actor set from storage sanguosha:runtime frame.lord',
        'data modify storage sanguosha:runtime frame.source set from storage sanguosha:runtime frame.lord',
        'data modify storage sanguosha:runtime frame.card set from storage sanguosha:runtime response.id',
        'data modify storage sanguosha:runtime frame.kind set from storage sanguosha:runtime response.effective_kind',
        *[f'data modify storage sanguosha:runtime frame.{key} set from storage sanguosha:runtime response.{key}' for key in ('red','suit','rank','zone')],
        'data modify storage sanguosha:runtime frame.skill set value "jijiang"',
        'data modify storage sanguosha:runtime frame.materials set value []',
        'data modify storage sanguosha:runtime frame.targets set value []',
        'data modify storage sanguosha:runtime frame.element set value "normal"',
        'execute if data storage sanguosha:runtime frame{kind:5} run data modify storage sanguosha:runtime frame.element set value "fire"',
        'execute if data storage sanguosha:runtime frame{kind:6} run data modify storage sanguosha:runtime frame.element set value "thunder"',
        'data modify storage sanguosha:runtime frame.fn set value "sanguosha:action/resolve"',
        'function sanguosha:lord/schedule_cleanup with storage sanguosha:runtime frame',
        'function sanguosha:queue/copy',
        # Queue before committing: loss-of-last-card/equipment triggers must
        # settle ahead of the attack while its physical card is preserved.
        'data modify storage sanguosha:runtime cost set from storage sanguosha:runtime response',
        'function sanguosha:card/commit_from with storage sanguosha:runtime cost',
        'function sanguosha:queue/context with storage sanguosha:runtime frame',
        'function sanguosha:feedback/card with storage sanguosha:runtime frame',
        'function sanguosha:system/bump',
    ])
    put('lord/schedule_cleanup',push('card/cleanup',card='$(card)'))
    put('skill/apply_yiji',[
        'function sanguosha:skill/give_selected',
        'data modify storage sanguosha:runtime yiji_costs set from storage sanguosha:runtime frame.selected',
        'function sanguosha:skill/yiji_trim',
        'function sanguosha:system/bump',
        f'execute if data entity {A} data.sgs.yiji[0] run function sanguosha:skill/select with storage sanguosha:runtime frame',
    ])
    put('skill/yiji_trim',[
        'execute unless data storage sanguosha:runtime yiji_costs[0] run return 0',
        'data modify storage sanguosha:runtime yiji_cost set from storage sanguosha:runtime yiji_costs[0]',
        'data remove storage sanguosha:runtime yiji_costs[0]',
        'function sanguosha:skill/yiji_trim_one with storage sanguosha:runtime yiji_cost',
        'function sanguosha:skill/yiji_trim',
    ])
    put('skill/yiji_trim_one',f'$data remove entity {A} data.sgs.yiji[{{id:$(id)}}]')
    put('skill/apply_spear',[
        'data modify storage sanguosha:runtime frame.kind set value 1',
        'data modify storage sanguosha:runtime frame.card set value 0',
        'function sanguosha:combat/spear_color',
        'data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.targets[0]',
        'data modify storage sanguosha:runtime frame.materials set from storage sanguosha:runtime frame.selected',
        'data modify storage sanguosha:runtime frame.costs set from storage sanguosha:runtime frame.selected',
        'function sanguosha:queue/context with storage sanguosha:runtime frame',
        'function sanguosha:feedback/card with storage sanguosha:runtime frame',
        'data modify storage sanguosha:runtime frame.fn set value "sanguosha:effect/kind_1"',
        'function sanguosha:card/material_cleanup_schedule',
        'function sanguosha:queue/copy',
        'function sanguosha:card/commit_materials',
        'function sanguosha:combat/weapon_voice {key:"spear"}',
    ])
    put('card/commit_materials',[
        'data modify storage sanguosha:runtime costs set from storage sanguosha:runtime frame.costs',
        'function sanguosha:card/commit_material_loop',
    ])
    put('card/commit_material_loop',[
        'execute unless data storage sanguosha:runtime costs[0] run return 0',
        'data modify storage sanguosha:runtime cost set from storage sanguosha:runtime costs[0]',
        'data remove storage sanguosha:runtime costs[0]',
        'function sanguosha:card/commit_material with storage sanguosha:runtime cost',
        'function sanguosha:card/commit_material_loop',
    ])
    put('card/commit_material',[
        'function sanguosha:card/commit_from with storage sanguosha:runtime cost',
    ])
    put('card/material_cleanup_schedule',[
        'data modify storage sanguosha:runtime clean_costs set from storage sanguosha:runtime frame.costs',
        'function sanguosha:card/material_cleanup_loop',
    ])
    put('card/material_cleanup_loop',[
        'execute unless data storage sanguosha:runtime clean_costs[0] run return 0',
        'data modify storage sanguosha:runtime clean_cost set from storage sanguosha:runtime clean_costs[0]',
        'data remove storage sanguosha:runtime clean_costs[0]',
        'function sanguosha:card/material_cleanup_one with storage sanguosha:runtime clean_cost',
        'function sanguosha:card/material_cleanup_loop',
    ])
    put('card/material_cleanup_one',[push('card/cleanup',card='$(id)')])
    put('combat/spear_color',[
        'data modify storage sanguosha:runtime spear_first set from storage sanguosha:runtime frame.selected[0]',
        'data modify storage sanguosha:runtime spear_second set from storage sanguosha:runtime frame.selected[1]',
        'function sanguosha:combat/spear_first_color with storage sanguosha:runtime spear_first',
        'function sanguosha:combat/spear_second_color with storage sanguosha:runtime spear_second',
        'data modify storage sanguosha:runtime frame.red set value -1',
        'execute if score #spear_color_a sgs_ctx = #spear_color_b sgs_ctx store result storage sanguosha:runtime frame.red int 1 run scoreboard players get #spear_color_a sgs_ctx',
    ])
    put('combat/spear_first_color',[f'$execute store result score #spear_color_a sgs_ctx run data get entity {A} data.sgs.hand[{{id:$(id)}}].red'])
    put('combat/spear_second_color',[f'$execute store result score #spear_color_b sgs_ctx run data get entity {A} data.sgs.hand[{{id:$(id)}}].red'])
    put('response/spear',[
        f'data modify storage sanguosha:runtime frame set from entity {C} data.sgs.prompt',
        'function sanguosha:queue/context with storage sanguosha:runtime frame',
        f'execute unless data entity {A} data.sgs.equipment.weapon{{key:"spear"}} run return 0',
        'scoreboard players set #spear_response sgs_ctx 0',
        *[f'execute if data storage sanguosha:runtime frame{{prompt_kind:"{kind}"}} run scoreboard players set #spear_response sgs_ctx 1' for kind in ('slash','duel','collateral_slash','blade_slash')],
        'execute unless score #spear_response sgs_ctx matches 1 run return 0',
        'function sanguosha:prompt/suspend',
        'data modify storage sanguosha:runtime frame set from storage sanguosha:runtime prompt',
        'data modify storage sanguosha:runtime frame.parent_kind set from storage sanguosha:runtime frame.prompt_kind',
        'data modify storage sanguosha:runtime frame.skill set value "spear_response"',
        'function sanguosha:skill/select with storage sanguosha:runtime frame',
    ])
    put('skill/apply_spear_response',[
        'function sanguosha:combat/spear_color',
        'data modify storage sanguosha:runtime frame.materials set from storage sanguosha:runtime frame.selected',
        'data modify storage sanguosha:runtime frame.costs set from storage sanguosha:runtime frame.selected',
        'data modify storage sanguosha:runtime spear_action set from storage sanguosha:runtime frame',
        'function sanguosha:combat/spear_parent with storage sanguosha:runtime frame',
        'execute if data storage sanguosha:runtime spear_parent{accept:"sanguosha:lord/helped",suspended:0} run return run function sanguosha:lord/spear_active',
        'execute if data storage sanguosha:runtime frame{parent_kind:"collateral_slash"} run return run function sanguosha:combat/spear_used',
        'execute if data storage sanguosha:runtime frame{parent_kind:"blade_slash"} run return run function sanguosha:combat/spear_used',
        f'execute store result storage sanguosha:runtime spear_action.cost_owner int 1 run scoreboard players get {A} sgs_seat',
        'function sanguosha:combat/parent_answer with storage sanguosha:runtime frame',
        'function sanguosha:combat/spear_discard with storage sanguosha:runtime spear_action',
    ])
    put('combat/spear_parent',[
        'data modify storage sanguosha:runtime spear_parent set value {}',
        f'$data modify storage sanguosha:runtime spear_parent set from entity {C} data.sgs.suspended.p$(suspended)',
    ])
    put('lord/spear_active',[
        'function sanguosha:prompt/resume with storage sanguosha:runtime frame','function sanguosha:prompt/close',
        'data modify storage sanguosha:runtime frame set from storage sanguosha:runtime spear_action',
        'data modify storage sanguosha:runtime frame.actor set from storage sanguosha:runtime spear_parent.lord',
        'data modify storage sanguosha:runtime frame.source set from storage sanguosha:runtime spear_parent.lord',
        'data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime spear_parent.target',
        'data modify storage sanguosha:runtime frame.kind set value 1','data modify storage sanguosha:runtime frame.card set value 0',
        'data modify storage sanguosha:runtime frame.skill set value "jijiang"',
        'data modify storage sanguosha:runtime frame.targets set value []',
        'data modify storage sanguosha:runtime frame.fn set value "sanguosha:action/resolve"',
        'function sanguosha:card/material_cleanup_schedule','function sanguosha:queue/copy',
        'function sanguosha:card/commit_materials',
        'function sanguosha:queue/context with storage sanguosha:runtime frame',
        'function sanguosha:feedback/card with storage sanguosha:runtime frame','function sanguosha:system/bump',
    ])
    put('combat/spear_discard',[
        f'tag {A} remove sgs.actor',f'$execute as {B} if score @s sgs_seat matches $(cost_owner) run tag @s add sgs.actor',
        'data modify storage sanguosha:runtime costs set from storage sanguosha:runtime spear_action.selected',
        'function sanguosha:skill/discard_loop',
        'data modify storage sanguosha:runtime history_action set from storage sanguosha:runtime spear_action',
        'data modify storage sanguosha:runtime history_action.kind set value 1','data modify storage sanguosha:runtime history_action.card set value 0',
        f'execute as {A} run function sanguosha:history/set with storage sanguosha:runtime history_action',
        say_action('将两张手牌当杀打出。'),
        'function sanguosha:queue/context with storage sanguosha:runtime frame',
    ])
    put('combat/spear_used',[
        'function sanguosha:prompt/resume with storage sanguosha:runtime frame','function sanguosha:prompt/close',
        'data modify storage sanguosha:runtime frame set from storage sanguosha:runtime spear_action',
        'data modify storage sanguosha:runtime frame.source set from storage sanguosha:runtime frame.actor',
        'data modify storage sanguosha:runtime frame.kind set value 1','data modify storage sanguosha:runtime frame.card set value 0',
        'data modify storage sanguosha:runtime frame.prompt_kind set value "jink"',
        'data modify storage sanguosha:runtime frame.targets set value []',
        'function sanguosha:queue/context with storage sanguosha:runtime frame',
        'data modify storage sanguosha:runtime frame.amount set value 1',
        f'execute if score {A} sgs_drunk matches 1 run data modify storage sanguosha:runtime frame.amount set value 2',
        f'scoreboard players set {A} sgs_drunk 0',
        'function sanguosha:feedback/card with storage sanguosha:runtime frame',
        'data modify storage sanguosha:runtime frame.fn set value "sanguosha:slash/start"',
        'function sanguosha:card/material_cleanup_schedule','function sanguosha:queue/copy','function sanguosha:card/commit_materials',
    ])
    put('skill/apply_halberd',[
        'data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.targets[0]',
        'function sanguosha:queue/context with storage sanguosha:runtime frame',
        'function sanguosha:action/commit with storage sanguosha:runtime frame',
    ])
    put('skill/halberd_start',[
        f'execute unless data entity {A} data.sgs.equipment.weapon{{key:"halberd"}} run return 0',
        f'execute store result score #halberd_hand sgs_ctx run data get entity {A} data.sgs.hand',
        'execute unless score #halberd_hand sgs_ctx matches 1 run return run '+msg('方天画戟的额外目标只在使用最后一张手牌杀时生效。','red'),
        f'data modify storage sanguosha:runtime response set from entity {A} data.sgs.hand[0]',
        'data modify storage sanguosha:runtime response.zone set value "hand"',
        f'execute as {O} run function sanguosha:input/prepare',
        'scoreboard players set #is_slash sgs_ctx 0',
        *[f'execute if data storage sanguosha:runtime frame{{kind:{kind}}} run scoreboard players set #is_slash sgs_ctx 1' for kind in (1,5,6)],
        'execute unless score #is_slash sgs_ctx matches 1 run return run '+msg('最后一张牌需要是杀，或先启用合法的杀转换技能。','red'),
        'data modify storage sanguosha:runtime frame.skill set value "halberd"',
        'function sanguosha:skill/select with storage sanguosha:runtime frame',
    ])


if __name__=='__main__':build()
