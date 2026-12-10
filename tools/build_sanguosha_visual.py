"""稳定复用的四／八人桌面，以及右键公开牌与本人武将技能入口。"""
import math
from sanguosha_codegen import *
from sanguosha_catalog import CARDS,HEROES,SKILLS,deck
from build_sanguosha_ui import ACTIVE_SKILLS
from build_love_letter_visual import turn


I='@e[type=minecraft:marker,tag=sgs.inspect_target,limit=1]'
E='@e[tag=sgs.draw_entity,limit=1]'
SEATS={4:[(0,-.83,0),(.83,0,-90),(0,.83,180),(-.83,0,90)],
       8:[(-.60,-1.52,0),(.60,-1.52,0),(1.52,-.60,-90),(1.52,.60,-90),(.60,1.52,180),(-.60,1.52,180),(-1.52,.60,90),(-1.52,-.60,90)]}
SLOTS=[('hero',0,-.30,0),('role',1,0,0),('health',2,.30,0),
       ('weapon',3,-.33,.33),('armor',4,-.11,.33),('offhorse',5,.11,.33),('defhorse',6,.33,.33),
       *[('judge',7+i,(i-1)*.13,.62) for i in range(3)],('last',10,.52,.03),('last_material',11,.565,.03)]


def inspection_images():
    """Compose the image and wrapped description on the same 9px text rows."""
    manifest=json.loads((RP/'.source/sanguosha/glyph_manifest.json').read_text(encoding='utf8'))['inspection']
    entries={f'cards/{key}':(c['name']+'\n\n'+c['description'],'yellow') for key,c in CARDS.items()}
    entries.update({f'public/{c["id"]:03}':(c['label']+'\n\n'+c['description'],'white') for c in deck()})
    kingdoms={'wei':'魏','shu':'蜀','wu':'吴','qun':'群'}
    entries.update({'heroes/'+h['key']:(h['name']+'\n阵营：'+kingdoms[h['kingdom']]+'势力\n基础体力：'+str(h['hp'])+'\n\n下方列出全部技能。自己的主动技能文字可直接点击发动。','gold') for h in HEROES})
    for role,name,description in (
        ('unknown','未公开身份','身份尚未公开。其他玩家阵亡后才会亮出身份。'),
        ('lord','主公','与忠臣一起消灭所有反贼和内奸。主公阵亡通常使反贼获胜。'),
        ('loyalist','忠臣','保护主公，消灭反贼和内奸。'),
        ('rebel','反贼','消灭主公即可获胜；内奸独自与主公决胜的特殊情形除外。'),
        ('renegade','内奸','先消灭除主公以外所有人，再击杀主公，成为唯一存活者。'),
    ):entries['roles/'+role]=(name+'\n\n'+description,'gold')
    for team,name in (('red','红队'),('blue','蓝队')):
        for suffix,label in (('','队员'),('_commander','主帅'),('_vanguard','先锋')):
            entries['roles/'+team+suffix]=(name+' · '+label+'\n\n团战：红蓝两队身份公开。六人局主帅阵亡即本队失败；其他团战消灭对方全队获胜。','gold')
    for maximum in range(3,6):
        for hp in range(maximum+1):
            entries[f'health/{maximum}_{hp}']=(f'体力 {hp}／{maximum}\n\n降到0或以下时进入濒死，依次询问救援；无人救回才会阵亡。弃牌阶段的手牌上限通常为当前体力。','green')
    entries['back']=('三国杀 · 牌背','gold')
    for model,(description,color) in entries.items():
        lines=[]
        for paragraph in description.split('\n'):
            if paragraph:
                lines.extend(paragraph[start:start+INSPECT_TEXT_COLUMNS] for start in range(0,len(paragraph),INSPECT_TEXT_COLUMNS))
            else:lines.append('')
        hero=next((h for h in HEROES if model=='heroes/'+h['key']),None)
        skill_lines={}
        if hero:
            for skill in hero['skills']:
                lines.append('')
                label='【'+skill['name']+'】'
                paragraph=label+' '+skill['description']
                for start in range(0,len(paragraph),INSPECT_TEXT_COLUMNS):
                    skill_lines[len(lines)]=(skill,start,len(label))
                    lines.append(paragraph[start:start+INSPECT_TEXT_COLUMNS])
        extra=[];clicks={}
        for strip in range(max(16,len(lines))):
            if strip:extra.append({'text':'\n'})
            if strip<16:
                extra.append({'text':manifest['fragments'][model][strip],'font':'card:sanguosha/inspect','color':'white','shadow_color':0})
            else:extra.append({'text':manifest['blank'],'font':'card:sanguosha/inspect'})
            # PlainMessageHandler centers every line independently. Keep the
            # entire row at a constant width, including rows without text, so
            # all sixteen image strips have exactly the same left edge.
            line=lines[strip] if strip<len(lines) else ''
            if strip in skill_lines:
                skill,start,label_length=skill_lines[strip]
                length=max(0,label_length-start)
                component={'text':line[:length],'font':'card:sanguosha/inspect_text','color':'light_purple','bold':False,
                           'extra':[{'text':line[length:],'color':'gray'}]}
                clicks.setdefault(skill['key'],[]).append(len(extra))
                extra.append(component)
                extra.append({'text':chr(INSPECT_PADDING_BASE+INSPECT_TEXT_COLUMNS-len(line)),
                              'font':'card:sanguosha/inspect_text','bold':False})
            else:
                extra.append(description_component(line+chr(INSPECT_PADDING_BASE+INSPECT_TEXT_COLUMNS-len(line)),
                              color,font='card:sanguosha/inspect_text',bold=False))
        put('inspect/images/'+model,'data modify storage sanguosha:ui dialog.body append value '+js({'type':'minecraft:plain_message','width':INSPECT_PANEL_WIDTH,'contents':{'text':'','extra':extra}}))
        if hero:
            own=[]
            for skill in hero['skills']:
                key=skill['key']
                if key not in ACTIVE_SKILLS or key in ('huangtian','zhiba'):continue
                code=300+SKILLS[key]['id']
                own += [f'data modify entity {A} data.sgs.allowed append value {{code:{code}}}',
                        'scoreboard players operation #ui_code sgs_ctx = #ui_base sgs_ctx',
                        f'scoreboard players add #ui_code sgs_ctx {code}',
                        'execute store result storage sanguosha:ui skill_command.command int 1 run scoreboard players get #ui_code sgs_ctx',
                        f'function sanguosha:inspect/skill_click/{hero["key"]}_{key} with storage sanguosha:ui skill_command']
                commands=[]
                for index in clicks[key]:
                    path=f'dialog.body[-1].contents.extra[{index}]'
                    commands += ['$data modify storage sanguosha:ui '+path+'.click_event set value '+js({'action':'run_command','command':'trigger sgs_ui set $(command)'}),
                                 'data modify storage sanguosha:ui '+path+'.hover_event set value '+js({'action':'show_text','value':{'text':'点击发动；时机和费用在提交时复验。','color':'yellow'}})]
                put('inspect/skill_click/'+hero['key']+'_'+key,commands)
            put('inspect/own_skills/'+hero['key'],own or ['return 0'])


