"""Three-player Sanguosha: private candidates, bidding, Feiyang/Bahu and Gongku.

Mode 2 uses existing teams 1/2 and dedicated landlord/farmer role art.
All setup and nested choices live on the table's persistent event state.
"""
from sanguosha_codegen import *
from build_sanguosha_experience import edit,append
from build_sanguosha_cards import prompt
from build_sanguosha_ui import button

I='@e[type=minecraft:marker,tag=sgs.inspect_target,limit=1]'


def prepend(name,lines):
    path=ROOT/'function'/(name+'.mcfunction')
    put(name,lines+path.read_text(encoding='utf8').splitlines())


def setup():
    edit('settings/defaults','sgs_mode matches 0..1','sgs_mode matches 0..2')
    edit('game/start','scoreboard players set #start_ok sgs_ctx 1',
         'scoreboard players set #start_ok sgs_ctx 1\nexecute if score @s sgs_mode matches 2 unless score @s ct_joined matches 3 run scoreboard players set #start_ok sgs_ctx 0')
    edit('game/start','身份局需要5～8人；团战需要2、4、6或8人。','身份局需要5～8人；团战需要2、4、6或8人；斗地主需要3人。')
    edit('game/start','execute unless score @s sgs_mode matches 1 run function sanguosha:setup/hero_next',
         'execute if score @s sgs_mode matches 2 run function sanguosha:ddz/setup\nexecute unless score @s sgs_mode matches 1 unless score @s sgs_mode matches 2 run function sanguosha:setup/hero_next')
    put('ddz/setup',[
        f'data modify entity {C} data.sgs.ddz set value {{start:0,step:0,bid:0,landlord:0}}',
        f'execute store result entity {C} data.sgs.ddz.start int 1 run random value 0..2',
        f'data modify storage sanguosha:shuffle pool set from entity {C} data.sgs.hero_pool',
        'function sanguosha:deck/shuffle',
        f'execute as {B} run function sanguosha:ddz/candidates',
        tell('斗地主：每人先查看3名备选武将，依次叫1／2／3分或不叫；最高叫分者为地主。叫3分立即确定，全部不叫则首位叫分者为地主。'),
        'function sanguosha:ddz/bid_next',
    ])
    put('ddz/candidates',[
        'data modify entity @s data.sgs.ddz set value {candidates:[]}',
        *['data modify entity @s data.sgs.ddz.candidates append from storage sanguosha:shuffle output[0]',
          'data remove storage sanguosha:shuffle output[0]']*3,
    ])
    put('ddz/bid_next',[
        f'execute if data entity {C} data.sgs.ddz{{step:3}} run return run function sanguosha:ddz/assign',
        f'execute store result score #bid_order sgs_ctx run data get entity {C} data.sgs.ddz.start',
        f'execute store result score #bid_step sgs_ctx run data get entity {C} data.sgs.ddz.step',
        'scoreboard players operation #bid_order sgs_ctx += #bid_step sgs_ctx',
        'scoreboard players set #bid_three sgs_ctx 3','scoreboard players operation #bid_order sgs_ctx %= #bid_three sgs_ctx',
        'data modify storage sanguosha:runtime frame set value '+js(FRAME),
        f'execute as {B} if score @s sgs_order = #bid_order sgs_ctx store result storage sanguosha:runtime frame.actor int 1 run scoreboard players get @s sgs_seat',
        'function sanguosha:queue/context with storage sanguosha:runtime frame',
        *prompt('ddz_bid','斗地主叫分：查看自己的备选武将后选择；只能叫比当前最高分更高的分数。最高3分。','ddz/bid_accept','ddz/bid_pass',actor='$(actor)'),
    ])
    put('ddz/bid_pass',[
        'data modify storage sanguosha:runtime frame.offered_card set value 0',
        'function sanguosha:ddz/bid_accept with storage sanguosha:runtime frame',
    ])
    put('ddz/bid_accept',[
        '$scoreboard players set #bid_new sgs_ctx $(offered_card)',
        f'execute store result score #bid_high sgs_ctx run data get entity {C} data.sgs.ddz.bid',
        'execute unless score #bid_new sgs_ctx matches 0..3 run return 0',
        'execute if score #bid_new sgs_ctx matches 1.. if score #bid_new sgs_ctx <= #bid_high sgs_ctx run return run function sanguosha:ddz/bid_next',
        f'$execute if score #bid_new sgs_ctx matches 1.. run data modify entity {C} data.sgs.ddz merge value {{bid:$(offered_card),landlord:$(actor)}}',
        f'$tellraw {U} [{{text:"[斗地主] ",color:"gold"}},{{nbt:"data.sgs.name",entity:"{A}",interpret:true}},{{text:" 叫分：$(offered_card)（0为不叫）",color:"yellow"}}]',
        'execute if score #bid_new sgs_ctx matches 3 run return run function sanguosha:ddz/assign',
        f'execute store result score #bid_step sgs_ctx run data get entity {C} data.sgs.ddz.step',
        'scoreboard players add #bid_step sgs_ctx 1',
        f'execute store result entity {C} data.sgs.ddz.step int 1 run scoreboard players get #bid_step sgs_ctx',
        'function sanguosha:ddz/bid_next',
    ])
    put('ddz/assign',[
        f'execute store result score #bid_landlord sgs_ctx run data get entity {C} data.sgs.ddz.landlord',
        f'execute store result score #bid_order sgs_ctx run data get entity {C} data.sgs.ddz.start',
        f'execute if score #bid_landlord sgs_ctx matches 0 as {B} if score @s sgs_order = #bid_order sgs_ctx run scoreboard players operation #bid_landlord sgs_ctx = @s sgs_seat',
        f'execute store result entity {C} data.sgs.ddz.landlord int 1 run scoreboard players get #bid_landlord sgs_ctx',
        f'scoreboard players operation {C} sgs_turn = #bid_landlord sgs_ctx',
        f'execute as {B} run scoreboard players set @s sgs_role 3',
        f'execute as {B} run scoreboard players set @s sgs_team 2',
        f'execute as {B} if score @s sgs_seat = #bid_landlord sgs_ctx run scoreboard players set @s sgs_role 1',
        f'execute as {B} if score @s sgs_seat = #bid_landlord sgs_ctx run scoreboard players set @s sgs_team 1',
        # Nine initial candidates are disjoint; draw the landlord's two extra
        # candidates from the remaining generals without changing the main pool.
        f'data modify storage sanguosha:shuffle pool set from entity {C} data.sgs.hero_pool',
        f'execute as {B} run function sanguosha:ddz/remove_candidates',
        'function sanguosha:deck/shuffle',
        f'execute as {B} if score @s sgs_team matches 1 run function sanguosha:ddz/extra_candidates',
        f'execute as {B} run function sanguosha:ddz/announce_role',
        'function sanguosha:setup/hero_next',
    ])
    put('ddz/remove_candidates',[
        'data modify storage sanguosha:ui candidate_scan set from entity @s data.sgs.ddz.candidates',
        'function sanguosha:ddz/remove_candidate_loop',
    ])
    put('ddz/remove_candidate_loop',[
        'execute unless data storage sanguosha:ui candidate_scan[0] run return 0',
        'data modify storage sanguosha:ui candidate set from storage sanguosha:ui candidate_scan[0]',
        'data remove storage sanguosha:ui candidate_scan[0]',
        'function sanguosha:ddz/remove_candidate with storage sanguosha:ui candidate',
        'function sanguosha:ddz/remove_candidate_loop',
    ])
    put('ddz/remove_candidate','$data remove storage sanguosha:shuffle pool[{id:$(id)}]')
    put('ddz/extra_candidates',[
        *['data modify entity @s data.sgs.ddz.candidates append from storage sanguosha:shuffle output[0]',
          'data remove storage sanguosha:shuffle output[0]']*2,
    ])
    put('ddz/announce_role',[
        'data modify storage sanguosha:runtime ddz_role set value {text:"农民",color:"green"}',
        'execute if score @s sgs_team matches 1 run data modify storage sanguosha:runtime ddz_role set value {text:"地主",color:"red"}',
        f'tellraw {U} [{{text:"[斗地主] ",color:"gold"}},{{nbt:"data.sgs.name",entity:"@s",interpret:true}},{{text:" → ",color:"white"}},{{nbt:"ddz_role",storage:"sanguosha:runtime",interpret:true}}]',
    ])
    prepend('setup/hero_offer',[f'execute if score {C} sgs_mode matches 2 run return run function sanguosha:ddz/hero_offer with storage sanguosha:runtime frame'])
    put('ddz/hero_offer',[
        f'data modify storage sanguosha:runtime frame.choices set from entity {A} data.sgs.ddz.candidates',
        f'execute if score {C} sgs_heromode matches 1 run data modify storage sanguosha:runtime frame.choices set from entity {C} data.sgs.hero_pool',
        *prompt('hero','斗地主选将：地主先选；地主经典随机五选一，农民三选一。地主体力与上限＋1，身份公开，不启用主公技。','setup/hero_chosen','setup/hero_first',actor='$(actor)'),
    ])
    append('setup/apply_hero',[
        f'execute if score {C} sgs_mode matches 2 if score {A} sgs_team matches 1 run scoreboard players add {A} sgs_maxhp 1',
        f'execute if score {C} sgs_mode matches 2 run scoreboard players operation {A} sgs_hp = {A} sgs_maxhp',
    ])
    prepend('ui/hero_identity',[f'execute if score {C} sgs_mode matches 2 run return run function sanguosha:ddz/hero_identity'])
    put('ddz/hero_identity',[
        f'execute if score {A} sgs_team matches 1 run function sanguosha:ui/text '+js({'text':{'text':'你是地主：独自对抗两名农民，体力与上限＋1，拥有飞扬、跋扈。','color':'red'}}),
        f'execute if score {A} sgs_team matches 2 run function sanguosha:ui/text '+js({'text':{'text':'你是农民：与另一名农民合作击败地主；队友阵亡可回复1点体力或摸两张牌。','color':'green'}}),
    ])
    put('ui/prompt_ddz_bid',[
        f'data modify storage sanguosha:ui heroes set from entity {A} data.sgs.ddz.candidates',
        'function sanguosha:ui/sort_heroes','data modify storage sanguosha:ui grid set value {text:"",extra:[]}',
        'scoreboard players set #hero_grid_row sgs_ctx 0','function sanguosha:ui/hero_grid_rows',
        'data remove storage sanguosha:ui grid.extra[].click_event',
        'data remove storage sanguosha:ui grid.extra[].hover_event.value.extra[-1]',
        f'data modify entity {A} data.sgs.allowed set value []',
        'data modify storage sanguosha:ui dialog.body append value {type:"minecraft:plain_message",width:470,contents:{text:""}}',
        'data modify storage sanguosha:ui dialog.body[-1].contents set from storage sanguosha:ui grid',
        f'execute store result score #bid_high sgs_ctx run data get entity {C} data.sgs.ddz.bid',
        *[f'execute if score #bid_high sgs_ctx matches ..{n-1} run '+button(f'叫{n}分',800+n) for n in (1,2,3)],
        button('不叫',800,'white'),
        f'execute if score {C} sgs_heromode matches 1 run function sanguosha:ui/text '+js({'text':{'text':'当前为自选：叫分后可从全部未选武将中选择，上方仅为参考备选。','color':'white'}}),
    ])


