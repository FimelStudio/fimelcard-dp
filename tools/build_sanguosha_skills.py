"""经典 25 将技能：事件触发、可选效果及技能选择的规则入口。"""
from sanguosha_codegen import *
from sanguosha_catalog import HEROES,SKILLS,CARDS
from build_sanguosha_cards import prompt


SELECTION_TEXT={
    'rende':'仁德：选择要赠送的手牌和一名其他角色。可多次赠送，累计满两张仅回复一次体力。',
    'zhiheng':'制衡：选择任意数量的手牌／装备，弃置后摸相同数量；本阶段限一次。',
    'fanjian':'反间：选择一名其他角色；由其猜花色后获得你的一张随机手牌。',
    'jieyin':'结姻：选择两张手牌和一名受伤的其他男性角色，你们各回复1点体力。',
    'qingnang':'青囊：选择一张手牌和一名受伤角色（可以是自己），弃牌并令其回复1点体力。',
    'lijian':'离间：选择一张手牌／装备和两名其他男性角色，令两者决斗；第二名先响应杀。',
    'tuxi':'突袭：选择一至两名有手牌的其他角色，再分别点击一张手牌牌背获得；放弃则正常摸两张。',
    'ganglie_cost':'刚烈：选择并弃置两张手牌；或点击放弃，受到夏侯惇造成的1点普通伤害。',
    'yiji':'遗计：只可分配本次摸到的两张牌。选择牌和接收者，可分开赠送；放弃则保留剩余牌。',
    'axe_cost':'贯石斧：选择两张手牌／装备弃置，此杀仍命中；不能弃置贯石斧本身。',
    'spear':'丈八蛇矛：选择两张手牌当杀，并选择攻击范围内的另一名角色。',
    'spear_response':'丈八蛇矛：选择两张手牌，当一张杀完成本次响应；确认前不会扣牌。',
    'liuli':'流离：选择一张手牌／装备和你弃牌后攻击范围内的其他角色；不能转给出杀者。',
    'jijiang_target':'激将：选择你攻击范围内可被杀的另一名角色，再依次询问蜀将是否提供杀。',
    'halberd':'方天画戟：选择一至三名合法目标，用最后一张手牌杀攻击这些角色。',
    'iron_chain':'铁索连环：选择1～2名角色，或不选目标直接确认重铸摸一张牌。确认前不扣牌。',
}