def card_slots(capacity):
    return [(slot,index,x,(.30 if 3<=index<=6 else .52 if 7<=index<=9 else z) if capacity==4 else z)
            for slot,index,x,z in SLOTS]


def card_scale(capacity,slot):
    if slot in ('last','last_material'):return .25 if capacity==8 else .21
    if slot=='judge':return .18 if capacity==8 else .16
    if slot in ('weapon','armor','offhorse','defhorse'):return .26 if capacity==8 else .23
    return .34 if capacity==8 else .30


def build():
    inspection_images()
    for key in ('sgs_vid','sgs_vslot','sgs_vseat'):OBJECTIVES.append(key) if key not in OBJECTIVES else None
    put('visual/load',[
        *[f'scoreboard objectives add {key} dummy' for key in ('sgs_vid','sgs_vslot','sgs_vseat')],
    ])
    put('visual/clear',[
        'scoreboard players operation #vis_table sgs_ctx = @s ct_id',
        'execute as @e[tag=sgs.visual] if score @s ct_id = #vis_table sgs_ctx run kill @s',
    ])
    put('visual/refresh',[
        f'scoreboard players operation #vis_table sgs_ctx = {C} ct_id',
        f'execute as {C} at @s if score @s ct_capacity matches 4 run function sanguosha:visual/c4',
        f'execute as {C} at @s if score @s ct_capacity matches 8 run function sanguosha:visual/c8',
        f'execute store result storage sanguosha:visual count int 1 run data get entity {C} data.sgs.deck',
        'function sanguosha:visual/deck_text with storage sanguosha:visual',
    ])
    put('visual/lobby',[
        'execute unless score @s ct_game matches 24 run return 0',
        'execute unless score @s ct_state matches 0 run return 0',
        'scoreboard players operation #vis_table sgs_ctx = @s ct_id',
        *[f'execute if score @s ct_capacity matches {cap} at @s run function sanguosha:visual/base_{cap}' for cap in SEATS],
    ])
    for cap,seats in SEATS.items():
        lines=[f'function sanguosha:visual/static_{cap}']
        for seat,(x,z,yaw) in enumerate(seats,1):
            first=seat*20
            lines += ['scoreboard players set #vis_seat_present sgs_ctx 0',
                      f'execute as {B} if score @s sgs_seat matches {seat} run scoreboard players set #vis_seat_present sgs_ctx 1',
                      f'execute if score #vis_seat_present sgs_ctx matches 0 run function sanguosha:visual/clear_seat {{first:{first},last:{first+19},caption:{first+1010}}}',
                      f'execute if score #vis_seat_present sgs_ctx matches 1 run function sanguosha:visual/c{cap}/seat_{seat}']
            cards=[]
            for slot,index,lx,lz in card_slots(cap):
                dx,dz=turn(lx,lz,yaw);px,pz=x+dx,z+dz
                vid=seat*20+index
                # Layout turn() rotates by +yaw; fixed DisplayRenderer rotates
                # entity yaw by -yaw. Negate it so every top edge faces inward.
                cards += [f'function sanguosha:visual/ensure {{id:{vid},x:{px:.5f},z:{pz:.5f},yaw:{-yaw},seat:{seat},slot:{index},scale:{card_scale(cap,slot)},width:{card_scale(cap,slot)*.625:.5f}}}',
                          f'function sanguosha:visual/update {{id:{vid},seat:{seat},slot:"{slot}",index:{max(0,index-7)}}}']
            put(f'visual/c{cap}/seat_{seat}',cards)
        put(f'visual/c{cap}',lines)
        put(f'visual/base_{cap}',[
            'tag @e[tag=sgs.draw_entity] remove sgs.draw_entity',
            'execute as @e[type=minecraft:item_display,tag=sgs.visual,scores={sgs_vid=1}] if score @s ct_id = #vis_table sgs_ctx run tag @s add sgs.draw_entity',
            f'execute unless entity {E} positioned ~ ~1.025 ~ summon minecraft:item_display run function sanguosha:visual/init_static {{id:1,model:"board_{cap}",scale:{3 if cap==4 else 4}}}',
            f'data modify entity {E} transformation.scale set value [{3 if cap==4 else 4}f,{3 if cap==4 else 4}f,{3 if cap==4 else 4}f]',
            'tag @e[tag=sgs.draw_entity] remove sgs.draw_entity',
            'execute as @e[type=minecraft:item_display,tag=sgs.visual,scores={sgs_vid=2}] if score @s ct_id = #vis_table sgs_ctx run tag @s add sgs.draw_entity',
            f'execute unless entity {E} positioned ~ ~1.06 ~ summon minecraft:item_display run function sanguosha:visual/init_static {{id:2,model:"box",scale:0.40}}',
        ])
        put(f'visual/static_{cap}',[
            f'function sanguosha:visual/base_{cap}',
            'tag @e[tag=sgs.draw_entity] remove sgs.draw_entity',
            'execute as @e[type=minecraft:text_display,tag=sgs.visual,scores={sgs_vid=3}] if score @s ct_id = #vis_table sgs_ctx run tag @s add sgs.draw_entity',
            f'execute unless entity {E} positioned ~ ~1.28 ~ summon minecraft:text_display run function sanguosha:visual/init_count',
        ])
    put('visual/clear_seat',[
        # Also removes entities left by the old all-seats layout on /reload.
        '$execute as @e[tag=sgs.visual,scores={sgs_vid=$(first)..$(last)}] if score @s ct_id = #vis_table sgs_ctx run kill @s',
        '$execute as @e[tag=sgs.visual,scores={sgs_vid=$(caption)}] if score @s ct_id = #vis_table sgs_ctx run kill @s',
    ])
    put('visual/init_static',[
        'tag @s add sgs.visual','tag @s add sgs.draw_entity','scoreboard players operation @s ct_id = #vis_table sgs_ctx',
        '$scoreboard players set @s sgs_vid $(id)',
        '$data merge entity @s {item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"card:sanguosha/$(model)"}},item_display:"none",brightness:{block:15,sky:15},view_range:1f,shadow_radius:0f,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[$(scale)f,$(scale)f,$(scale)f]}}',
        'execute if score @s sgs_vid matches 2 run data modify entity @s transformation.translation[1] set value 0.2f',
    ])
    put('visual/init_count',[
        'tag @s add sgs.visual','scoreboard players operation @s ct_id = #vis_table sgs_ctx','scoreboard players set @s sgs_vid 3',
        'data merge entity @s {billboard:"vertical",background:0,shadow:1b,line_width:160,brightness:{block:15,sky:15},view_range:1f,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[0.2f,0.2f,0.2f]}}',
    ])
    put('visual/deck_text',[
        '$execute as @e[type=minecraft:text_display,tag=sgs.visual,scores={sgs_vid=3}] if score @s ct_id = #vis_table sgs_ctx run data modify entity @s text set value {text:"余牌 $(count)",color:"gold",bold:true}',
    ])
    put('visual/ensure',[
        'tag @e[tag=sgs.draw_entity] remove sgs.draw_entity',
        '$execute as @e[type=minecraft:item_display,tag=sgs.visual,scores={sgs_vid=$(id)}] if score @s ct_id = #vis_table sgs_ctx run tag @s add sgs.draw_entity',
        f'$execute unless entity {E} positioned ~$(x) ~1.065 ~$(z) summon minecraft:item_display run function sanguosha:visual/init_card {{id:$(id),yaw:$(yaw),seat:$(seat),slot:$(slot),scale:$(scale)}}',
        f'$execute as {E} at @s run function sanguosha:visual/card_pose {{yaw:$(yaw),scale:$(scale)}}',
        'scoreboard players set #interaction_found sgs_ctx 0',
        '$execute as @e[type=minecraft:interaction,tag=sgs.visual,scores={sgs_vid=$(id)}] if score @s ct_id = #vis_table sgs_ctx run scoreboard players set #interaction_found sgs_ctx 1',
        '$execute if score #interaction_found sgs_ctx matches 0 positioned ~$(x) ~1.035 ~$(z) summon minecraft:interaction run function sanguosha:visual/init_hit {id:$(id),seat:$(seat),slot:$(slot),width:$(width)}',
        '$execute if predicate {condition:"minecraft:value_check",value:$(slot),range:10} run function sanguosha:visual/ensure_last_caption {id:$(id),x:$(x),z:$(z)}',
    ])
    put('visual/init_card',[
        'tag @s add sgs.visual','tag @s add sgs.draw_entity',
        'scoreboard players operation @s ct_id = #vis_table sgs_ctx',
        '$scoreboard players set @s sgs_vid $(id)','$scoreboard players set @s sgs_vseat $(seat)','$scoreboard players set @s sgs_vslot $(slot)',
        '$function sanguosha:visual/card_pose {yaw:$(yaw),scale:$(scale)}',
    ])
    put('visual/card_pose',[
        '$tp @s ~ ~ ~ $(yaw) 0',
        # ItemDisplayRenderer adds its own 180deg Y rotation; undo it before
        # laying the north/front face on the table, like the poker models.
        '$data merge entity @s {item_display:"none",brightness:{block:15,sky:15},shadow_radius:0f,view_range:1f,transformation:{translation:[0f,0f,0f],left_rotation:[0.7071068f,0f,0f,0.7071068f],right_rotation:[0f,1f,0f,0f],scale:[$(scale)f,$(scale)f,$(scale)f]}}',
    ])
    put('visual/init_hit',[
        'tag @s add sgs.visual','tag @s add sgs.hit',
        'scoreboard players operation @s ct_id = #vis_table sgs_ctx','$scoreboard players set @s sgs_vid $(id)',
        '$data merge entity @s {width:$(width)f,height:0.07f,response:1b,data:{hit:{table:0,seat:0,slot:0}}}',
        'execute store result entity @s data.hit.table int 1 run scoreboard players get #vis_table sgs_ctx',
        '$data modify entity @s data.hit.seat set value $(seat)','$data modify entity @s data.hit.slot set value $(slot)',
    ])
    put('visual/update',[
        f'tag {I} remove sgs.inspect_target',
        f'$execute as {B} if score @s sgs_seat matches $(seat) run tag @s add sgs.inspect_target',
        f'data remove entity {E} item',
        f'execute unless entity {I} run return 0',
        'data modify storage sanguosha:visual model set value "back"',
        f'execute if data storage sanguosha:visual unused run data remove storage sanguosha:visual unused',
        '$function sanguosha:visual/slot_$(slot) with storage sanguosha:visual update',
    ])
    # update() gets public slot/index from a second stable macro argument record.
    path=ROOT/'function/visual/update.mcfunction'
    body=path.read_text(encoding='utf8').replace('$function sanguosha:visual/slot_$(slot) with storage sanguosha:visual update',
        '$data modify storage sanguosha:visual update set value {index:$(index)}\n$function sanguosha:visual/slot_$(slot) with storage sanguosha:visual update')
    put('visual/update',body)
    put('visual/slot_hero',[
        f'execute unless data entity {I} data.sgs.hero.key run return 0',
        # ensure() restores the seat's normal pose first, so redraws never
        # accumulate rotation. Targeting reads the resulting actual entity yaw.
        f'execute if score {I} sgs_chain matches 1 as {E} at @s run tp @s ~ ~ ~ ~90 0',
        f'scoreboard players operation #hero_hit_vid sgs_ctx = {E} sgs_vid',
        f'execute as @e[type=minecraft:interaction,tag=sgs.visual] if score @s ct_id = #vis_table sgs_ctx if score @s sgs_vid = #hero_hit_vid sgs_ctx store result entity @s width float 0.0001 run data get entity {E} transformation.scale[0] 6250',
        f'execute if score {I} sgs_chain matches 1 as @e[type=minecraft:interaction,tag=sgs.visual] if score @s ct_id = #vis_table sgs_ctx if score @s sgs_vid = #hero_hit_vid sgs_ctx store result entity @s width float 0.0001 run data get entity {E} transformation.scale[0] 10000',
        f'data modify storage sanguosha:visual model set from entity {I} data.sgs.hero.key',
        'function sanguosha:visual/hero_model with storage sanguosha:visual',
    ])
    put('visual/hero_model',f'$data modify entity {E} item set value {{id:"minecraft:paper",count:1,components:{{"minecraft:item_model":"card:sanguosha/heroes/$(model)"}}}}')
    put('visual/slot_role',[
        'data modify storage sanguosha:visual model set value "roles/unknown"',
        *[f'execute if score {I} sgs_role matches {role} if score {I} sgs_alive matches 0 run data modify storage sanguosha:visual model set value "roles/{key}"' for role,key in ((1,'lord'),(2,'loyalist'),(3,'rebel'),(4,'renegade'))],
        *[f'execute if score {C} sgs_state matches 3 if score {I} sgs_role matches {role} run data modify storage sanguosha:visual model set value "roles/{key}"' for role,key in ((1,'lord'),(2,'loyalist'),(3,'rebel'),(4,'renegade'))],
        f'execute if score {I} sgs_role matches 1 run data modify storage sanguosha:visual model set value "roles/lord"',
        *[f'execute if score {C} sgs_mode matches 1 if score {I} sgs_team matches {team} run data modify storage sanguosha:visual model set value "roles/{key}"' for team,key in ((1,'red'),(2,'blue'))],
        *[f'execute if score {C} sgs_mode matches 1 if score {C} sgs_count matches 6 if score {I} sgs_team matches {team} if score {I} sgs_leader matches {leader} run data modify storage sanguosha:visual model set value "roles/{key}_{suffix}"' for team,key in ((1,'red'),(2,'blue')) for leader,suffix in ((1,'commander'),(0,'vanguard'))],
        'function sanguosha:visual/model with storage sanguosha:visual',
    ])
    put('visual/model',f'$data modify entity {E} item set value {{id:"minecraft:paper",count:1,components:{{"minecraft:item_model":"card:sanguosha/$(model)"}}}}')
    put('visual/slot_health',[
        f'execute unless score {I} sgs_chosen matches 1 run return 0',
        f'execute store result storage sanguosha:visual health.maximum int 1 run scoreboard players get {I} sgs_maxhp',
        f'execute store result score #shown_hp sgs_ctx run scoreboard players get {I} sgs_hp',
        'execute if score #shown_hp sgs_ctx matches ..0 run scoreboard players set #shown_hp sgs_ctx 0',
        'execute store result storage sanguosha:visual health.hp int 1 run scoreboard players get #shown_hp sgs_ctx',
        'function sanguosha:visual/health_model with storage sanguosha:visual health',
    ])
    put('visual/health_model',f'$data modify entity {E} item set value {{id:"minecraft:paper",count:1,components:{{"minecraft:item_model":"card:sanguosha/health/$(maximum)_$(hp)"}}}}')
    for slot in ('weapon','armor','offhorse','defhorse'):
        put('visual/slot_'+slot,[
            f'execute unless data entity {I} data.sgs.equipment.{slot}.id run return 0',
            f'data modify storage sanguosha:visual physical set from entity {I} data.sgs.equipment.{slot}',
            'function sanguosha:visual/physical with storage sanguosha:visual physical',
        ])
    put('visual/slot_judge',[
        f'$execute unless data entity {I} data.sgs.judges[$(index)] run return 0',
        f'$data modify storage sanguosha:visual physical set from entity {I} data.sgs.judges[$(index)]',
        'function sanguosha:visual/physical with storage sanguosha:visual physical',
    ])
    put('visual/ensure_last_caption',[
        '$scoreboard players set #caption_id sgs_ctx $(id)','scoreboard players add #caption_id sgs_ctx 1000',
        'scoreboard players set #caption_found sgs_ctx 0',
        'execute as @e[type=minecraft:text_display,tag=sgs.visual] if score @s ct_id = #vis_table sgs_ctx if score @s sgs_vid = #caption_id sgs_ctx run scoreboard players set #caption_found sgs_ctx 1',
        '$execute if score #caption_found sgs_ctx matches 0 positioned ~$(x) ~1.24 ~$(z) summon minecraft:text_display run function sanguosha:visual/init_last_caption',
    ])
    put('visual/init_last_caption',[
        'tag @s add sgs.visual','scoreboard players operation @s ct_id = #vis_table sgs_ctx',
        'scoreboard players operation @s sgs_vid = #caption_id sgs_ctx',
        'data merge entity @s {billboard:"vertical",text:{text:""},background:0,shadow:1b,line_width:180,brightness:{block:15,sky:15},view_range:1f,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[0.11f,0.11f,0.11f]}}',
    ])
    put('visual/slot_last',[
        f'scoreboard players operation #caption_id sgs_ctx = {E} sgs_vid','scoreboard players add #caption_id sgs_ctx 1000',
        'data modify storage sanguosha:visual last_caption set value {text:"",font:"card:sanguosha/hud",color:"yellow"}',
        f'execute if data entity {I} data.sgs.last_play.public_label run data modify storage sanguosha:visual last_caption.text set from entity {I} data.sgs.last_play.public_label',
        'execute as @e[type=minecraft:text_display,tag=sgs.visual] if score @s ct_id = #vis_table sgs_ctx if score @s sgs_vid = #caption_id sgs_ctx run data modify entity @s text set from storage sanguosha:visual last_caption',
        f'execute unless data entity {I} data.sgs.last_play run return 0',
        f'execute if data entity {I} data.sgs.last_play.cards[0] run data modify storage sanguosha:visual physical set from entity {I} data.sgs.last_play.cards[0]',
        f'execute if data entity {I} data.sgs.last_play.cards[0] run return run function sanguosha:visual/physical with storage sanguosha:visual physical',
        f'data modify storage sanguosha:visual model set from entity {I} data.sgs.last_play.key',
        'function sanguosha:visual/last_virtual with storage sanguosha:visual',
    ])
    put('visual/last_virtual',f'$data modify entity {E} item set value {{id:"minecraft:paper",count:1,components:{{"minecraft:item_model":"card:sanguosha/cards/$(model)"}}}}')
    put('visual/slot_last_material',[
        f'execute unless data entity {I} data.sgs.last_play.cards[1] run return 0',
        f'data modify storage sanguosha:visual physical set from entity {I} data.sgs.last_play.cards[1]',
        f'data modify entity {E} transformation.translation[1] set value 0.006f',
        'function sanguosha:visual/physical with storage sanguosha:visual physical',
    ])
    put('visual/physical','$function sanguosha:visual/physical_$(id)')
    for i in range(1,161):put('visual/physical_'+str(i),f'data modify entity {E} item set value {{id:"minecraft:paper",count:1,components:{{"minecraft:item_model":"card:sanguosha/public/{i:03}"}}}}')
    put('visual/click',[
        'data modify storage sanguosha:visual hit set from entity @s data.hit',
        'execute on target if entity @s[type=minecraft:player] run function sanguosha:inspect/open with storage sanguosha:visual hit',
        'data remove entity @s interaction',
    ])
    put('inspect/open',[
        'function sanguosha:input/context','execute unless score #input_ok sgs_ctx matches 1 run return 0',
        '$execute unless score @s sgs_table matches $(table) run return 0',
        f'tag {I} remove sgs.inspect_target',
        f'$execute as {B} if score @s sgs_seat matches $(seat) run tag @s add sgs.inspect_target',
        f'execute unless entity {I} run return 0',
        'function sanguosha:ui/nonce',
        'data remove storage sanguosha:visual inspection',
        '$scoreboard players set #inspect_slot sgs_ctx $(slot)',
        'execute if score #inspect_slot sgs_ctx matches 0 run return run function sanguosha:inspect/hero',
        'execute if score #inspect_slot sgs_ctx matches 1 run return run function sanguosha:inspect/role',
        'execute if score #inspect_slot sgs_ctx matches 2 run return run function sanguosha:inspect/health',
        'execute if score #inspect_slot sgs_ctx matches 10..11 run return run function sanguosha:inspect/last',
        *[f'execute if score #inspect_slot sgs_ctx matches {i+3} run data modify storage sanguosha:visual inspection set from entity {I} data.sgs.equipment.{slot}' for i,slot in enumerate(('weapon','armor','offhorse','defhorse'))],
        *[f'execute if score #inspect_slot sgs_ctx matches {i+7} run data modify storage sanguosha:visual inspection set from entity {I} data.sgs.judges[{i}]' for i in range(3)],
        'function sanguosha:inspect/card with storage sanguosha:visual inspection',
    ])
    put('inspect/image',[
        '$function sanguosha:inspect/images/$(model)',
    ])
    put('inspect/hero',[
        f'execute unless data entity {I} data.sgs.hero.key run return 0',
        f'data modify storage sanguosha:visual hero set from entity {I} data.sgs.hero',
        'function sanguosha:inspect/hero_image with storage sanguosha:visual hero',
        f'execute if score @s sgs_seat = {I} sgs_seat run function sanguosha:inspect/own_skills with storage sanguosha:visual hero',
        f'execute if score @s sgs_seat = {I} sgs_seat if data entity {A} data.sgs.equipment.weapon{{key:"spear"}} run '+button_for_inspect('发动丈八蛇矛',399),
        f'execute if score @s sgs_seat = {I} sgs_seat if data entity {A} data.sgs.equipment.weapon{{key:"halberd"}} run '+button_for_inspect('方天画戟 · 额外目标',398),
        f'execute if score @s sgs_seat = {I} sgs_seat run '+button_for_inspect('打开完整手牌',19),
        f'execute if score @s sgs_seat = {I} sgs_seat run '+button_for_inspect('结束出牌阶段',12),
        'function sanguosha:ui/show with storage sanguosha:ui dialog',
    ])
    put('inspect/hero_image',[
        '$function sanguosha:inspect/image '+js({'model':'heroes/$(key)'}),
    ])
    put('inspect/own_skills','$function sanguosha:inspect/own_skills/$(key)')
    put('inspect/last',[
        f'execute unless data entity {I} data.sgs.last_play run return 0',
        f'data modify storage sanguosha:visual last set from entity {I} data.sgs.last_play',
        'function sanguosha:inspect/last_image with storage sanguosha:visual last',
        'function sanguosha:ui/show with storage sanguosha:ui dialog',
    ])
    put('inspect/last_image',[
        '$function sanguosha:ui/text {text:{text:"最近出牌：$(public_label)",color:"yellow"}}',
        '$function sanguosha:inspect/image {model:"cards/$(key)"}',
    ])
    put('inspect/readonly_skills',[
        f'data modify storage sanguosha:ui readonly set from entity {I} data.sgs.hero.skills',
        'function sanguosha:inspect/readonly_loop',
    ])
    put('inspect/readonly_loop',[
        'execute unless data storage sanguosha:ui readonly[0] run return 0',
        'data modify storage sanguosha:ui readonly_skill set from storage sanguosha:ui readonly[0]',
        'data remove storage sanguosha:ui readonly[0]','function sanguosha:inspect/readonly_text with storage sanguosha:ui readonly_skill',
        'function sanguosha:inspect/readonly_loop',
    ])
    put('inspect/readonly_text','$function sanguosha:ui/text {text:{text:"【$(name)】$(description)",color:"gray"}}')
    put('inspect/card',[
        '$function sanguosha:inspect/physical_$(id)',
        'function sanguosha:ui/show with storage sanguosha:ui dialog',
    ])
    from sanguosha_catalog import deck
    for card in deck():put('inspect/physical_'+str(card['id']),'function sanguosha:inspect/image '+js({'model':f'public/{card["id"]:03}','description':{'text':card['label']+'\n\n'+card['description'],'color':'white'}}))
    put('inspect/role',[
        'data modify storage sanguosha:visual role set value {model:"roles/unknown",description:{text:"身份尚未公开。其他玩家阵亡后才会亮出身份。",color:"gray"}}',
        'scoreboard players set #show_role sgs_ctx 0',
        f'execute if score @s sgs_seat = {I} sgs_seat run scoreboard players set #show_role sgs_ctx 1',
        f'execute if score {I} sgs_role matches 1 run scoreboard players set #show_role sgs_ctx 1',
        f'execute if score {I} sgs_alive matches 0 run scoreboard players set #show_role sgs_ctx 1',
        f'execute if score {C} sgs_state matches 3 run scoreboard players set #show_role sgs_ctx 1',
        *[f'execute if score #show_role sgs_ctx matches 1 if score {I} sgs_role matches {n} run data modify storage sanguosha:visual role set value '+js({'model':'roles/'+key,'description':{'text':name+'\n\n'+desc,'color':color}}) for n,key,name,color,desc in [
            (1,'lord','主公','gold','与忠臣一起消灭所有反贼和内奸。主公阵亡通常使反贼获胜。'),
            (2,'loyalist','忠臣','yellow','保护主公，消灭所有反贼和内奸。'),
            (3,'rebel','反贼','red','消灭主公即可获胜；内奸独自与主公决胜的特殊情形除外。'),
            (4,'renegade','内奸','light_purple','先消灭除主公以外所有人，再击杀主公，成为唯一存活者。')]],
        f'execute if score {C} sgs_mode matches 1 run data modify storage sanguosha:visual role.description set value {{text:"团战：红蓝两队身份公开。六人局主帅阵亡即本队失败；其他团战消灭对方全队获胜。",color:"gold"}}',
        *[f'execute if score {C} sgs_mode matches 1 if score {I} sgs_team matches {n} run data modify storage sanguosha:visual role.model set value "roles/{key}"' for n,key in ((1,'red'),(2,'blue'))],
        'function sanguosha:inspect/image with storage sanguosha:visual role','function sanguosha:ui/show with storage sanguosha:ui dialog',
    ])
    put('inspect/health',[
        f'execute store result storage sanguosha:visual health.maximum int 1 run scoreboard players get {I} sgs_maxhp',
        f'execute store result score #shown_hp sgs_ctx run scoreboard players get {I} sgs_hp',
        'execute if score #shown_hp sgs_ctx matches ..0 run scoreboard players set #shown_hp sgs_ctx 0',
        'execute store result storage sanguosha:visual health.hp int 1 run scoreboard players get #shown_hp sgs_ctx',
        'function sanguosha:inspect/health_image with storage sanguosha:visual health',
        'function sanguosha:ui/show with storage sanguosha:ui dialog',
    ])
    put('inspect/health_image','$function sanguosha:inspect/image '+js({'model':'health/$(maximum)_$(hp)','description':{'text':'体力 $(hp)／$(maximum)\n\n降到0或以下时进入濒死，依次询问救援；无人救回才会阵亡。弃牌阶段的手牌上限通常为当前体力。','color':'green'}}))


def button_for_inspect(label,code):
    return 'function sanguosha:ui/button '+js({'label':{'text':label,'color':'yellow'},'code':code})


if __name__=='__main__':build()