def skills():
    # Preparation draw is independent of the draw phase and its replacement.
    prepend('hooks/prepare',[f'$execute if score {C} sgs_mode matches 2 if score {A} sgs_team matches 1 run '+push('ddz/bahu',actor='$(actor)').lstrip('$')])
    put('ddz/bahu',[
        f'execute as {A} run function sanguosha:deck/draw {{n:1}}',
        tell('地主发动【跋扈】：准备阶段摸1张牌，本回合出牌阶段可额外使用1张杀。'),
    ])
    # Use a single authoritative limit, including Tianyi's additional Slash.
    path=ROOT/'function/rules/attack.mcfunction'
    lines=path.read_text(encoding='utf8').splitlines()
    lines=[line for line in lines if 'sgs_slash matches ' not in line]
    start=[
        'execute if data entity '+A+' data.sgs.ext{tianyi:-1b} run return run function sanguosha:rules/fail '+js({'text':{'text':'天义拼点未赢，本回合不能使用杀。','color':'red'}}),
        'scoreboard players set #slash_limit sgs_ctx 1',
        f'execute if score {C} sgs_mode matches 2 if score {A} sgs_team matches 1 run scoreboard players add #slash_limit sgs_ctx 1',
        f'execute if data entity {A} data.sgs.ext{{tianyi:1b}} run scoreboard players add #slash_limit sgs_ctx 1',
        f'execute if score {A} sgs_slash >= #slash_limit sgs_ctx unless score {A} sgs_hero matches 10 unless data entity {A} data.sgs.equipment.weapon{{key:"crossbow"}} run return run function sanguosha:rules/fail '+js({'text':{'text':'本出牌阶段使用杀的次数已达上限。','color':'red'}}),
        f'execute if score {A} sgs_slash >= #slash_limit sgs_ctx unless score {A} sgs_hero matches 10 if data storage sanguosha:runtime frame{{zone:"weapon"}} run return run function sanguosha:rules/fail '+js({'text':{'text':'将诸葛连弩转化为杀后，该武器不再提供额外出杀次数。','color':'red'}}),
    ]
    put('rules/attack',start+lines)
    append('turn/after_prepare',[
        f'$execute if score {C} sgs_mode matches 2 if score {A} sgs_team matches 1 unless data entity {A} data.sgs.ext{{skip_judge:1b}} run '+push('ddz/feiyang_offer',actor='$(actor)').lstrip('$'),
    ])
    put('ddz/feiyang_offer',[
        f'execute unless score {A} sgs_alive matches 1 run return 0',
        f'execute unless data entity {A} data.sgs.judges[0] run return 0',
        f'execute unless data entity {A} data.sgs.hand[1] run return 0',
        *prompt('ddz_feiyang_offer','地主判定阶段：可发动飞扬，弃置两张手牌并弃置自己判定区的一张牌。','ddz/feiyang_choose','engine/noop',actor='$(actor)'),
    ])
    put('ddz/feiyang_choose',prompt('ddz_feiyang_judge','飞扬：先点击要弃置的判定牌，再选择两张手牌作为费用。确认前不扣牌。','ddz/feiyang_cost','engine/noop',actor='$(actor)')+[f'execute as {O} run function sanguosha:ui/open'])
    put('ui/prompt_ddz_feiyang_judge',[
        'scoreboard players set #option sgs_ctx 0','data modify storage sanguosha:ui zone_name set value "judge"',
        f'data modify storage sanguosha:ui zone_cards set from entity {A} data.sgs.judges',
        'function sanguosha:ui/zone_row {name:"你的判定区"}',button('放弃飞扬',13,'white'),
    ])
    put('ddz/feiyang_cost',[
        f'data modify storage sanguosha:runtime frame.ddz_judge set from entity {C} data.sgs.chosen_option.id',
        'data modify storage sanguosha:runtime frame merge value {skill:"ddz_feiyang",selected:[],targets:[],target_objects:[],spec:{min_cards:2,max_cards:2,equipment:0,min_targets:0,max_targets:0,target:"other"}}',
        *prompt('skill_select','飞扬：选择两张手牌弃置，并移除刚才选择的一张判定牌；取消不扣牌。','skill/apply_ddz_feiyang','engine/noop',actor='$(actor)'),
        f'execute as {O} run function sanguosha:ui/open',
    ])
    put('skill/apply_ddz_feiyang',[
        f'execute unless score {C} sgs_mode matches 2 run return 0',
        f'execute unless score {A} sgs_team matches 1 run return 0',
        f'execute unless score {C} sgs_phase matches 2 run return 0',
        f'$execute unless data entity {A} data.sgs.judges[{{id:$(ddz_judge)}}] run return 0',
        'function sanguosha:skill/validate','execute unless score #selection_ok sgs_ctx matches 1 run return 0',
        'function sanguosha:skill/discard_selected',
        f'$data modify entity {C} data.sgs.discard append from entity {A} data.sgs.judges[{{id:$(ddz_judge)}}]',
        f'$data remove entity {A} data.sgs.judges[{{id:$(ddz_judge)}}]',
        tell('地主发动【飞扬】，弃置两张手牌并移除自己判定区的一张牌。'),
        'function sanguosha:system/bump',
    ])
    # Independent of the damage source, including self/environment deaths.
    edit('death/resolve','function sanguosha:game/check_win',
         f'execute if score {C} sgs_mode matches 2 if score {T} sgs_team matches 2 run function sanguosha:ddz/gongku_schedule\nfunction sanguosha:game/check_win')
    put('ddz/gongku_schedule',[
        f'execute as {B} if score @s sgs_alive matches 1 if score @s sgs_team matches 2 run function sanguosha:ddz/gongku_queue',
    ])
    put('ddz/gongku_queue',[
        'data modify storage sanguosha:ui reward_event set value {event:{fn:"sanguosha:ddz/gongku",actor:0}}',
        'execute store result storage sanguosha:ui reward_event.event.actor int 1 run scoreboard players get @s sgs_seat',
        'function sanguosha:queue/push with storage sanguosha:ui reward_event',
    ])
    put('ddz/gongku',[
        f'execute unless score {A} sgs_alive matches 1 run return 0',
        *prompt('ddz_gongku','农民队友阵亡：选择回复1点体力或摸两张牌。满体力时只能摸牌。','ddz/gongku_accept','ddz/gongku_draw',actor='$(actor)'),
    ])
    put('ui/prompt_ddz_gongku',[
        f'execute if score {A} sgs_hp < {A} sgs_maxhp run '+button('回复1点体力',801,'green'),
        button('摸两张牌',802,'aqua'),
    ])
    put('ddz/gongku_accept',[
        '$execute if predicate {condition:"minecraft:value_check",value:$(offered_card),range:1} run return run function sanguosha:ddz/gongku_heal',
        'function sanguosha:ddz/gongku_draw',
    ])
    put('ddz/gongku_heal',[
        f'execute if score {A} sgs_hp >= {A} sgs_maxhp run return run function sanguosha:ddz/gongku_draw',
        f'execute as {A} run function sanguosha:health/heal {{n:1}}',
        say_action('因农民队友阵亡，发动【共苦】回复1点体力。'),
    ])
    put('ddz/gongku_draw',[
        f'execute as {A} run function sanguosha:deck/draw {{n:2}}',
        say_action('因农民队友阵亡，发动【共苦】摸两张牌。'),
    ])


