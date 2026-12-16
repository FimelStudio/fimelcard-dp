"""主动武将技能、材料牌区移动与选择提交；扣牌前统一复验。"""
from sanguosha_codegen import *
from sanguosha_catalog import SKILLS
from build_sanguosha_cards import prompt


def build():
    put('card/commit_from',[
        f'$execute if data storage sanguosha:runtime cost{{zone:"hand"}} as {A} run return run function sanguosha:card/commit {{id:$(id)}}',
        f'$execute unless data entity {A} data.sgs.equipment.$(zone){{id:$(id)}} run return 0',
        f'$data modify entity {C} data.sgs.processing append from entity {A} data.sgs.equipment.$(zone)',
        f'$execute as {A} run function sanguosha:equipment/remove {{slot:"$(zone)",to:1}}',
        'function sanguosha:system/bump',
    ])
    put('skill/activate',[
        f'execute unless score {C} sgs_state matches 2 run return 0',
        f'execute unless score {A} sgs_alive matches 1 run return 0',
        f'execute if data storage sanguosha:runtime frame{{skill:"spear"}} unless data entity {A} data.sgs.equipment.weapon{{key:"spear"}} run return 0',
        f'$execute unless data entity {A} data.sgs.hero.skills[{{key:"$(skill)"}}] unless data storage sanguosha:runtime frame{{skill:"spear"}} unless data storage sanguosha:runtime frame{{skill:"halberd"}} as {O} run return run function sanguosha:feedback/notice '+js({'text':{'text':'你的武将没有这个技能。','color':'red'}}),
        f'execute unless score {A} sgs_seat = {C} sgs_turn as {O} run return run function sanguosha:feedback/notice '+js({'text':{'text':'主动技能只能在自己的出牌阶段使用。','color':'red'}}),
        f'execute unless score {C} sgs_phase matches 4 as {O} run return run function sanguosha:feedback/notice '+js({'text':{'text':'主动技能只能在自己的出牌阶段使用。','color':'red'}}),
        f'execute if score {C} sgs_wait matches 1 run return 0',f'execute if data entity {C} data.sgs.queue[0] run return 0',
        'execute if data storage sanguosha:runtime frame{skill:"halberd"} run return run function sanguosha:skill/halberd_start',
        f'$execute if data entity {A} data.sgs.used[{{key:"$(skill)"}}] as {O} run return run function sanguosha:feedback/notice '+js({'text':{'text':'这个技能本出牌阶段已经使用过。','color':'red'}}),
        'execute if data storage sanguosha:runtime frame{skill:"kurou"} run return run function sanguosha:skill/apply_kurou with storage sanguosha:runtime frame',
        *[f'execute if data storage sanguosha:runtime frame{{skill:"{key}"}} run return run function sanguosha:skill/cast_mode {{kind:{kind}}}' for key,kind in (('wusheng',1),('longdan',1),('qixi',8),('guose',19))],
        'execute if data storage sanguosha:runtime frame{skill:"jijiang"} run return run function sanguosha:lord/jijiang_active with storage sanguosha:runtime frame',
        '$execute unless data storage sanguosha:catalog skill_specs.$(skill) run return 0',
        'function sanguosha:skill/select with storage sanguosha:runtime frame',
    ])
    put('skill/cast_mode',[
        f'scoreboard players operation #caster_seat sgs_ctx = {A} sgs_seat',
        f'$execute as {U} if score @s sgs_seat = #caster_seat sgs_ctx run scoreboard players set @s sgs_cast $(kind)',
        f'execute as {O} run function sanguosha:feedback/notice '+js({'text':{'text':'已启用本次技能转换；选择符合条件的牌并指定目标后出牌。成功使用一次后自动取消，下次转换需重新点击技能，也可在手牌窗口取消。','color':'light_purple'}}),
        'function sanguosha:system/dirty',
    ])
    put('skill/validate',[
        'scoreboard players set #selection_ok sgs_ctx 1',
        'execute store result score #cost_count sgs_ctx run data get storage sanguosha:runtime frame.selected',
        'execute store result score #target_count sgs_ctx run data get storage sanguosha:runtime frame.targets',
        'function sanguosha:skill/check_counts with storage sanguosha:runtime frame.spec',
        'data modify storage sanguosha:runtime check_cards set from storage sanguosha:runtime frame.selected',
        'data modify storage sanguosha:runtime seen_cards set value []',
        'function sanguosha:skill/check_card_loop',
        'data modify storage sanguosha:runtime check_targets set from storage sanguosha:runtime frame.targets',
        'data modify storage sanguosha:runtime seen_targets set value []',
        'function sanguosha:skill/check_target_loop',
        f'execute unless score #selection_ok sgs_ctx matches 1 as {O} run function sanguosha:feedback/notice '+js({'text':{'text':'所选牌数、牌区或目标不符合技能要求；没有扣牌。请核对说明后重新选择。','color':'red'}}),
    ])
    put('skill/check_counts',[
        '$execute unless score #cost_count sgs_ctx matches $(min_cards)..$(max_cards) run scoreboard players set #selection_ok sgs_ctx 0',
        '$execute unless score #target_count sgs_ctx matches $(min_targets)..$(max_targets) run scoreboard players set #selection_ok sgs_ctx 0',
    ])
    put('skill/check_card_loop',[
        'execute unless data storage sanguosha:runtime check_cards[0] run return 0',
        'data modify storage sanguosha:runtime cost set from storage sanguosha:runtime check_cards[0]',
        'data remove storage sanguosha:runtime check_cards[0]',
        'function sanguosha:skill/check_card with storage sanguosha:runtime cost',
        'function sanguosha:skill/check_card_loop',
    ])
    put('skill/check_card',[
        '$execute if data storage sanguosha:runtime seen_cards[{id:$(id)}] run scoreboard players set #selection_ok sgs_ctx 0',
        '$data modify storage sanguosha:runtime seen_cards append value {id:$(id)}',
        f'$execute if data storage sanguosha:runtime cost{{zone:"hand"}} unless data entity {A} data.sgs.hand[{{id:$(id)}}] run scoreboard players set #selection_ok sgs_ctx 0',
        f'$execute unless data storage sanguosha:runtime cost{{zone:"hand"}} unless data entity {A} data.sgs.equipment.$(zone){{id:$(id)}} run scoreboard players set #selection_ok sgs_ctx 0',
        'execute unless data storage sanguosha:runtime cost{zone:"hand"} if data storage sanguosha:runtime frame.spec{equipment:0} run scoreboard players set #selection_ok sgs_ctx 0',
        'execute if data storage sanguosha:runtime frame{skill:"axe_cost"} if data storage sanguosha:runtime cost{zone:"weapon"} run scoreboard players set #selection_ok sgs_ctx 0',
        f'$execute if data storage sanguosha:runtime frame{{skill:"yiji"}} unless data entity {A} data.sgs.yiji[{{id:$(id)}}] run scoreboard players set #selection_ok sgs_ctx 0',
    ])
    put('skill/check_target_loop',[
        'execute unless data storage sanguosha:runtime check_targets[0] run return 0',
        'data modify storage sanguosha:runtime target_check set value {seat:0}',
        'data modify storage sanguosha:runtime target_check.seat set from storage sanguosha:runtime check_targets[0]',
        'data remove storage sanguosha:runtime check_targets[0]',
        'function sanguosha:skill/check_target with storage sanguosha:runtime target_check',
        'function sanguosha:skill/check_target_loop',
    ])
    put('skill/check_target',[
        f'tag @e[tag=sgs.check_target] remove sgs.check_target',
        f'$execute as {B} if score @s sgs_alive matches 1 if score @s sgs_seat matches $(seat) run tag @s add sgs.check_target',
        'execute unless entity @e[tag=sgs.check_target,limit=1] run scoreboard players set #selection_ok sgs_ctx 0',
        '$execute if data storage sanguosha:runtime seen_targets[{seat:$(seat)}] run scoreboard players set #selection_ok sgs_ctx 0',
        '$data modify storage sanguosha:runtime seen_targets append value {seat:$(seat)}',
        'function sanguosha:skill/target_predicate with storage sanguosha:runtime frame.spec',
    ])
    V='@e[type=minecraft:marker,tag=sgs.check_target,limit=1]'
    put('skill/target_predicate',[
        f'$execute if data storage sanguosha:runtime frame.spec{{target:"other"}} if score {V} sgs_seat = {A} sgs_seat run scoreboard players set #selection_ok sgs_ctx 0',
        f'execute if data storage sanguosha:runtime frame.spec{{target:"wounded"}} if score {V} sgs_hp >= {V} sgs_maxhp run scoreboard players set #selection_ok sgs_ctx 0',
        *[f'execute if data storage sanguosha:runtime frame.spec{{target:"{key}"}} if score {V} sgs_seat = {A} sgs_seat run scoreboard players set #selection_ok sgs_ctx 0' for key in ('wounded_male_other','male_other','other_hand','attack','liuli')],
        *[f'execute if data storage sanguosha:runtime frame.spec{{target:"{key}"}} unless data entity {V} data.sgs.hero{{gender:"male"}} run scoreboard players set #selection_ok sgs_ctx 0' for key in ('wounded_male_other','male_other')],
        f'execute if data storage sanguosha:runtime frame.spec{{target:"wounded_male_other"}} if score {V} sgs_hp >= {V} sgs_maxhp run scoreboard players set #selection_ok sgs_ctx 0',
        f'execute if data storage sanguosha:runtime frame.spec{{target:"other_hand"}} unless data entity {V} data.sgs.hand[0] run scoreboard players set #selection_ok sgs_ctx 0',
        'execute if data storage sanguosha:runtime frame.spec{target:"attack"} run function sanguosha:skill/check_attack_target',
        'execute if data storage sanguosha:runtime frame.spec{target:"liuli"} run function sanguosha:skill/check_liuli_target',
    ])
    put('skill/check_attack_target',[
        f'tag {T} remove sgs.target',f'tag {V} add sgs.target',
        'scoreboard players set #legal sgs_ctx 1','function sanguosha:rules/attack',
        'execute if score #legal sgs_ctx matches 0 run scoreboard players set #selection_ok sgs_ctx 0',
        'function sanguosha:queue/context with storage sanguosha:runtime frame',
    ])
    put('skill/check_liuli_target',[
        f'execute if score {V} sgs_seat = {S} sgs_seat run scoreboard players set #selection_ok sgs_ctx 0',
        f'tag {T} remove sgs.target',f'tag {V} add sgs.target',
        'data modify storage sanguosha:runtime liuli_previous_zone set from storage sanguosha:runtime frame.zone',
        'data modify storage sanguosha:runtime frame.zone set from storage sanguosha:runtime frame.selected[0].zone',
        'function sanguosha:rules/distance','function sanguosha:rules/range',
        'execute if score #distance sgs_ctx > #range sgs_ctx run scoreboard players set #selection_ok sgs_ctx 0',
        'data modify storage sanguosha:runtime frame.zone set from storage sanguosha:runtime liuli_previous_zone',
        f'execute if score {V} sgs_hero matches 11 unless data entity {V} data.sgs.hand[0] run scoreboard players set #selection_ok sgs_ctx 0',
        'function sanguosha:queue/context with storage sanguosha:runtime frame',
    ])
    put('skill/discard_selected',[
        'data modify storage sanguosha:runtime costs set from storage sanguosha:runtime frame.selected',
        'function sanguosha:skill/discard_loop',
    ])
    put('skill/discard_loop',[
        'execute unless data storage sanguosha:runtime costs[0] run return 0',
        'data modify storage sanguosha:runtime cost set from storage sanguosha:runtime costs[0]',
        'data remove storage sanguosha:runtime costs[0]',
        'function sanguosha:skill/discard_one with storage sanguosha:runtime cost',
        'function sanguosha:skill/discard_loop',
    ])
    put('skill/discard_one',[
        f'$execute if data storage sanguosha:runtime cost{{zone:"hand"}} as {A} run function sanguosha:card/discard {{id:$(id)}}',
        f'$execute unless data storage sanguosha:runtime cost{{zone:"hand"}} as {A} run function sanguosha:equipment/remove {{slot:"$(zone)",to:0}}',
    ])
    put('skill/give_selected',[
        'data modify storage sanguosha:runtime costs set from storage sanguosha:runtime frame.selected',
        'data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.targets[0]',
        'function sanguosha:queue/context with storage sanguosha:runtime frame',
        'function sanguosha:skill/give_loop',
    ])
    put('skill/give_loop',[
        'execute unless data storage sanguosha:runtime costs[0] run return 0',
        'data modify storage sanguosha:runtime cost set from storage sanguosha:runtime costs[0]',
        'data remove storage sanguosha:runtime costs[0]',
        f'execute as {A} run function sanguosha:card/give with storage sanguosha:runtime cost',
        'function sanguosha:skill/give_loop',
    ])
    put('skill/mark_used',[
        f'$data modify entity {A} data.sgs.used append value {{key:"$(skill)"}}',
    ])
    put('skill/apply_rende',[
        'execute store result score #give_count sgs_ctx run data get storage sanguosha:runtime frame.selected',
        f'scoreboard players operation {A} sgs_rende += #give_count sgs_ctx',
        'function sanguosha:skill/give_selected',
        f'execute if score {A} sgs_rende matches 2.. if score {A} sgs_rendeheal matches 0 as {A} run function sanguosha:health/heal {{n:1}}',
        f'execute if score {A} sgs_rende matches 2.. run scoreboard players set {A} sgs_rendeheal 1',
        'function sanguosha:feedback/skill {key:"rende"}',
    ])
    put('skill/apply_zhiheng',[
        'execute store result storage sanguosha:runtime frame.amount int 1 run data get storage sanguosha:runtime frame.selected',
        'function sanguosha:skill/mark_used {skill:"zhiheng"}',
        'data modify storage sanguosha:runtime frame.fn set value "sanguosha:skill/draw_amount"',
        'function sanguosha:queue/copy','function sanguosha:skill/discard_selected',
        'function sanguosha:feedback/skill {key:"zhiheng"}',
    ])
    put('skill/draw_amount',[f'$execute as {A} run function sanguosha:deck/draw {{n:$(amount)}}'])
    put('skill/apply_kurou',[
        push('skill/draw_amount',actor='$(actor)',amount=2),
        push('health/lose',actor='$(actor)',target='$(actor)',amount=1),
        'function sanguosha:feedback/skill {key:"kurou"}',
    ])
    put('skill/apply_fanjian',[
        f'execute unless data entity {A} data.sgs.hand[0] run return 0',
        'function sanguosha:skill/mark_used {skill:"fanjian"}',
        'data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.targets[0]',
        'function sanguosha:queue/context with storage sanguosha:runtime frame',
        *prompt('fanjian','反间：请先猜一种花色，再获得周瑜的一张随机手牌。','skill/fanjian_result','skill/fanjian_result'),
        'function sanguosha:feedback/skill {key:"fanjian"}',
    ])
    put('skill/fanjian_result',[
        f'execute unless data entity {S} data.sgs.hand[0] run return 0',
        f'execute store result score #random_count sgs_ctx run data get entity {S} data.sgs.hand',
        'scoreboard players remove #random_count sgs_ctx 1',
        'execute store result storage sanguosha:shuffle last int 1 run scoreboard players get #random_count sgs_ctx',
        'function sanguosha:deck/random_index with storage sanguosha:shuffle',
        'function sanguosha:skill/fanjian_take with storage sanguosha:shuffle',
    ])
    put('skill/fanjian_take',[
        f'$data modify storage sanguosha:runtime gift set from entity {S} data.sgs.hand[$(index)]',
        f'data modify entity {T} data.sgs.hand append from storage sanguosha:runtime gift',
        f'$data remove entity {S} data.sgs.hand[$(index)]',
        f'execute as {S} run function sanguosha:hooks/hand_changed',
        'function sanguosha:skill/fanjian_damage with storage sanguosha:runtime gift',
        'function sanguosha:system/bump',
    ])
    put('skill/fanjian_damage',[
        '$scoreboard players set #actual_suit sgs_ctx $(suit)',
        'execute store result score #guessed_suit sgs_ctx run data get storage sanguosha:runtime frame.offered_card',
        'execute if score #actual_suit sgs_ctx = #guessed_suit sgs_ctx run return 0',
        'data modify storage sanguosha:runtime frame.amount set value 1',
        'data modify storage sanguosha:runtime frame.card set value 0',
        'data modify storage sanguosha:runtime frame.element set value "normal"',
        'data modify storage sanguosha:runtime frame.fn set value "sanguosha:damage/start"','function sanguosha:queue/copy',
    ])
    for skill,n in [('jieyin',2),('qingnang',1)]:
        put('skill/apply_'+skill,[
            f'function sanguosha:skill/mark_used {{skill:"{skill}"}}',
            'data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.targets[0]',
            'function sanguosha:queue/context with storage sanguosha:runtime frame',
            'function sanguosha:skill/schedule_heal_target with storage sanguosha:runtime frame',
            *([push('health/heal_target',actor='$(actor)',target='$(actor)',amount=1)] if skill=='jieyin' else []),
            'function sanguosha:skill/discard_selected',f'function sanguosha:feedback/skill {{key:"{skill}"}}',
        ])
    put('skill/schedule_heal_target',push('health/heal_target',actor='$(actor)',target='$(target)',amount=1))
    put('health/heal_target',[f'$execute as {T} run function sanguosha:health/heal {{n:$(amount)}}'])
    put('skill/apply_lijian',[
        'function sanguosha:skill/mark_used {skill:"lijian"}',
        'data modify storage sanguosha:runtime duel set value '+js(FRAME),
        'data modify storage sanguosha:runtime duel.actor set from storage sanguosha:runtime frame.targets[0]',
        'data modify storage sanguosha:runtime duel.source set from storage sanguosha:runtime frame.targets[0]',
        'data modify storage sanguosha:runtime duel.target set from storage sanguosha:runtime frame.targets[1]',
        'data modify storage sanguosha:runtime duel.kind set value 7',
        'data modify storage sanguosha:runtime duel.amount set value 1',
        'data modify storage sanguosha:runtime duel.fn set value "sanguosha:trick/duel"',
        f'data modify entity {C} data.sgs.queue prepend from storage sanguosha:runtime duel',
        'function sanguosha:skill/discard_selected','function sanguosha:feedback/skill {key:"lijian"}',
    ])
    put('skill/apply_ganglie_cost',['function sanguosha:skill/discard_selected'])
    put('skill/apply_tuxi',[
        'data modify storage sanguosha:runtime tuxi_targets set from storage sanguosha:runtime frame.targets',
        'function sanguosha:skill/tuxi_loop','function sanguosha:feedback/skill {key:"tuxi"}',
    ])
    put('skill/tuxi_loop',[
        'execute unless data storage sanguosha:runtime tuxi_targets[0] run return 0',
        'data modify storage sanguosha:runtime destination set value {seat:0}',
        'data modify storage sanguosha:runtime destination.seat set from storage sanguosha:runtime tuxi_targets[0]',
        'data remove storage sanguosha:runtime tuxi_targets[0]',
        'function sanguosha:skill/tuxi_one with storage sanguosha:runtime destination','function sanguosha:skill/tuxi_loop',
    ])
    put('skill/tuxi_one',[
        f'tag {T} remove sgs.target',f'$execute as {B} if score @s sgs_seat matches $(seat) run tag @s add sgs.target',
        f'execute unless data entity {T} data.sgs.hand[0] run return 0',
        f'execute store result score #random_count sgs_ctx run data get entity {T} data.sgs.hand',
        'scoreboard players remove #random_count sgs_ctx 1','execute store result storage sanguosha:shuffle last int 1 run scoreboard players get #random_count sgs_ctx',
        'function sanguosha:deck/random_index with storage sanguosha:shuffle','function sanguosha:skill/steal_hand with storage sanguosha:shuffle',
    ])
    put('skill/steal_hand',[
        f'$data modify entity {A} data.sgs.hand append from entity {T} data.sgs.hand[$(index)]',
        f'$data remove entity {T} data.sgs.hand[$(index)]',f'execute as {T} run function sanguosha:hooks/hand_changed',
        'function sanguosha:system/bump',
    ])


if __name__=='__main__':build()