def build():
    put('skill/offer',[
        f'execute unless score {A} sgs_alive matches 1 run return 0',
        'data modify storage sanguosha:runtime prompt set from storage sanguosha:runtime frame',
        '$data modify storage sanguosha:runtime prompt.accept set value "sanguosha:skill/$(skill)"',
        'data modify storage sanguosha:runtime prompt.reject set from storage sanguosha:runtime frame.continuation',
        'data modify storage sanguosha:runtime prompt.prompt_kind set value "optional"',
        'data modify storage sanguosha:runtime skill_info set value {name:"装备能力"}',
        '$execute if data storage sanguosha:catalog card_types[{key:"$(skill)"}] run data modify storage sanguosha:runtime skill_info set from storage sanguosha:catalog card_types[{key:"$(skill)"}]',
        '$execute if data storage sanguosha:catalog skills[{key:"$(skill)"}] run data modify storage sanguosha:runtime skill_info set from storage sanguosha:catalog skills[{key:"$(skill)"}]',
        'data modify storage sanguosha:runtime prompt.prompt_text set value {text:"是否发动技能：",color:"light_purple",extra:[]}',
        'data modify storage sanguosha:runtime prompt.prompt_text.extra append value {text:""}',
        'data modify storage sanguosha:runtime prompt.prompt_text.extra[-1].text set from storage sanguosha:runtime skill_info.name',
        'function sanguosha:prompt/open',
    ])
    put('hooks/self_offer',[
        '$data modify storage sanguosha:runtime hook set value {event:{fn:"sanguosha:skill/offer",skill:"$(skill)",actor:0}}',
        'execute store result storage sanguosha:runtime hook.event.actor int 1 run scoreboard players get @s sgs_seat',
        'function sanguosha:queue/push with storage sanguosha:runtime hook',
    ])
    put('hooks/hand_changed',[
        'execute unless score @s sgs_alive matches 1 run return 0',
        'execute if score @s sgs_hero matches 21 unless data entity @s data.sgs.hand[0] run function sanguosha:hooks/self_offer {skill:"lianying"}',
    ])
    put('hooks/equipment_lost',[
        'execute unless score @s sgs_alive matches 1 run return 0',
        'execute if data storage sanguosha:runtime lost{key:"silver_lion"} run function sanguosha:health/heal {n:1}',
        'execute if score @s sgs_hero matches 22 run function sanguosha:hooks/self_offer {skill:"xiaoji"}',
    ])
    put('hooks/prepare',[
        f'execute if score {A} sgs_hero matches 7 run '+push('skill/offer',actor='$(actor)',skill='luoshen'),
        f'execute if score {A} sgs_hero matches 11 run '+push('skill/offer',actor='$(actor)',skill='guanxing'),
    ])
    # Prefix $ belongs to the entire execute command, not after "run".
    for name in ('hooks/prepare',):
        path=ROOT/'function'/(name+'.mcfunction')
        text=path.read_text(encoding='utf8');put(name,[('$'+line.replace('run $function','run function')) if 'run $function' in line else line for line in text.splitlines()])
    put('hooks/draw',[
        f'$execute if score {A} sgs_hero matches 4 run '+event('skill/offer',actor='$(actor)',skill='tuxi',continuation='sanguosha:turn/draw_normal').replace('"$(actor)"','$(actor)'),
        f'$execute if score {A} sgs_hero matches 5 run '+event('skill/offer',actor='$(actor)',skill='luoyi',continuation='sanguosha:turn/draw_normal').replace('"$(actor)"','$(actor)'),
        f'$execute if score {A} sgs_hero matches 19 run '+event('skill/offer',actor='$(actor)',skill='yingzi',continuation='sanguosha:turn/draw_normal').replace('"$(actor)"','$(actor)'),
        f'execute unless score {A} sgs_hero matches 4 unless score {A} sgs_hero matches 5 unless score {A} sgs_hero matches 19 run function sanguosha:turn/draw_normal',
    ])
    put('hooks/discard',[
        f'$execute if score {A} sgs_hero matches 17 if score {A} sgs_slashany matches 0 run return run function sanguosha:queue/push '+js({'event':{'fn':'sanguosha:skill/offer','actor':'$(actor)','skill':'keji','continuation':'sanguosha:turn/discard_check'}}).replace('"$(actor)"','$(actor)'),
        'function sanguosha:turn/discard_check with storage sanguosha:runtime frame',
    ])
    put('hooks/finish',[
        f'scoreboard players set {A} sgs_luoyi 0',
        f'scoreboard players set {A} sgs_drunk 0',
        f'$execute if score {A} sgs_hero matches 25 run '+event('skill/offer',actor='$(actor)',skill='biyue').replace('"$(actor)"','$(actor)'),
    ])
    put('hooks/used',[
        f'execute unless score {A} sgs_hero matches 14 run return 0',
        'execute if data storage sanguosha:runtime frame{kind:18,target:0,targets:[]} run return 0',
        *[f'$execute if data storage sanguosha:runtime frame{{kind:{c["kind"]}}} run '+event('skill/offer',actor='$(actor)',skill='jizhi').replace('"$(actor)"','$(actor)') for c in CARDS.values() if c['category']=='trick'],
    ])
    put('hooks/damaged',[
        'function sanguosha:combat/kylin_offer',
        '$data modify storage sanguosha:runtime frame.actor set value $(target)',
        'function sanguosha:queue/context with storage sanguosha:runtime frame',
        f'execute if score {A} sgs_hero matches 1 run function sanguosha:skill/offer_jianxiong with storage sanguosha:runtime frame',
        f'$execute if score {A} sgs_hero matches 2 if score {S} sgs_alive matches 1 run '+event('skill/offer',actor='$(target)',source='$(source)',target='$(target)',skill='fankui').replace('"$(target)"','$(target)').replace('"$(source)"','$(source)'),
        f'$execute if score {A} sgs_hero matches 3 if score {S} sgs_alive matches 1 run '+event('skill/offer',actor='$(target)',source='$(source)',target='$(source)',skill='ganglie').replace('"$(target)"','$(target)').replace('"$(source)"','$(source)'),
        f'execute if score {A} sgs_hero matches 6 run function sanguosha:skill/yiji_offers with storage sanguosha:runtime frame',
    ])
    for key,n in [('yingzi',3),('jizhi',1),('biyue',1),('xiaoji',2),('lianying',1)]:
        put('skill/'+key,[f'execute as {A} run function sanguosha:deck/draw {{n:{n}}}',f'function sanguosha:feedback/skill {{key:"{key}"}}'])
    put('skill/luoyi',[f'scoreboard players set {A} sgs_luoyi 1',f'execute as {A} run function sanguosha:deck/draw {{n:1}}','function sanguosha:feedback/skill {key:"luoyi"}'])
    put('skill/keji',['function sanguosha:feedback/skill {key:"keji"}','function sanguosha:turn/finish with storage sanguosha:runtime frame'])
    put('skill/jianxiong',[
        f'$execute if data entity {C} data.sgs.processing[{{id:$(card)}}] run data modify entity {A} data.sgs.hand append from entity {C} data.sgs.processing[{{id:$(card)}}]',
        f'$data remove entity {C} data.sgs.processing[{{id:$(card)}}]',
        'data modify storage sanguosha:runtime gain_materials set from storage sanguosha:runtime frame.materials',
        'function sanguosha:skill/jianxiong_materials',
        'function sanguosha:feedback/skill {key:"jianxiong"}','function sanguosha:system/bump',
    ])
    put('skill/offer_jianxiong',[
        f'$execute unless data entity {C} data.sgs.processing[{{id:$(card)}}] unless data storage sanguosha:runtime frame.materials[0] run return 0',
        'data modify storage sanguosha:runtime offered set from storage sanguosha:runtime frame',
        'data modify storage sanguosha:runtime offered.actor set from storage sanguosha:runtime frame.target',
        'data modify storage sanguosha:runtime offered.skill set value "jianxiong"',
        'data modify storage sanguosha:runtime offered.fn set value "sanguosha:skill/offer"',
        f'data modify entity {C} data.sgs.queue prepend from storage sanguosha:runtime offered',
    ])
    put('skill/jianxiong_materials',[
        'execute unless data storage sanguosha:runtime gain_materials[0] run return 0',
        'data modify storage sanguosha:runtime gain_material set from storage sanguosha:runtime gain_materials[0]',
        'data remove storage sanguosha:runtime gain_materials[0]',
        'function sanguosha:skill/jianxiong_material with storage sanguosha:runtime gain_material',
        'function sanguosha:skill/jianxiong_materials',
    ])
    put('skill/jianxiong_material',[
        f'$execute if data entity {C} data.sgs.processing[{{id:$(id)}}] run data modify entity {A} data.sgs.hand append from entity {C} data.sgs.processing[{{id:$(id)}}]',
        f'$data remove entity {C} data.sgs.processing[{{id:$(id)}}]',
    ])
    put('skill/fankui',[
        '$data modify storage sanguosha:runtime frame.target set value $(source)',
        '$data modify storage sanguosha:runtime frame.source set value $(actor)',
        'data modify storage sanguosha:runtime frame.kind set value 9',
        'data modify storage sanguosha:runtime frame.flags set value 1',
        'function sanguosha:queue/context with storage sanguosha:runtime frame',
        f'execute unless data entity {T} data.sgs.hand[0] unless data entity {T} data.sgs.equipment.weapon.id unless data entity {T} data.sgs.equipment.armor.id unless data entity {T} data.sgs.equipment.offhorse.id unless data entity {T} data.sgs.equipment.defhorse.id run return 0',
        *prompt('zone','反馈：获得伤害来源的一张手牌或装备，不能取判定区。','response/zone','engine/noop',actor='$(actor)'),
        'function sanguosha:feedback/skill {key:"fankui"}',
    ])
    put('skill/ganglie',[
        'data modify storage sanguosha:runtime frame.reason set value "ganglie"',
        'data modify storage sanguosha:runtime frame.continuation set value "sanguosha:skill/ganglie_result"',
        'function sanguosha:judge/start with storage sanguosha:runtime frame',
        'function sanguosha:feedback/skill {key:"ganglie"}',
    ])
    put('skill/ganglie_result',[
        '$execute if predicate {condition:"minecraft:value_check",value:$(jsuit),range:1} run return 0',
        'data modify storage sanguosha:runtime frame.ganglie_source set from storage sanguosha:runtime frame.actor',
        'data modify storage sanguosha:runtime frame.actor set from storage sanguosha:runtime frame.source',
        'data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.source',
        'data modify storage sanguosha:runtime frame.source set from storage sanguosha:runtime frame.ganglie_source',
        'data modify storage sanguosha:runtime frame.kind set value 0',
        'data modify storage sanguosha:runtime frame.card set value 0',
        'data modify storage sanguosha:runtime frame.materials set value []',
        'data modify storage sanguosha:runtime frame.element set value "normal"',
        'data modify storage sanguosha:runtime frame.prompt_kind set value ""',
        'data modify storage sanguosha:runtime frame.ignore_armor set value 0',
        'data modify storage sanguosha:runtime frame.chain_damage set value 0',
        'data modify storage sanguosha:runtime frame.skill set value "ganglie_cost"',
        'data modify storage sanguosha:runtime frame.amount set value 1',
        'function sanguosha:skill/select with storage sanguosha:runtime frame',
    ])
    put('skill/luoshen',[
        'data modify storage sanguosha:runtime frame.reason set value "luoshen"',
        'data modify storage sanguosha:runtime frame.continuation set value "sanguosha:skill/luoshen_result"',
        'function sanguosha:judge/start with storage sanguosha:runtime frame',
        'function sanguosha:feedback/skill {key:"luoshen"}',
    ])
    put('skill/luoshen_result',[
        '$execute unless predicate {condition:"minecraft:value_check",value:$(jred),range:0} run return 0',
        '$execute if predicate {condition:"minecraft:value_check",value:$(jcard),range:0} run return 0',
        f'$execute if data entity {C} data.sgs.discard[{{id:$(jcard)}}] run data modify entity {A} data.sgs.hand append from entity {C} data.sgs.discard[{{id:$(jcard)}}]',
        f'$data remove entity {C} data.sgs.discard[{{id:$(jcard)}}]',
        push('skill/offer',actor='$(actor)',skill='luoshen'),
        'function sanguosha:system/bump',
    ])
    put('skill/guanxing',[
        f'data modify entity {C} data.sgs.guanxing set value {{layout:2,top:[],bottom:[]}}',
        'scoreboard players set #gx_left sgs_ctx 0',
        f'execute as {B} if score @s sgs_alive matches 1 run scoreboard players add #gx_left sgs_ctx 1',
        'execute if score #gx_left sgs_ctx matches 6.. run scoreboard players set #gx_left sgs_ctx 5',
        'function sanguosha:skill/guanxing_draw',
        *prompt('guanxing','观星：点击牌面，在牌顶区与牌底区之间移动。','skill/guanxing_done','skill/guanxing_done',actor='$(actor)'),
    ])
    put('skill/guanxing_draw',[
        'execute if score #gx_left sgs_ctx matches ..0 run return 0','scoreboard players remove #gx_left sgs_ctx 1',
        'function sanguosha:deck/refill',f'execute unless data entity {C} data.sgs.deck[0] run return 0',
        # Both visible rows run bottom-to-top, left-to-right. Keep the next
        # draw at the right edge without changing the untouched deck order.
        f'data modify entity {C} data.sgs.guanxing.top prepend from entity {C} data.sgs.deck[0]',
        f'data remove entity {C} data.sgs.deck[0]','function sanguosha:skill/guanxing_draw',
    ])
    put('skill/guanxing_pick',[
        f'$execute unless data entity {C} data.sgs.guanxing.$(from)[{{id:$(id)}}] run return 0',
        f'$data modify entity {C} data.sgs.guanxing.$(zone) append from entity {C} data.sgs.guanxing.$(from)[{{id:$(id)}}]',
        f'$data remove entity {C} data.sgs.guanxing.$(from)[{{id:$(id)}}]',
        'function sanguosha:system/bump',
    ])
    # Convert a pending pre-update selection once, preserving its old outcome.
    put('skill/guanxing_layout',[
        f'execute if data entity {C} data.sgs.guanxing{{layout:2}} run return 0',
        f'data modify entity {C} data.sgs.guanxing.top append from entity {C} data.sgs.guanxing.remaining[]',
        'function sanguosha:skill/guanxing_reverse {zone:"top"}',
        'function sanguosha:skill/guanxing_reverse {zone:"bottom"}',
        f'data remove entity {C} data.sgs.guanxing.remaining',
        f'data modify entity {C} data.sgs.guanxing.layout set value 2',
    ])
    # Supply the zone explicitly before recursing; it must not depend on a
    # stale UI row when a prompt is accepted without reopening its dialog.
    put('skill/guanxing_reverse',[
        '$data modify storage sanguosha:ui gx_migration set value {zone:"$(zone)"}',
        'data modify storage sanguosha:ui gx_reversed set value []',
        'function sanguosha:skill/guanxing_reverse_loop with storage sanguosha:ui gx_migration',
        f'$data modify entity {C} data.sgs.guanxing.$(zone) set from storage sanguosha:ui gx_reversed',
    ])
    put('skill/guanxing_reverse_loop',[
        f'$execute unless data entity {C} data.sgs.guanxing.$(zone)[-1] run return 0',
        f'$data modify storage sanguosha:ui gx_reversed append from entity {C} data.sgs.guanxing.$(zone)[-1]',
        f'$data remove entity {C} data.sgs.guanxing.$(zone)[-1]',
        'function sanguosha:skill/guanxing_reverse_loop with storage sanguosha:ui gx_migration',
    ])
    put('skill/guanxing_done',[
        'function sanguosha:skill/guanxing_layout',
        'function sanguosha:skill/guanxing_restore_top',
        'function sanguosha:skill/guanxing_restore_bottom',
        f'data remove entity {C} data.sgs.guanxing','function sanguosha:system/bump',
    ])
    put('skill/guanxing_restore_top',[
        f'execute unless data entity {C} data.sgs.guanxing.top[0] run return 0',
        f'data modify entity {C} data.sgs.deck prepend from entity {C} data.sgs.guanxing.top[0]',
        f'data remove entity {C} data.sgs.guanxing.top[0]',
        'function sanguosha:skill/guanxing_restore_top',
    ])
    put('skill/guanxing_restore_bottom',[
        f'execute unless data entity {C} data.sgs.guanxing.bottom[-1] run return 0',
        f'data modify entity {C} data.sgs.deck append from entity {C} data.sgs.guanxing.bottom[-1]',
        f'data remove entity {C} data.sgs.guanxing.bottom[-1]',
        'function sanguosha:skill/guanxing_restore_bottom',
    ])
    put('skill/yiji_offers',[
        '$scoreboard players set #yiji_left sgs_ctx $(amount)',
        'function sanguosha:skill/yiji_offer_loop with storage sanguosha:runtime frame',
    ])
    put('skill/yiji_offer_loop',[
        'execute if score #yiji_left sgs_ctx matches ..0 run return 0','scoreboard players remove #yiji_left sgs_ctx 1',
        push('skill/offer',actor='$(actor)',skill='yiji'),
        'function sanguosha:skill/yiji_offer_loop with storage sanguosha:runtime frame',
    ])
    put('skill/yiji',[
        f'execute store result storage sanguosha:runtime frame.before int 1 run data get entity {A} data.sgs.hand',
        f'execute as {A} run function sanguosha:deck/draw {{n:2}}',
        'function sanguosha:skill/yiji_record with storage sanguosha:runtime frame',
        'data modify storage sanguosha:runtime frame.skill set value "yiji"',
        'function sanguosha:skill/select with storage sanguosha:runtime frame',
        'function sanguosha:feedback/skill {key:"yiji"}',
    ])
    put('skill/yiji_record',[
        f'data modify entity {A} data.sgs.yiji set value []',
        f'$execute if data entity {A} data.sgs.hand[$(before)] run data modify entity {A} data.sgs.yiji append from entity {A} data.sgs.hand[$(before)]',
        '$scoreboard players set #yiji_next sgs_ctx $(before)','scoreboard players add #yiji_next sgs_ctx 1',
        'execute store result storage sanguosha:runtime frame.before int 1 run scoreboard players get #yiji_next sgs_ctx',
        'function sanguosha:skill/yiji_record_second with storage sanguosha:runtime frame',
    ])
    put('skill/yiji_record_second',[
        f'$execute if data entity {A} data.sgs.hand[$(before)] run data modify entity {A} data.sgs.yiji append from entity {A} data.sgs.hand[$(before)]',
    ])
    put('skill/yiji_give',[
        # Selection validation below restricts costs to data.sgs.yiji IDs.
        'function sanguosha:skill/give_selected with storage sanguosha:runtime frame',
    ])
    put('skill/tuxi',[
        'data modify storage sanguosha:runtime frame.skill set value "tuxi"',
        'function sanguosha:skill/select with storage sanguosha:runtime frame',
    ])
    # Active skills and conversion modes share one selection surface. The
    # specification controls card counts, zone access and target predicates.
    specifications={
        'rende':dict(min_cards=1,max_cards=160,equipment=0,min_targets=1,max_targets=1,target='other',once=0),
        'zhiheng':dict(min_cards=1,max_cards=160,equipment=1,min_targets=0,max_targets=0,target='none',once=1),
        'kurou':dict(min_cards=0,max_cards=0,equipment=0,min_targets=0,max_targets=0,target='none',once=0),
        'fanjian':dict(min_cards=0,max_cards=0,equipment=0,min_targets=1,max_targets=1,target='other',once=1),
        'jieyin':dict(min_cards=2,max_cards=2,equipment=0,min_targets=1,max_targets=1,target='wounded_male_other',once=1),
        'qingnang':dict(min_cards=1,max_cards=1,equipment=0,min_targets=1,max_targets=1,target='wounded',once=1),
        'lijian':dict(min_cards=1,max_cards=1,equipment=1,min_targets=2,max_targets=2,target='male_other',once=1),
        'tuxi':dict(min_cards=0,max_cards=0,equipment=0,min_targets=1,max_targets=2,target='other_hand',once=0),
        'ganglie_cost':dict(min_cards=2,max_cards=2,equipment=0,min_targets=0,max_targets=0,target='none',once=0),
        'yiji':dict(min_cards=1,max_cards=2,equipment=0,min_targets=1,max_targets=1,target='any',once=0),
        'axe_cost':dict(min_cards=2,max_cards=2,equipment=1,min_targets=0,max_targets=0,target='none',once=0),
        'spear':dict(min_cards=2,max_cards=2,equipment=0,min_targets=1,max_targets=1,target='attack',once=0),
        'liuli':dict(min_cards=1,max_cards=1,equipment=1,min_targets=1,max_targets=1,target='liuli',once=0),
        'jijiang_target':dict(min_cards=0,max_cards=0,equipment=0,min_targets=1,max_targets=1,target='attack',once=0),
        'halberd':dict(min_cards=0,max_cards=0,equipment=0,min_targets=1,max_targets=3,target='attack',once=0),
        'spear_response':dict(min_cards=2,max_cards=2,equipment=0,min_targets=0,max_targets=0,target='none',once=0),
        'iron_chain':dict(min_cards=0,max_cards=0,equipment=0,min_targets=0,max_targets=2,target='any',once=0),
    }
    put('skill/specifications','data modify storage sanguosha:catalog skill_specs set value '+js(specifications))
    put('skill/select',[
        'data modify storage sanguosha:runtime prompt set from storage sanguosha:runtime frame',
        '$data modify storage sanguosha:runtime prompt.spec set from storage sanguosha:catalog skill_specs.$(skill)',
        'data modify storage sanguosha:runtime prompt.prompt_kind set value "skill_select"',
        'data modify storage sanguosha:runtime prompt.selected set value []',
        'data modify storage sanguosha:runtime prompt.targets set value []',
        'data modify storage sanguosha:runtime prompt.target_objects set value []',
        'data modify storage sanguosha:runtime prompt.accept set value "sanguosha:skill/submit"',
        'data modify storage sanguosha:runtime prompt.reject set value "sanguosha:skill/cancel"',
        'data modify storage sanguosha:runtime prompt.prompt_text set value {text:"选择技能需要的牌和目标后确认。",color:"light_purple"}',
        *[f'execute if data storage sanguosha:runtime frame{{skill:"{key}"}} run data modify storage sanguosha:runtime prompt.prompt_text set value '+js({'text':text,'color':'aqua'}) for key,text in SELECTION_TEXT.items()],
        'function sanguosha:prompt/open',
    ])
    put('skill/cancel',[
        'execute if data storage sanguosha:runtime frame{skill:"tuxi"} run function sanguosha:turn/draw_normal',
        'execute if data storage sanguosha:runtime frame{skill:"ganglie_cost"} run function sanguosha:skill/ganglie_damage',
    ])
    put('skill/ganglie_damage',[
        'data modify storage sanguosha:runtime frame.fn set value "sanguosha:damage/start"',
        'function sanguosha:queue/copy',
    ])
    put('skill/submit',[
        '$function sanguosha:skill/apply_$(skill) with storage sanguosha:runtime frame',
    ])


if __name__=='__main__':build()