def role_panels():
    manifest=json.loads((RP/'.source/sanguosha/glyph_manifest.json').read_text(encoding='utf8'))['inspection']
    for key,model,description in (
        ('landlord','roles/landlord','地主\n独自击败两名农民即获胜。体力与上限＋1，先行动，不启用主公技。\n\n【飞扬】判定阶段开始时，可弃两张手牌并弃置自己判定区的一张牌。\n\n【跋扈】锁定技：准备阶段摸1张牌，出牌阶段使用杀的次数上限＋1。自动生效，无需点击。'),
        ('farmer','roles/farmer','农民\n与另一名农民合作击败地主，任一农民阵亡不影响其阵营获胜。\n\n【共苦】队友阵亡后，可回复1点体力或摸两张牌。满体力时摸两张牌。\n\n不启用主公技。'),
    ):
        from sanguosha_localization import panel
        for own in (False,True) if key=='landlord' else (False,):
            extra,_=panel(model,description,'white',manifest)
            for content in extra:
                if own and content.get('fallback','').startswith('\u3010\u98de\u626c\u3011'):
                    content.update(color='light_purple',click_event={'action':'run_command','command':'trigger sgs_ui set $(command)'},hover_event={'action':'show_text','value':{'text':'\u5224\u5b9a\u9636\u6bb5\u6709\u98de\u626c\u673a\u4f1a\u65f6\u70b9\u51fb\u53d1\u52a8\uff1b\u5176\u4ed6\u65f6\u673a\u4e0d\u80fd\u4f7f\u7528\u3002','color':'yellow','font':'minecraft:default'}})
            put('ddz/panel_'+key+('_own' if own else ''),('$' if own else '')+'data modify storage sanguosha:ui dialog.body append value '+js({'type':'minecraft:plain_message','width':INSPECT_PANEL_WIDTH,'contents':{'text':'','extra':extra}}))
    prepend('inspect/role',[f'execute if score {C} sgs_mode matches 2 run return run function sanguosha:ddz/role'])
    put('ddz/role',[
        'data modify storage sanguosha:ui dialog.title set value {text:"斗地主 · 身份介绍",color:"gold"}',
        f'execute if score {I} sgs_team matches 2 run function sanguosha:ddz/panel_farmer',
        f'execute if score {I} sgs_team matches 1 if score @s sgs_seat = {I} sgs_seat if score {A} sgs_alive matches 1 run function sanguosha:ddz/role_own',
        f'execute if score {I} sgs_team matches 1 unless score @s sgs_seat = {I} sgs_seat run function sanguosha:ddz/panel_landlord',
        f'execute if score {I} sgs_team matches 1 if score @s sgs_seat = {I} sgs_seat unless score {A} sgs_alive matches 1 run function sanguosha:ddz/panel_landlord',
        'function sanguosha:ui/show with storage sanguosha:ui dialog',
    ])
    put('ddz/role_own',[
        f'data modify entity {A} data.sgs.allowed append value {{code:1501}}',
        'scoreboard players operation #ui_code sgs_ctx = #ui_base sgs_ctx','scoreboard players add #ui_code sgs_ctx 1501',
        'execute store result storage sanguosha:ui skill_command.command int 1 run scoreboard players get #ui_code sgs_ctx',
        'function sanguosha:ddz/panel_landlord_own with storage sanguosha:ui skill_command',
    ])
    put('ui/prompt_ddz_feiyang_offer',[
        'data modify storage sanguosha:ui dialog.title set value {text:"斗地主 · 地主技能",color:"gold"}',
        'function sanguosha:ddz/role_own',button('发动飞扬',1501,'light_purple'),button('不发动',13,'white'),
    ])
    prepend('ui/dispatch',['execute if score #code sgs_ctx matches 1501 run return run function sanguosha:ddz/click_feiyang'])
    put('ddz/click_feiyang',[
        f'execute unless score {C} sgs_mode matches 2 run return 0',
        f'execute unless score {A} sgs_team matches 1 run return 0',
        f'execute if score @s sgs_seat = {C} sgs_need if data entity {C} data.sgs.prompt{{prompt_kind:"ddz_feiyang_offer"}} run return run function sanguosha:prompt/accept',
        msg('飞扬只能在自己的判定阶段开始时发动；跋扈为锁定技，会自动生效。','yellow'),
        'function sanguosha:ddz/role',
    ])


