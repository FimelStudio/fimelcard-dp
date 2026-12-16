"""完整手牌、武将技能文字入口和必要选择窗口。

所有客户端命令只带一次性窗口编号与不透明选项号，隐秘手牌的真实编号
不进入他人的对话框。玩家本人武将牌说明中的技能文字可点击发动。
"""
from sanguosha_codegen import *
from sanguosha_catalog import CARDS,HEROES,DISPLAY_HEROES,SKILLS,deck,SUIT_NAMES

ACTIVE_SKILLS={'rende','zhiheng','kurou','fanjian','jieyin','qingnang','lijian','wusheng','longdan','qixi','guose','jijiang'}
ACTIVE_SKILLS.update({'qiangxi','tianyi','luanji','duanliang','lianhuan','quhu','tiaoxin','luanwu','shuangxiong','huangtian','zhiba'})

def button(label,code,color='yellow'):
    return f'function sanguosha:ui/button '+js({'label':{'text':label,'color':color},'code':code})


def build():
    put('ui/nonce',[
        'scoreboard players add #ui_serial sgs_ctx 1',
        'execute if score #ui_serial sgs_ctx matches 200001.. run scoreboard players set #ui_serial sgs_ctx 1',
        'scoreboard players operation @s sgs_nonce = #ui_serial sgs_ctx',
        f'scoreboard players operation @s sgs_uiepoch = {C} sgs_epoch',
        'scoreboard players operation @s sgs_uitbl = @s sgs_table',
        'scoreboard players operation @s sgs_uiload = #load sgs_ctx',
        'scoreboard players set #ui_factor sgs_ctx 10000',
        'scoreboard players operation #ui_base sgs_ctx = @s sgs_nonce',
        'scoreboard players operation #ui_base sgs_ctx *= #ui_factor sgs_ctx',
        'scoreboard players set @s sgs_ui 0','scoreboard players enable @s sgs_ui',
        'data modify storage sanguosha:ui dialog set value {title:{text:"三国杀 · 手牌与行动",color:"gold"},body:[],actions:[]}',
        'data modify storage sanguosha:ui grid set value {text:"",extra:[]}',
        f'data modify entity {A} data.sgs.options set value []',
        f'data modify entity {A} data.sgs.allowed set value []',
    ])
    put('ui/open',[
        'function sanguosha:input/context',
        'execute unless score #input_ok sgs_ctx matches 1 run return 0',
        'function sanguosha:ui/nonce',
        f'execute if score {C} sgs_wait matches 1 if score @s sgs_seat = {C} sgs_need run return run function sanguosha:ui/prompt',
        'function sanguosha:ui/hand',
        'function sanguosha:ui/normal_controls',
        'function sanguosha:ui/show with storage sanguosha:ui dialog',
    ])
    put('ui/button',[
        f'$data modify entity {A} data.sgs.allowed append value {{code:$(code)}}',
        'scoreboard players operation #ui_code sgs_ctx = #ui_base sgs_ctx',
        '$scoreboard players add #ui_code sgs_ctx $(code)',
        '$data modify storage sanguosha:ui button set value {label:$(label),width:130,action:{type:"minecraft:run_command",command:""}}',
        'execute store result storage sanguosha:ui command int 1 run scoreboard players get #ui_code sgs_ctx',
        'function sanguosha:ui/button_command with storage sanguosha:ui',
        'data modify storage sanguosha:ui dialog.actions append from storage sanguosha:ui button',
    ])
    put('ui/button_command','$data modify storage sanguosha:ui button.action.command set value "trigger sgs_ui set $(command)"')
    put('ui/show',[
        'scoreboard players set @s ct_ui_close 0','scoreboard players enable @s ct_ui_close',
        # multi_action 的 actions 不允许为空；选将牌面和只读说明都是文字交互。
        'execute unless data storage sanguosha:ui dialog.actions[0] run return run function sanguosha:ui/show_text with storage sanguosha:ui dialog',
        'return run function sanguosha:ui/show_actions with storage sanguosha:ui dialog',
    ])
    put('ui/mark_shown',[
        f'execute if score #dialog_shown sgs_ctx matches 1 if score {C} sgs_wait matches 1 if score @s sgs_seat = {C} sgs_need run scoreboard players operation @s sgs_prompt_epoch = {C} sgs_epoch',
        'return run scoreboard players get #dialog_shown sgs_ctx',
    ])
    close='{label:{text:"返回游戏"},action:{type:"minecraft:run_command",command:"trigger ct_ui_close set 1"}}'
    for name,content in (
        ('text','type:"minecraft:notice",title:$(title),body:$(body),action:'+close),
        ('actions','type:"minecraft:multi_action",title:$(title),body:$(body),columns:3,actions:$(actions),exit_action:'+close),
    ):
        put('ui/show_'+name,[
            '$execute store success score #dialog_shown sgs_ctx run dialog show @s {'+content+',pause:false,can_close_with_escape:true,after_action:"none"}',
            'return run function sanguosha:ui/mark_shown',
        ])
    put('ui/text',[
        '$data modify storage sanguosha:ui dialog.body append value {type:"minecraft:plain_message",width:470,contents:$(text)}',
    ])
    put('ui/hand',[
        f'data modify storage sanguosha:ui cards set from entity {A} data.sgs.hand',
        f'execute if data entity {C} data.sgs.prompt{{skill:"yiji",prompt_kind:"skill_select"}} run data modify storage sanguosha:ui cards set from entity {A} data.sgs.yiji',
        'function sanguosha:ui/card_grid',
    ])
    # A row consists of eight 9px font slices. Every slice shares the same
    # command and hover, including the lower half of a card.
    put('ui/card_grid',[
        'execute unless data storage sanguosha:ui cards[0] run return 0',
        'data modify storage sanguosha:ui grid set value {text:"",extra:[]}',
        'scoreboard players set #grid_row sgs_ctx 0',
        'function sanguosha:ui/grid_rows',
        'data modify storage sanguosha:ui dialog.body append value {type:"minecraft:plain_message",width:470,contents:{text:""}}',
        'data modify storage sanguosha:ui dialog.body[-1].contents set from storage sanguosha:ui grid',
    ])
    put('ui/grid_rows',[
        'execute store result storage sanguosha:ui cell.row int 1 run scoreboard players get #grid_row sgs_ctx',
        'scoreboard players set #grid_slice sgs_ctx 0',
        'function sanguosha:ui/grid_slices',
        'scoreboard players add #grid_row sgs_ctx 6',
        'execute store result score #grid_total sgs_ctx run data get storage sanguosha:ui cards',
        'execute if score #grid_row sgs_ctx < #grid_total sgs_ctx run function sanguosha:ui/grid_rows',
    ])
    put('ui/grid_slices',[
        'scoreboard players operation #grid_index sgs_ctx = #grid_row sgs_ctx',
        *['function sanguosha:ui/grid_cell']*6,
        'data modify storage sanguosha:ui grid.extra append value '+js({'text':'\n'}),
        'scoreboard players add #grid_slice sgs_ctx 1',
        'execute if score #grid_slice sgs_ctx matches ..7 run function sanguosha:ui/grid_slices',
    ])
    put('ui/grid_cell',[
        'execute store result storage sanguosha:ui cell.index int 1 run scoreboard players get #grid_index sgs_ctx',
        'execute store result storage sanguosha:ui cell.slice int 1 run scoreboard players get #grid_slice sgs_ctx',
        'function sanguosha:ui/grid_read with storage sanguosha:ui cell',
        'scoreboard players add #grid_index sgs_ctx 1',
    ])
    put('ui/grid_read',[
        '$execute unless data storage sanguosha:ui cards[$(index)] run return 0',
        '$data modify storage sanguosha:ui card set from storage sanguosha:ui cards[$(index)]',
        'function sanguosha:ui/grid_fragment with storage sanguosha:ui card',
    ])
    put('ui/grid_fragment','$function sanguosha:ui/glyph_$(id) with storage sanguosha:ui cell')
    dialog_manifest=json.loads((RP/'.source/sanguosha/glyph_manifest.json').read_text(encoding='utf8'))['dialog']
    for card in deck():
        fragments=[]
        for strip in range(8):
            text={'text':dialog_manifest['fragments'][f'{card["id"]:03}'][strip],'font':'card:sanguosha/dialog','color':'white','shadow_color':0,
                  'click_event':{'action':'run_command','command':''},
                  'hover_event':{'action':'show_text','value':description_component(card['label']+'\n'+card['description'],'yellow')}}
            fragments.append(f'$execute if predicate {{condition:"minecraft:value_check",value:$(slice),range:{strip}}} run data modify storage sanguosha:ui fragment set value '+js(text))
        put('ui/glyph_'+str(card['id']),[
            f'$execute if predicate {{condition:"minecraft:value_check",value:$(slice),range:0}} run data modify entity {A} data.sgs.allowed append value {{code:{100+card["id"]}}}',
            'scoreboard players operation #ui_code sgs_ctx = #ui_base sgs_ctx',
            f'scoreboard players add #ui_code sgs_ctx {100+card["id"]}',
            'execute store result storage sanguosha:ui cell.command int 1 run scoreboard players get #ui_code sgs_ctx',
            *fragments,
            'function sanguosha:ui/fragment_command with storage sanguosha:ui cell',
            f'execute if score {C} sgs_wait matches 0 if score @s sgs_selected matches {card["id"]} run data modify storage sanguosha:ui fragment.color set value "yellow"',
            f'execute if score {C} sgs_wait matches 1 if score @s sgs_seat = {C} sgs_need if data entity {C} data.sgs.prompt.selected[{{id:{card["id"]},zone:"hand"}}] run data modify storage sanguosha:ui fragment.color set value "yellow"',
            'data modify storage sanguosha:ui grid.extra append from storage sanguosha:ui fragment',
        ])
    put('ui/fragment_command','$data modify storage sanguosha:ui fragment.click_event.command set value "trigger sgs_ui set $(command)"')
    put('ui/normal_controls',[
        button('使用选中的牌',10),button('弃置选中的牌',11),button('结束出牌阶段',12),
        button('取消技能转换／选人',17,'gray'),
        'function sanguosha:ui/targets',
        f'execute if score {A} sgs_alive matches 1 run function sanguosha:ui/skills',
        'execute if score @s sgs_cast matches 1.. run function sanguosha:ui/equipment',
        'function sanguosha:ui/text '+js({'text':{'text':'直接按出牌键也能使用快捷栏的牌。手牌超过9张时，前8张保留在快捷栏，其余同时显示在屏幕下方。','color':'gray'}}),
    ])
    put('ui/targets',[
        f'execute as {B} if score @s sgs_alive matches 1 run function sanguosha:ui/target_button',
    ])
    put('ui/target_button',[
        'data modify storage sanguosha:ui target_button set value {label:{text:"目标：",extra:[]},code:400}',
        'data modify storage sanguosha:ui target_button.label.extra append from entity @s data.sgs.name',
        'execute store result score #ui_target sgs_ctx run scoreboard players get @s sgs_seat',
        'scoreboard players add #ui_target sgs_ctx 400',
        'execute store result storage sanguosha:ui target_button.code int 1 run scoreboard players get #ui_target sgs_ctx',
        f'execute as {O} run function sanguosha:ui/button with storage sanguosha:ui target_button',
    ])
    # Hero card: clickable text, not a second generic "skill menu" dialog.
    put('ui/skills',[
        f'data modify storage sanguosha:ui skills set from entity {A} data.sgs.hero.skills',
        'function sanguosha:ui/skill_loop',
        f'execute if data entity {A} data.sgs.equipment.weapon{{key:"spear"}} run '+button('发动丈八蛇矛',399,'aqua'),
        f'execute if data entity {A} data.sgs.equipment.weapon{{key:"halberd"}} run '+button('方天画戟 · 额外目标',398,'aqua'),
    ])
    put('ui/skill_loop',[
        'execute unless data storage sanguosha:ui skills[0] run return 0',
        'data modify storage sanguosha:ui skill set from storage sanguosha:ui skills[0]',
        'data remove storage sanguosha:ui skills[0]',
        'function sanguosha:ui/skill_text with storage sanguosha:ui skill',
        'function sanguosha:ui/skill_loop',
    ])
    active=ACTIVE_SKILLS
    for key,skill in SKILLS.items():
        code=300+skill['id']
        component={'text':f'【{skill["name"]}】','color':'light_purple','extra':[{'text':' '+skill['description'],'color':'gray'}]}
        if key in active:
            component['text']='▶ '+component['text']
            component['click_event']={'action':'run_command','command':'trigger sgs_ui set $(command)'}
            component['hover_event']={'action':'show_text','value':{'text':'点击发动；时机和费用在提交时复验。','color':'yellow'}}
        put('ui/skill_text_'+key,[
            *([f'data modify entity {A} data.sgs.allowed append value {{code:{code}}}'] if key in active else []),
            'scoreboard players operation #ui_code sgs_ctx = #ui_base sgs_ctx',f'scoreboard players add #ui_code sgs_ctx {code}',
            'execute store result storage sanguosha:ui skill_command.command int 1 run scoreboard players get #ui_code sgs_ctx',
            'function sanguosha:ui/skill_component_'+key+' with storage sanguosha:ui skill_command',
        ])
        put('ui/skill_component_'+key,['$data modify storage sanguosha:ui dialog.body append value '+js({'type':'minecraft:plain_message','width':470,'contents':component})])
    put('ui/skill_text','$function sanguosha:ui/skill_text_$(key)')
    put('ui/prompt',[
        f'data modify storage sanguosha:runtime frame set from entity {C} data.sgs.prompt',
        'function sanguosha:queue/context with storage sanguosha:runtime frame',
        'data modify storage sanguosha:ui dialog.body append value {type:"minecraft:plain_message",width:470,contents:{text:""}}',
        'data modify storage sanguosha:ui dialog.body[-1].contents set from storage sanguosha:runtime frame.prompt_text',
        'function sanguosha:ui/prompt_dispatch with storage sanguosha:runtime frame',
        'function sanguosha:ui/show with storage sanguosha:ui dialog',
    ])
    prompt_kinds=('optional','hero','skill_select','yiji','guanxing','grace','zone','horse','fanjian','direction','collateral_target','jink','slash','duel','nullification','rescue','guicai','fire_show','fire_cost','collateral_slash','blade_slash','double_sword','draft_side','draft_pick','team_place','team_start','team_unit')
    put('ui/prompt_dispatch','$function sanguosha:ui/prompt_$(prompt_kind)')
    put('ui/prompt_optional',[button('发动／同意',14,'light_purple'),button('不发动',13,'gray')])
    put('ui/prompt_hero',[
        'data modify storage sanguosha:ui dialog.title set value {text:"三国杀 · 选择武将",color:"gold"}',
        f'execute if score {C} sgs_mode matches 0 run function sanguosha:ui/hero_identity',
        f'execute if score {C} sgs_heromode matches 1 run function sanguosha:ui/text '+js({'text':{'text':'自选武将：以下列出所有尚未被选用的武将，向下滚动可查看全部。','color':'aqua'}}),
        'function sanguosha:ui/text '+js({'text':{'text':'鼠标悬停武将牌查看体力与完整技能，点击牌面确认选择。','color':'yellow'}}),
        'data modify storage sanguosha:ui heroes set from storage sanguosha:runtime frame.choices',
        'function sanguosha:ui/sort_heroes',
        'data modify storage sanguosha:ui grid set value {text:"",extra:[]}',
        'scoreboard players set #hero_grid_row sgs_ctx 0',
        'function sanguosha:ui/hero_grid_rows',
        'data modify storage sanguosha:ui dialog.body append value {type:"minecraft:plain_message",width:470,contents:{text:""}}',
        'data modify storage sanguosha:ui dialog.body[-1].contents set from storage sanguosha:ui grid',
    ])
    put('ui/sort_heroes',[
        'data modify storage sanguosha:ui hero_pool set from storage sanguosha:ui heroes',
        'data modify storage sanguosha:ui heroes set value []',
        *[f'execute if data storage sanguosha:ui hero_pool[{{id:{hero["id"]}}}] run data modify storage sanguosha:ui heroes append from storage sanguosha:ui hero_pool[{{id:{hero["id"]}}}]' for hero in DISPLAY_HEROES],
    ])
    put('ui/hero_identity',[
        *[f'execute if score {A} sgs_role matches {code} run function sanguosha:ui/text '+js({'text':{'text':'你的身份：'+name+('。你先选将，体力上限额外增加1。' if code==1 else '。请勿向其他玩家透露你的身份。'),'color':color}}) for code,name,color in ((1,'主公','gold'),(2,'忠臣','yellow'),(3,'反贼','red'),(4,'内奸','light_purple'))],
    ])
    put('ui/hero_grid_rows',[
        'execute store result score #hero_grid_total sgs_ctx run data get storage sanguosha:ui heroes',
        'execute if score #hero_grid_row sgs_ctx >= #hero_grid_total sgs_ctx run return 0',
        'scoreboard players set #hero_grid_slice sgs_ctx 0',
        'function sanguosha:ui/hero_grid_slices',
        'scoreboard players add #hero_grid_row sgs_ctx 6',
        'function sanguosha:ui/hero_grid_rows',
    ])
    put('ui/hero_grid_slices',[
        'scoreboard players operation #hero_grid_index sgs_ctx = #hero_grid_row sgs_ctx',
        'execute store result storage sanguosha:ui hero_cell.slice int 1 run scoreboard players get #hero_grid_slice sgs_ctx',
        *['function sanguosha:ui/hero_grid_cell']*6,
        'data modify storage sanguosha:ui grid.extra append value '+js({'text':'\n'}),
        'scoreboard players add #hero_grid_slice sgs_ctx 1',
        'execute if score #hero_grid_slice sgs_ctx matches ..7 run function sanguosha:ui/hero_grid_slices',
    ])
    put('ui/hero_grid_cell',[
        'execute store result storage sanguosha:ui hero_cell.index int 1 run scoreboard players get #hero_grid_index sgs_ctx',
        'function sanguosha:ui/hero_grid_read with storage sanguosha:ui hero_cell',
        'scoreboard players add #hero_grid_index sgs_ctx 1',
    ])
    put('ui/hero_grid_read',[
        '$execute unless data storage sanguosha:ui heroes[$(index)] run return 0',
        '$data modify storage sanguosha:ui hero set from storage sanguosha:ui heroes[$(index)]',
        'function sanguosha:ui/hero_fragment with storage sanguosha:ui hero',
    ])
    put('ui/hero_fragment','$function sanguosha:ui/hero_glyph_$(id) with storage sanguosha:ui hero_cell')
    kingdoms={'wei':'魏','shu':'蜀','wu':'吴','qun':'群'}
    for hero in HEROES:
        index=hero['id']-1
        tooltip={'text':hero['name'],'font':'minecraft:default','color':'gold','extra':[
            {'text':f'\n阵营：{kingdoms[hero["kingdom"]]}势力 · 基础体力 {hero["hp"]}','color':'yellow'},
            *[{'text':'\n【'+skill['name']+'】'+skill['description'],'color':'white'} for skill in hero['skills']],
            {'text':'\n点击选用这名武将','color':'green'},
        ]}
        fragments=[]
        for strip in range(8):
            component={'text':chr(0xEC00+index*8+strip)+chr(0xEE00+index*8+strip),
                'font':'card:sanguosha/hero_dialog','shadow_color':0,
                'click_event':{'action':'run_command','command':''},
                'hover_event':{'action':'show_text','value':tooltip}}
            fragments.append(f'$execute if predicate {{condition:"minecraft:value_check",value:$(slice),range:{strip}}} run data modify storage sanguosha:ui fragment set value '+js(component))
        put('ui/hero_glyph_'+str(hero['id']),[
            f'$execute if predicate {{condition:"minecraft:value_check",value:$(slice),range:0}} run data modify entity {A} data.sgs.allowed append value {{code:{700+hero["id"]}}}',
            'scoreboard players operation #ui_code sgs_ctx = #ui_base sgs_ctx',
            f'scoreboard players add #ui_code sgs_ctx {700+hero["id"]}',
            'execute store result storage sanguosha:ui hero_cell.command int 1 run scoreboard players get #ui_code sgs_ctx',
            *fragments,
            'function sanguosha:ui/fragment_command with storage sanguosha:ui hero_cell',
            'data modify storage sanguosha:ui grid.extra append from storage sanguosha:ui fragment',
        ])
    for kind in ('skill_select','yiji'):
        put('ui/prompt_'+kind,[
            f'execute unless data entity {C} data.sgs.prompt.spec{{max_cards:0}} run function sanguosha:ui/hand',
            f'execute if data entity {C} data.sgs.prompt.spec{{equipment:1}} run function sanguosha:ui/equipment',
            f'execute unless data entity {C} data.sgs.prompt.spec{{max_targets:0}} run function sanguosha:ui/targets',
            button('确认所选牌与目标',14,'light_purple'),button('取消／保留',13,'gray'),
            'function sanguosha:ui/selected_summary',
        ])
    put('ui/selected_summary',[
        'function sanguosha:ui/text '+js({'text':{'text':'点击牌面可选择／取消材料牌，点击玩家姓名可选择／取消目标。所有费用在确认前保留。','color':'gray'}}),
        f'execute store result storage sanguosha:ui selected_count.cards int 1 run data get entity {C} data.sgs.prompt.selected',
        f'execute store result storage sanguosha:ui selected_count.targets int 1 run data get entity {C} data.sgs.prompt.targets',
        'function sanguosha:ui/selected_counts with storage sanguosha:ui selected_count',
    ])
    put('ui/selected_counts',['$function sanguosha:ui/text {text:{text:"已选择 $(cards) 张牌、$(targets) 名目标",color:"yellow"}}'])
    put('ui/equipment',[
        *[f'execute if data entity {A} data.sgs.equipment.{slot}.id run function sanguosha:ui/equipment_button {{slot:"{slot}"}}' for slot in ('weapon','armor','offhorse','defhorse')],
    ])
    put('ui/equipment_button',[
        f'$data modify storage sanguosha:ui equipped set from entity {A} data.sgs.equipment.$(slot)',
        'function sanguosha:ui/equipment_label with storage sanguosha:ui equipped',
    ])
    put('ui/equipment_label',[
        '$scoreboard players set #equip_code sgs_ctx $(id)','scoreboard players add #equip_code sgs_ctx 1300',
        '$data modify storage sanguosha:ui equipped_button set value {label:{text:"装备：$(label)",color:"aqua"},code:0}',
        f'$execute if score {C} sgs_wait matches 1 if score @s sgs_seat = {C} sgs_need if data entity {C} data.sgs.prompt.selected[{{id:$(id)}}] run data modify storage sanguosha:ui equipped_button.label.color set value "yellow"',
        'execute store result storage sanguosha:ui equipped_button.code int 1 run scoreboard players get #equip_code sgs_ctx',
        'function sanguosha:ui/button with storage sanguosha:ui equipped_button',
    ])
    for obsolete in ('guanxing_loop','guanxing_buttons'):
        (ROOT/'function/ui'/(obsolete+'.mcfunction')).unlink(missing_ok=True)
    put('ui/prompt_guanxing',[
        'function sanguosha:skill/guanxing_layout',
        'data modify storage sanguosha:ui dialog.title set value {text:"三国杀 · 观星",color:"gold"}',
        'data modify storage sanguosha:ui dialog.body set value []',
        'function sanguosha:ui/text '+js({'text':{'text':'牌顶区（右端最先摸到）','color':'gold'}}),
        'function sanguosha:ui/guanxing_row {zone:"top",base:1100}',
        'function sanguosha:ui/text '+js({'text':{'text':'牌底区（左端位于整个牌堆最底部）','color':'aqua'}}),
        'function sanguosha:ui/guanxing_row {zone:"bottom",base:900}',
        button('完成观星',14),
        'function sanguosha:ui/text '+js({'text':{'text':'操作：点击上方牌面，移到下方牌底区；点击下方牌面，返回上方牌顶区。移动的牌追加到目标行最右侧，可来回移动调整顺序。两行均从左到右按“底→顶”排列；上方最右侧的牌最先摸到，下方最左侧的牌最后摸到。确认排列后点击“完成观星”。','color':'white'}}),
    ])
    put('ui/guanxing_row',[
        f'$data modify storage sanguosha:ui gx_cards set from entity {C} data.sgs.guanxing.$(zone)',
        '$scoreboard players set #gx_base sgs_ctx $(base)',
        'data modify storage sanguosha:ui grid set value {text:"",extra:[]}',
        'scoreboard players set #gx_slice sgs_ctx 0',
        'function sanguosha:ui/guanxing_slices',
        'data modify storage sanguosha:ui dialog.body append value {type:"minecraft:plain_message",width:470,contents:{text:""}}',
        'data modify storage sanguosha:ui dialog.body[-1].contents set from storage sanguosha:ui grid',
    ])
    put('ui/guanxing_slices',[
        'execute store result storage sanguosha:ui gx_cell.slice int 1 run scoreboard players get #gx_slice sgs_ctx',
        'scoreboard players set #gx_index sgs_ctx 0',
        *['function sanguosha:ui/guanxing_cell']*5,
        # Keep both rows eight lines tall even when every card is in one row.
        'execute unless data storage sanguosha:ui gx_cards[0] run data modify storage sanguosha:ui grid.extra append value {text:" "}',
        'execute if score #gx_slice sgs_ctx matches ..6 run data modify storage sanguosha:ui grid.extra append value '+js({'text':'\n'}),
        'scoreboard players add #gx_slice sgs_ctx 1',
        'execute if score #gx_slice sgs_ctx matches ..7 run function sanguosha:ui/guanxing_slices',
    ])
    put('ui/guanxing_cell',[
        'execute store result storage sanguosha:ui gx_cell.index int 1 run scoreboard players get #gx_index sgs_ctx',
        'function sanguosha:ui/guanxing_read with storage sanguosha:ui gx_cell',
        'scoreboard players add #gx_index sgs_ctx 1',
    ])
    put('ui/guanxing_read',[
        '$execute unless data storage sanguosha:ui gx_cards[$(index)] run return 0',
        '$data modify storage sanguosha:ui gx_card set from storage sanguosha:ui gx_cards[$(index)]',
        '$data modify storage sanguosha:ui gx_card.slice set value $(slice)',
        'function sanguosha:ui/guanxing_fragment with storage sanguosha:ui gx_card',
    ])
    put('ui/guanxing_fragment',[
        'data modify storage sanguosha:ui fragment set value {text:"",font:"card:sanguosha/dialog",color:"white",shadow_color:0,click_event:{action:"run_command",command:""},hover_event:{action:"show_text",value:{text:""}}}',
        '$data modify storage sanguosha:ui fragment.text set from storage sanguosha:catalog public_glyphs.c$(id)[$(slice)]',
        '$data modify storage sanguosha:ui fragment.hover_event.value set from storage sanguosha:catalog messages.cards.c$(id).hover_event.value',
        'scoreboard players operation #gx_code sgs_ctx = #gx_base sgs_ctx',
        '$scoreboard players add #gx_code sgs_ctx $(id)',
        'data modify storage sanguosha:ui gx_allowed set value {code:0}',
        'execute store result storage sanguosha:ui gx_allowed.code int 1 run scoreboard players get #gx_code sgs_ctx',
        f'$execute if predicate {{condition:"minecraft:value_check",value:$(slice),range:0}} run data modify entity {A} data.sgs.allowed append from storage sanguosha:ui gx_allowed',
        'scoreboard players operation #ui_code sgs_ctx = #ui_base sgs_ctx',
        'scoreboard players operation #ui_code sgs_ctx += #gx_code sgs_ctx',
        'execute store result storage sanguosha:ui gx_cell.command int 1 run scoreboard players get #ui_code sgs_ctx',
        'function sanguosha:ui/fragment_command with storage sanguosha:ui gx_cell',
        'data modify storage sanguosha:ui grid.extra append from storage sanguosha:ui fragment',
    ])
    put('ui/prompt_grace',[
        f'data modify storage sanguosha:ui cards set from entity {C} data.sgs.market',
        'function sanguosha:ui/card_grid',
    ])
    # Opaque zone options: one random-hand entry and public equipment/judges.
    for kind in ('zone','horse'):
        put('ui/prompt_'+kind,[
            'scoreboard players set #option sgs_ctx 0',
            *([f'execute if data entity {T} data.sgs.hand[0] run function sanguosha:ui/hidden_hand'] if kind=='zone' else []),
            *[f'execute if data entity {T} data.sgs.equipment.{slot}.id run function sanguosha:ui/zone_equipment {{zone:"{slot}"}}' for slot in (('weapon','armor','offhorse','defhorse') if kind=='zone' else ('offhorse','defhorse'))],
            *([f'execute unless data storage sanguosha:runtime frame{{flags:1}} run function sanguosha:ui/zone_judges'] if kind=='zone' else []),
            'execute if score #option sgs_ctx matches 0 run '+button('已无可选牌 · 继续',13,'gray'),
        ])
    put('ui/hidden_hand',[
        # The client only receives the ordinal of this option, never the ID.
        f'execute store result score #hidden_count sgs_ctx run data get entity {T} data.sgs.hand',
        'scoreboard players operation #hidden_last sgs_ctx = #hidden_count sgs_ctx','scoreboard players remove #hidden_last sgs_ctx 1',
        'execute store result storage sanguosha:shuffle last int 1 run scoreboard players get #hidden_last sgs_ctx',
        'function sanguosha:deck/random_index with storage sanguosha:shuffle',
        'function sanguosha:ui/hidden_map with storage sanguosha:shuffle',
    ])
    put('ui/hidden_map',[
        'data modify storage sanguosha:ui option set value {zone:"hand",id:0,label:{text:"随机一张手牌（牌背）",color:"gray"}}',
        f'$data modify storage sanguosha:ui option.id set from entity {T} data.sgs.hand[$(index)].id',
        'function sanguosha:ui/zone_option',
    ])
    put('ui/zone_equipment',[
        '$data modify storage sanguosha:ui option set value {zone:"$(zone)",id:0,label:{text:""}}',
        f'$data modify storage sanguosha:ui option.id set from entity {T} data.sgs.equipment.$(zone).id',
        f'$data modify storage sanguosha:ui option.label.text set from entity {T} data.sgs.equipment.$(zone).label',
        'function sanguosha:ui/zone_option',
    ])
    put('ui/zone_judges',[
        f'data modify storage sanguosha:ui judges set from entity {T} data.sgs.judges',
        'function sanguosha:ui/zone_judge_loop',
    ])
    put('ui/zone_judge_loop',[
        'execute unless data storage sanguosha:ui judges[0] run return 0',
        'data modify storage sanguosha:ui option set value {zone:"judge",id:0,label:{text:""}}',
        'data modify storage sanguosha:ui option.id set from storage sanguosha:ui judges[0].id',
        'data modify storage sanguosha:ui option.label.text set from storage sanguosha:ui judges[0].label',
        'data remove storage sanguosha:ui judges[0]',
        'function sanguosha:ui/zone_option','function sanguosha:ui/zone_judge_loop',
    ])
    put('ui/zone_option',[
        f'data modify entity {A} data.sgs.options append from storage sanguosha:ui option',
        'data modify storage sanguosha:ui option_button set value {label:{text:""},code:0}',
        'data modify storage sanguosha:ui option_button.label set from storage sanguosha:ui option.label',
        'scoreboard players operation #option_code sgs_ctx = #option sgs_ctx','scoreboard players add #option_code sgs_ctx 500',
        'execute store result storage sanguosha:ui option_button.code int 1 run scoreboard players get #option_code sgs_ctx',
        'function sanguosha:ui/button with storage sanguosha:ui option_button',
        'scoreboard players add #option sgs_ctx 1',
    ])
    put('ui/prompt_fanjian',[button(name,800+i) for i,name in enumerate(SUIT_NAMES)])
    put('ui/prompt_direction',[button('顺时针结算',801),button('逆时针结算',802)])
    put('ui/prompt_collateral_target',['function sanguosha:ui/targets'])
    for kind in ('jink','slash','duel','nullification','rescue','guicai','fire_show','fire_cost','collateral_slash','blade_slash','double_sword'):
        put('ui/prompt_'+kind,[
            'function sanguosha:ui/hand',
            *([f'execute if score {A} sgs_hero matches {23 if kind=="rescue" else 9} run function sanguosha:ui/equipment'] if kind in ('rescue','slash','duel') else []),
            *(['function sanguosha:ui/eight_button',f'execute if score {C} sgs_mode matches 0 if score {A} sgs_role matches 1 if score {A} sgs_hero matches 1 unless data entity {C} data.sgs.prompt{{lord_used:1}} run '+button('请求护驾',16,'light_purple')] if kind=='jink' else []),
            *([f'execute if score {C} sgs_mode matches 0 if score {A} sgs_role matches 1 if score {A} sgs_hero matches 8 unless data entity {C} data.sgs.prompt{{lord_used:1}} run '+button('请求激将',16,'light_purple')] if kind in ('slash','duel') else []),
            *([f'execute if data entity {A} data.sgs.equipment.weapon{{key:"spear"}} run '+button('丈八蛇矛：两张当杀',399,'aqua')] if kind in ('slash','duel','collateral_slash','blade_slash') else []),
            *([] if kind=='fire_show' else [button('不响应／放弃',13,'gray')]),
        ])
    put('ui/eight_button',[
        f'execute unless data entity {C} data.sgs.prompt{{ignore_armor:0}} run return 0',
        f'execute if data entity {C} data.sgs.prompt{{diagram_used:1}} run return 0',
        f'execute if data entity {A} data.sgs.equipment.armor{{key:"eight_diagram"}} run '+button('八卦阵判定',15,'aqua'),
    ])
    # Specialized 3v3 choices use the same actor/window validation.
    for kind in ('draft_side','team_start'):
        put('ui/prompt_'+kind,[button('红队／暖色方',801),button('蓝队／冷色方',802)])
    for kind in ('draft_pick','team_place'):
        put('ui/prompt_'+kind,['function sanguosha:ui/prompt_hero'])
    put('ui/prompt_team_unit',['function sanguosha:ui/targets'])
    put('ui/receive',[
        'scoreboard players operation #received sgs_ctx = @s sgs_ui','scoreboard players set @s sgs_ui 0',
        'function sanguosha:input/context',
        'execute unless score #input_ok sgs_ctx matches 1 run return 0',
        'scoreboard players set #factor sgs_ctx 10000',
        'scoreboard players operation #nonce sgs_ctx = #received sgs_ctx','scoreboard players operation #nonce sgs_ctx /= #factor sgs_ctx',
        'scoreboard players operation #code sgs_ctx = #received sgs_ctx','scoreboard players operation #code sgs_ctx %= #factor sgs_ctx',
        'execute unless score #nonce sgs_ctx = @s sgs_nonce run return run function sanguosha:ui/stale',
        'execute unless score @s sgs_uiload = #load sgs_ctx run return run function sanguosha:ui/stale',
        'execute unless score @s sgs_uitbl = @s sgs_table run return run function sanguosha:ui/stale',
        f'execute unless score @s sgs_uiepoch = {C} sgs_epoch run return run function sanguosha:ui/stale',
        'execute store result storage sanguosha:ui input.code int 1 run scoreboard players get #code sgs_ctx',
        'scoreboard players set #offered sgs_ctx 0','function sanguosha:ui/offered with storage sanguosha:ui input',
        'execute unless score #offered sgs_ctx matches 1 run return run function sanguosha:ui/stale',
        'scoreboard players reset @s sgs_nonce',
        # A replacement sent while the current screen is open preserves its
        # cursor. The new nonce belongs to this player, so another player's
        # window cannot keep a completed action open by accident.
        'function sanguosha:ui/dispatch with storage sanguosha:ui input',
        'execute unless score @s sgs_nonce matches 1.. run dialog clear @s',
    ])
    put('ui/offered',f'$execute if data entity {A} data.sgs.allowed[{{code:$(code)}}] run scoreboard players set #offered sgs_ctx 1')
    put('ui/stale',[msg('这个窗口已经失效，请重新打开；没有扣除任何牌。','red'),'function sanguosha:ui/open'])
    put('ui/dispatch',[
        'execute if score #code sgs_ctx matches 101..260 run return run function sanguosha:ui/click_card',
        'execute if score #code sgs_ctx matches 301..399 run return run function sanguosha:ui/click_skill',
        'execute if score #code sgs_ctx matches 401..408 run return run function sanguosha:ui/click_target',
        'execute if score #code sgs_ctx matches 500..599 run return run function sanguosha:ui/click_option',
        f'execute if score #code sgs_ctx matches 701..{700+len(HEROES)} run return run function sanguosha:ui/click_hero',
        'execute if score #code sgs_ctx matches 800..803 run return run function sanguosha:ui/click_number',
        'execute if score #code sgs_ctx matches 901..1060 run return run function sanguosha:ui/click_gx_top',
        'execute if score #code sgs_ctx matches 1101..1260 run return run function sanguosha:ui/click_gx_bottom',
        'execute if score #code sgs_ctx matches 1301..1460 run return run function sanguosha:ui/click_equipment',
        'execute if score #code sgs_ctx matches 10 run return run function sanguosha:ui/play_selected',
        'execute if score #code sgs_ctx matches 11 run return run function sanguosha:ui/discard_selected',
        'execute if score #code sgs_ctx matches 12 run return run function sanguosha:ui/end_turn',
        f'execute if score #code sgs_ctx matches 13 if score {C} sgs_wait matches 1 if score @s sgs_seat = {C} sgs_need run return run function sanguosha:ui/pass',
        f'execute if score #code sgs_ctx matches 14 if score {C} sgs_wait matches 1 if score @s sgs_seat = {C} sgs_need run return run function sanguosha:ui/confirm',
        f'execute if score #code sgs_ctx matches 15 if score @s sgs_seat = {C} sgs_need run return run function sanguosha:response/eight_diagram',
        f'execute if score #code sgs_ctx matches 16 if score @s sgs_seat = {C} sgs_need run return run function sanguosha:response/lord_help',
        'execute if score #code sgs_ctx matches 17 run return run function sanguosha:ui/cancel_selection',
        'execute if score #code sgs_ctx matches 19 run return run function sanguosha:ui/open',
    ])
    put('ui/click_card',[
        'scoreboard players operation #id sgs_ctx = #code sgs_ctx','scoreboard players remove #id sgs_ctx 100',
        'data modify storage sanguosha:input dropped set value {id:0,zone:"hand"}',
        'execute store result storage sanguosha:input dropped.id int 1 run scoreboard players get #id sgs_ctx',
        f'execute if score {C} sgs_wait matches 1 run return run function sanguosha:ui/prompt_card with storage sanguosha:input dropped',
        'scoreboard players operation @s sgs_selected = #id sgs_ctx','function sanguosha:ui/open',
    ])
    put('ui/prompt_card',[
        f'execute unless score @s sgs_seat = {C} sgs_need run return 0',
        f'$execute if data entity {C} data.sgs.prompt{{prompt_kind:"grace"}} run return run function sanguosha:ui/grace_submit {{id:$(id)}}',
        f'execute if data entity {C} data.sgs.prompt{{prompt_kind:"skill_select"}} run return run function sanguosha:ui/toggle_cost with storage sanguosha:input dropped',
        'function sanguosha:input/read_card with storage sanguosha:input dropped',
        'execute if score #owned sgs_ctx matches 1 run function sanguosha:response/card',
        'function sanguosha:input/sync',
        f'execute if score {C} sgs_wait matches 1 if score @s sgs_seat = {C} sgs_need if score @s sgs_uiepoch = {C} sgs_epoch run function sanguosha:ui/open',
    ])
    put('ui/grace_submit',[
        f'$execute unless data entity {C} data.sgs.market[{{id:$(id)}}] run return 0',
        f'$data modify entity {C} data.sgs.prompt.offered_card set value $(id)',
        'function sanguosha:prompt/accept',
    ])
    put('ui/toggle_cost',[
        f'$execute if data entity {C} data.sgs.prompt.selected[{{id:$(id)}}] run return run function sanguosha:ui/remove_cost {{id:$(id)}}',
        f'$data modify entity {C} data.sgs.prompt.selected append value {{id:$(id),zone:"$(zone)"}}',
        'function sanguosha:system/bump','function sanguosha:ui/open',
    ])
    put('ui/remove_cost',[f'$data remove entity {C} data.sgs.prompt.selected[{{id:$(id)}}]','function sanguosha:system/bump','function sanguosha:ui/open'])
    put('ui/click_equipment',[
        'scoreboard players operation #id sgs_ctx = #code sgs_ctx','scoreboard players remove #id sgs_ctx 1300',
        'data modify storage sanguosha:input dropped set value {id:0,zone:"hand"}',
        'execute store result storage sanguosha:input dropped.id int 1 run scoreboard players get #id sgs_ctx',
        'function sanguosha:ui/equipment_find with storage sanguosha:input dropped',
    ])
    put('ui/equipment_find',[
        *[f'$execute if data entity {A} data.sgs.equipment.{slot}{{id:$(id)}} run data modify storage sanguosha:input dropped.zone set value "{slot}"' for slot in ('weapon','armor','offhorse','defhorse')],
        'execute if data storage sanguosha:input dropped{zone:"hand"} run return 0',
        f'execute if data entity {C} data.sgs.prompt{{prompt_kind:"skill_select"}} run return run function sanguosha:ui/toggle_cost with storage sanguosha:input dropped',
        'function sanguosha:ui/equipment_response with storage sanguosha:input dropped',
    ])
    put('ui/equipment_response',[
        f'$data modify storage sanguosha:runtime response set from entity {A} data.sgs.equipment.$(zone)',
        '$data modify storage sanguosha:runtime response.zone set value "$(zone)"',
        f'execute if score {C} sgs_wait matches 1 run return run function sanguosha:response/card',
        'execute unless score @s sgs_cast matches 1.. run return 0',
        'function sanguosha:input/use_owned',
    ])
    put('ui/click_target',[
        'scoreboard players operation #target sgs_ctx = #code sgs_ctx','scoreboard players remove #target sgs_ctx 400',
        'data modify storage sanguosha:ui picked set value {seat:0}',
        'execute store result storage sanguosha:ui picked.seat int 1 run scoreboard players get #target sgs_ctx',
        f'execute if score {C} sgs_wait matches 1 run return run function sanguosha:ui/prompt_target with storage sanguosha:ui picked',
        'scoreboard players operation @s sgs_aim = #target sgs_ctx','scoreboard players set @s sgs_aimttl 200',
        'function sanguosha:ui/open',
    ])
    put('ui/prompt_target',[
        f'execute unless score @s sgs_seat = {C} sgs_need run return 0',
        f'execute if data entity {C} data.sgs.prompt{{prompt_kind:"collateral_target"}} run return run function sanguosha:ui/collateral_target with storage sanguosha:ui picked',
        f'execute if data entity {C} data.sgs.prompt{{prompt_kind:"team_unit"}} run return run function sanguosha:team/choose_unit with storage sanguosha:ui picked',
        f'execute unless data entity {C} data.sgs.prompt{{prompt_kind:"skill_select"}} run return 0',
        'data modify storage sanguosha:ui picked.object set value {seat:0}',
        '$data modify storage sanguosha:ui picked.object.seat set value $(seat)',
        'scoreboard players set #already sgs_ctx 0',
        f'$execute if data entity {C} data.sgs.prompt.target_objects[{{seat:$(seat)}}] run scoreboard players set #already sgs_ctx 1',
        f'$execute if score #already sgs_ctx matches 1 run data remove entity {C} data.sgs.prompt.target_objects[{{seat:$(seat)}}]',
        f'execute if score #already sgs_ctx matches 0 run data modify entity {C} data.sgs.prompt.target_objects append from storage sanguosha:ui picked.object',
        f'data modify entity {C} data.sgs.prompt.targets set value []',
        f'data modify entity {C} data.sgs.prompt.targets append from entity {C} data.sgs.prompt.target_objects[].seat',
        'function sanguosha:system/bump','function sanguosha:ui/open',
    ])
    put('ui/click_option',[
        f'execute unless score @s sgs_seat = {C} sgs_need run return 0',
        'scoreboard players operation #option sgs_ctx = #code sgs_ctx','scoreboard players remove #option sgs_ctx 500',
        'execute store result storage sanguosha:ui picked.index int 1 run scoreboard players get #option sgs_ctx',
        'function sanguosha:ui/option_submit with storage sanguosha:ui picked',
    ])
    put('ui/option_submit',[
        f'$execute unless data entity {A} data.sgs.options[$(index)] run return 0',
        f'$data modify entity {C} data.sgs.chosen_option set from entity {A} data.sgs.options[$(index)]',
        'function sanguosha:prompt/accept',
    ])
    put('ui/click_hero',[
        f'execute unless score @s sgs_seat = {C} sgs_need run return 0',
        'scoreboard players operation #hero sgs_ctx = #code sgs_ctx','scoreboard players remove #hero sgs_ctx 700',
        'execute store result storage sanguosha:ui picked.id int 1 run scoreboard players get #hero sgs_ctx',
        'function sanguosha:ui/hero_submit with storage sanguosha:ui picked',
    ])
    put('ui/hero_submit',[
        f'$execute unless data entity {C} data.sgs.prompt.choices[{{id:$(id)}}] run return 0',
        f'$data modify entity {C} data.sgs.prompt.offered_card set value $(id)',
        'function sanguosha:prompt/accept',
    ])
    put('ui/click_number',[
        f'execute unless score @s sgs_seat = {C} sgs_need run return 0',
        'scoreboard players operation #number sgs_ctx = #code sgs_ctx','scoreboard players remove #number sgs_ctx 800',
        f'execute store result entity {C} data.sgs.prompt.offered_card int 1 run scoreboard players get #number sgs_ctx',
        f'execute if data entity {C} data.sgs.prompt{{prompt_kind:"direction"}} if score #number sgs_ctx matches 1 run scoreboard players set {C} sgs_direction 1',
        f'execute if data entity {C} data.sgs.prompt{{prompt_kind:"direction"}} if score #number sgs_ctx matches 2 run scoreboard players set {C} sgs_direction -1',
        'function sanguosha:prompt/accept',
    ])
    for zone,base in [('top',900),('bottom',1100)]:
        source_zone='bottom' if zone=='top' else 'top'
        put('ui/click_gx_'+zone,[
            f'execute unless score @s sgs_seat = {C} sgs_need run return 0',
            f'execute unless data entity {C} data.sgs.prompt{{prompt_kind:"guanxing"}} run return 0',
            'scoreboard players operation #gx_id sgs_ctx = #code sgs_ctx',f'scoreboard players remove #gx_id sgs_ctx {base}',
            f'data modify storage sanguosha:ui picked set value {{id:0,zone:"{zone}",from:"{source_zone}"}}',
            'execute store result storage sanguosha:ui picked.id int 1 run scoreboard players get #gx_id sgs_ctx',
            'function sanguosha:skill/guanxing_pick with storage sanguosha:ui picked','function sanguosha:ui/open',
        ])
    put('ui/click_skill',[
        f'execute if score {C} sgs_wait matches 1 if score #code sgs_ctx matches 399 if score @s sgs_seat = {C} sgs_need run return run function sanguosha:response/spear',
        f'execute if score {C} sgs_wait matches 1 run return 0',
        'data modify storage sanguosha:runtime frame set value '+js(FRAME),
        'execute store result storage sanguosha:runtime frame.actor int 1 run scoreboard players get @s sgs_seat',
        'execute store result storage sanguosha:runtime frame.source int 1 run scoreboard players get @s sgs_seat',
        *[f'execute if score #code sgs_ctx matches {300+s["id"]} run data modify storage sanguosha:runtime frame.skill set value "{key}"' for key,s in SKILLS.items() if key in active],
        'execute if score #code sgs_ctx matches 399 run data modify storage sanguosha:runtime frame.skill set value "spear"',
        'execute if score #code sgs_ctx matches 398 run data modify storage sanguosha:runtime frame.skill set value "halberd"',
        'function sanguosha:skill/activate with storage sanguosha:runtime frame',
        f'execute if score {C} sgs_wait matches 0 unless data entity {C} data.sgs.queue[0] run function sanguosha:ui/open',
    ])
    put('ui/play_selected',[
        'data modify storage sanguosha:input dropped set value {id:0}',
        'execute store result storage sanguosha:input dropped.id int 1 run scoreboard players get @s sgs_selected',
        'function sanguosha:input/play with storage sanguosha:input dropped',
        'function sanguosha:input/sync',
    ])
    put('ui/discard_selected',[
        'data modify storage sanguosha:input dropped set value {id:0}',
        'execute store result storage sanguosha:input dropped.id int 1 run scoreboard players get @s sgs_selected',
        'function sanguosha:input/discard with storage sanguosha:input dropped',
        'function sanguosha:input/sync',
    ])
    put('ui/end_turn',[
        f'execute unless score @s sgs_seat = {C} sgs_turn run return run '+msg('还没轮到你，不能结束其他人的回合。','red'),
        f'execute unless score {C} sgs_phase matches 4 run return run '+msg('只有自己的出牌阶段才能结束出牌。','red'),
        f'execute if score {C} sgs_wait matches 1 run return run '+msg('请先完成当前的响应或选择。','red'),
        f'execute if data entity {C} data.sgs.queue[0] run return 0',
        'dialog clear @s',
        'data modify storage sanguosha:runtime frame set value '+js(FRAME),
        'execute store result storage sanguosha:runtime frame.actor int 1 run scoreboard players get @s sgs_seat',
        'data modify storage sanguosha:runtime frame.fn set value "sanguosha:turn/discard"','function sanguosha:queue/copy',
        'function sanguosha:system/bump',
    ])
    put('ui/pass',[
        f'execute if data entity {C} data.sgs.prompt{{prompt_kind:"fire_show"}} run return 0',
        'function sanguosha:prompt/pass','function sanguosha:input/sync',
    ])
    put('ui/confirm',[
        f'data modify storage sanguosha:runtime frame set from entity {C} data.sgs.prompt',
        'function sanguosha:queue/context with storage sanguosha:runtime frame',
        'execute if data storage sanguosha:runtime frame{prompt_kind:"skill_select"} run function sanguosha:skill/validate',
        'execute if data storage sanguosha:runtime frame{prompt_kind:"skill_select"} unless score #selection_ok sgs_ctx matches 1 run return run function sanguosha:ui/open',
        'function sanguosha:prompt/accept','function sanguosha:input/sync',
    ])
    put('ui/cancel_selection',[
        'scoreboard players set @s sgs_cast 0','scoreboard players set @s sgs_aim 0',
        f'data remove entity {A} data.sgs.pending',
        'function sanguosha:input/sync','function sanguosha:ui/open',
    ])
    put('ui/collateral_target',[
        f'data modify storage sanguosha:runtime frame set from entity {C} data.sgs.prompt',
        'function sanguosha:queue/context with storage sanguosha:runtime frame',
        f'tag {A} remove sgs.actor',f'tag {T} add sgs.actor',f'tag {T} remove sgs.target',
        f'$execute as {B} if score @s sgs_alive matches 1 if score @s sgs_seat matches $(seat) run tag @s add sgs.target',
        'scoreboard players set #legal sgs_ctx 1','function sanguosha:rules/other',
        'function sanguosha:rules/distance','function sanguosha:rules/range',
        'execute if score #distance sgs_ctx > #range sgs_ctx run scoreboard players set #legal sgs_ctx 0',
        f'execute if score {T} sgs_hero matches 11 unless data entity {T} data.sgs.hand[0] run scoreboard players set #legal sgs_ctx 0',
        'execute unless score #legal sgs_ctx matches 1 run return run '+msg('第二目标必须是持刀者攻击范围内可被杀的另一名角色。','red'),
        f'$data modify entity {C} data.sgs.prompt.offered_card set value $(seat)',
        'function sanguosha:prompt/accept',
    ])


if __name__=='__main__':build()