def presentation():
    # Teams keep their original art; mode 2 overrides only the role face.
    for name in ('hud/row','feedback/reveal_role','visual/slot_role'):
        path=ROOT/'function'/(name+'.mcfunction')
        text=path.read_text(encoding='utf8')
        text=text.replace(f'if score {C} sgs_mode matches 1 ',f'if score {C} sgs_mode matches 1..2 ')
        if name!='visual/slot_role':
            anchor='data modify storage '+('sanguosha:hud header.extra[6]' if name=='hud/row' else 'sanguosha:runtime revealed')+' set value '
            replacements=[]
            for team,title,color in ((1,'地主','red'),(2,'农民','green')):
                replacements.append(f'execute if score {C} sgs_mode matches 2 if score @s sgs_team matches {team} run '+anchor+js({'text':title,'color':color}))
            boundary='data modify storage fimel_title:io text set from storage sanguosha:hud header' if name=='hud/row' else f'tellraw {U}'
            pos=text.index(boundary);text=text[:pos]+'\n'.join(replacements)+'\n'+text[pos:]
        put(name,text)
    role_overrides=[
        f'execute if score {C} sgs_mode matches 2 if score {I} sgs_team matches {team} run data modify storage sanguosha:visual model set value "roles/{role}"'
        for team,role in ((1,'landlord'),(2,'farmer'))
    ]
    edit('visual/slot_role','function sanguosha:visual/model with storage sanguosha:visual',
         '\n'.join(role_overrides+['function sanguosha:visual/model with storage sanguosha:visual']))
    edit('feedback/victory',f'tellraw {U}',
         f'execute if score {C} sgs_mode matches 2 if score {C} sgs_win matches 1 run data modify storage sanguosha:runtime outcome.name set value "地主获胜"\nexecute if score {C} sgs_mode matches 2 if score {C} sgs_win matches 2 run data modify storage sanguosha:runtime outcome.name set value "农民获胜"\ntellraw {U}')


def build():
    setup();skills();role_panels();presentation()


if __name__=='__main__':build()
