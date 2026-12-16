"""Public rich chat, explicit trick responses and empty-hand turn hints."""
from sanguosha_codegen import *
from sanguosha_catalog import CARDS,SKILLS,SUIT_CHARS,SUIT_NAMES,RANKS,deck
from build_sanguosha_experience import edit,append
from build_sanguosha_ui import button
from build_sanguosha_cards import prompt


def rich(name,description,color='yellow'):
    return {'text':name,'color':color,'hover_event':{'action':'show_text','value':description_component(description)}}


def card_messages():
    messages={'cards':{},'types':{},'skills':{},'suits':{},'judgments':{}}
    for card in deck():
        component=rich(card['name'],card['label']+'\n'+card['description'])
        component['extra']=[{'text':'（'+SUIT_CHARS[card['suit']]+RANKS[card['rank']]+'）','color':'red' if card['red'] else 'dark_gray'}]
        messages['cards']['c'+str(card['id'])]=component
    for card in CARDS.values():messages['types']['t'+str(card['kind'])]=rich(card['name'],card['description'])
    for key,skill in SKILLS.items():messages['skills'][key]=rich('【'+skill['name']+'】',skill['description'],'light_purple')
    for key in ('indulgence','supply_shortage','lightning','eight_diagram'):
        messages['judgments'][key]=rich('【'+CARDS[key]['name']+'】',CARDS[key]['description'])
    for key in ('tieji','ganglie','luoshen'):messages['judgments'][key]=messages['skills'][key]
    for i,name in enumerate(SUIT_NAMES):messages['suits']['s'+str(i)]={'text':name+SUIT_CHARS[i],'color':'red' if i in (1,3) else 'dark_gray'}
    path=ROOT/'function/catalog/load.mcfunction'
    lines=[line for line in path.read_text(encoding='utf8').splitlines() if not line.startswith('data modify storage sanguosha:catalog messages set value ')]
    put('catalog/load',lines+['data modify storage sanguosha:catalog messages set value '+js(messages)])
    put('feedback/chat_card',[
        'data modify storage sanguosha:runtime chat_card set value {text:"无牌（牌堆已空）",color:"gray"}',
        '$data modify storage sanguosha:runtime chat_card set from storage sanguosha:catalog messages.cards.c$(id)',
    ])
    put('feedback/chat_type',[
        'data modify storage sanguosha:runtime chat_type set value {text:"未知牌",color:"gray"}',
        '$data modify storage sanguosha:runtime chat_type set from storage sanguosha:catalog messages.types.t$(kind)',
    ])
    put('feedback/chat_skill','$data modify storage sanguosha:runtime chat_skill set from storage sanguosha:catalog messages.skills.$(key)')
    put('feedback/chat_suit','$data modify storage sanguosha:runtime chat_suit set from storage sanguosha:catalog messages.suits.s$(suit)')
    put('feedback/chat_play',[
        'function sanguosha:feedback/chat_type with storage sanguosha:runtime played_type',
        'data modify storage sanguosha:runtime chat_message set from storage sanguosha:runtime chat_type',
        'execute unless data storage sanguosha:runtime chat_materials[0] run return 0',
        'data modify storage sanguosha:runtime chat_material set from storage sanguosha:runtime chat_materials[0]',
        'data modify storage sanguosha:runtime chat_compare set from storage sanguosha:runtime played_type.key',
        'execute store success score #chat_converted sgs_ctx run data modify storage sanguosha:runtime chat_compare set from storage sanguosha:runtime chat_material.key',
        'execute unless data storage sanguosha:runtime chat_materials[1] if score #chat_converted sgs_ctx matches 0 run return run function sanguosha:feedback/chat_single',
        'data modify storage sanguosha:runtime chat_message.extra set value [{text:"〔",color:"gray"}]',
        'function sanguosha:feedback/chat_materials',
        'data modify storage sanguosha:runtime chat_message.extra append value {text:"〕",color:"gray"}',
    ])
    put('feedback/chat_single',[
        'function sanguosha:feedback/chat_card with storage sanguosha:runtime chat_material',
        'data modify storage sanguosha:runtime chat_message set from storage sanguosha:runtime chat_card',
    ])
    put('feedback/chat_materials',[
        'execute unless data storage sanguosha:runtime chat_materials[0] run return 0',
        'data modify storage sanguosha:runtime chat_material set from storage sanguosha:runtime chat_materials[0]',
        'data remove storage sanguosha:runtime chat_materials[0]',
        'function sanguosha:feedback/chat_card with storage sanguosha:runtime chat_material',
        'data modify storage sanguosha:runtime chat_message.extra append from storage sanguosha:runtime chat_card',
        'execute if data storage sanguosha:runtime chat_materials[0] run data modify storage sanguosha:runtime chat_message.extra append value {text:"、",color:"gray"}',
        'function sanguosha:feedback/chat_materials',
    ])
    for name,actor,verb,color in [('card',S,' 使用了 ','yellow'),('response',A,' 打出 ','aqua')]:
        path=ROOT/f'function/feedback/{name}.mcfunction';lines=path.read_text(encoding='utf8').splitlines()
        first=next(i for i,line in enumerate(lines) if line.startswith('tellraw '))
        end=first+1
        if name=='card':
            while end<len(lines) and ('action_name' in lines[end] or '目标：' in lines[end]):end+=1
            # The old name-only preparation is superseded by the rich type.
            lines=lines[:1]+[line for line in lines[1:first] if 'action_name' not in line]+lines[first:]
            first=next(i for i,line in enumerate(lines) if line.startswith('tellraw '));end=first+2
        put('feedback/'+name,lines[:first]+[
            f'data modify storage sanguosha:runtime chat_materials set from entity {actor} data.sgs.last_play.cards',
            'function sanguosha:feedback/chat_play',
            f'tellraw {U} [{{text:"[三国杀] ",color:"gold"}},{{nbt:"data.sgs.name",entity:"{actor}",interpret:true}},{{text:"{verb}",color:"{color}"}},{{nbt:"chat_message",storage:"sanguosha:runtime",interpret:true}}]',
            *([f'execute if entity {T} run tellraw {U} [{{text:"  目标：",color:"gray"}},{{nbt:"data.sgs.name",entity:"{T}",interpret:true}}]'] if name=='card' else []),
        ]+lines[end:])
    edit('feedback/skill',f'tellraw {U} [', 'function sanguosha:feedback/chat_skill with storage sanguosha:runtime announced_skill\n'+f'tellraw {U} [')
    edit('feedback/skill','nbt:"announced_skill.name",storage:"sanguosha:runtime"','nbt:"chat_skill",storage:"sanguosha:runtime",interpret:true')
    for function,path_name,label in [('fire/shown_card','response','火攻展示：'),('judge/finish','result','判定结果：')]:
        p=ROOT/f'function/{function}.mcfunction';lines=p.read_text(encoding='utf8').splitlines()
        i=next(i for i,line in enumerate(lines) if line.startswith('tellraw '))
        lines[i:i+1]=['function sanguosha:feedback/chat_card with storage sanguosha:runtime '+path_name,
                     f'tellraw {U} [{{text:"[三国杀] {label}",color:"gold"}},{{nbt:"chat_card",storage:"sanguosha:runtime",interpret:true}}]']
        put(function,lines)


def judgments():
    put('feedback/judgment_context',[
        'data modify storage sanguosha:runtime judgment_reason set value {text:"判定",color:"yellow"}',
        'function sanguosha:feedback/judgment_reason with storage sanguosha:runtime frame',
    ])
    put('feedback/judgment_reason',[
        f'execute if data storage sanguosha:runtime frame{{reason:"{key}"}} run data modify storage sanguosha:runtime judgment_reason set from storage sanguosha:catalog messages.judgments.{key}'
        for key in ('indulgence','supply_shortage','lightning','eight_diagram','tieji','ganglie','luoshen')
    ])
    put('feedback/judgment_start',[
        'function sanguosha:feedback/judgment_context',
        f'tellraw {U} [{{text:"[三国杀] ",color:"gold"}},{{nbt:"data.sgs.name",entity:"{A}",interpret:true}},{{text:" 因 ",color:"gray"}},{{nbt:"judgment_reason",storage:"sanguosha:runtime",interpret:true}},{{text:" 开始判定。",color:"gold"}}]',
    ])
    put('feedback/judgment_result',[
        'function sanguosha:feedback/judgment_context',
        f'tellraw {U} [{{text:"[三国杀] 判定结果：",color:"gold"}},{{nbt:"data.sgs.name",entity:"{A}",interpret:true}},{{text:" · ",color:"gray"}},{{nbt:"judgment_reason",storage:"sanguosha:runtime",interpret:true}},{{text:" → ",color:"gray"}},{{nbt:"chat_card",storage:"sanguosha:runtime",interpret:true}}]',
    ])
    edit('judge/start','function sanguosha:deck/refill','function sanguosha:feedback/judgment_start\nfunction sanguosha:deck/refill')
    path=ROOT/'function/judge/finish.mcfunction'
    lines=path.read_text(encoding='utf8').splitlines()
    put('judge/finish',['function sanguosha:feedback/judgment_result' if line.startswith('tellraw ') else line for line in lines])


def fire_attack():
    put('fire/ask_cost',[
        'function sanguosha:queue/context with storage sanguosha:runtime frame',
        # Check before creating any prompt or sending an open-dialog packet.
        f'$execute unless data entity {S} data.sgs.hand[{{suit:$(suit)}}] run return run function sanguosha:fire/no_cost',
        *prompt('fire_cost','火攻：选择同花色手牌，再确认弃置；也可放弃。','fire/hit','engine/noop',actor='$(source)')[:-1],
        'function sanguosha:fire/cost_description with storage sanguosha:runtime frame',
        f'execute as {U} if score @s sgs_seat = {S} sgs_seat run scoreboard players set @s sgs_selected 0',
        'function sanguosha:prompt/open',
    ])
    put('fire/no_cost',[
        f'execute as {U} if score @s sgs_seat = {S} sgs_seat run function sanguosha:feedback/notice '+js({'text':{'text':'没有与展示牌同花色的手牌，火攻结算结束。','color':'yellow'}}),
        f'tellraw {U} [{{text:"[三国杀] 火攻结算结束，未造成伤害。",color:"gray"}}]',
    ])
    put('fire/cost_description',[
        'function sanguosha:feedback/chat_suit with storage sanguosha:runtime frame',
        'data modify storage sanguosha:runtime prompt.prompt_text set value {text:"火攻：",color:"yellow",extra:[]}',
        f'data modify storage sanguosha:runtime prompt.prompt_text.extra append from entity {T} data.sgs.name',
        'data modify storage sanguosha:runtime prompt.prompt_text.extra append value {text:"展示了",color:"gray"}',
        'data modify storage sanguosha:runtime prompt.prompt_text.extra append from storage sanguosha:runtime chat_suit',
        'data modify storage sanguosha:runtime prompt.prompt_text.extra append value {text:"。是否弃置一张同花色手牌，对其造成1点火焰伤害？",color:"yellow"}',
    ])
    edit('ui/prompt_card','function sanguosha:input/read_card with storage sanguosha:input dropped',
         f'execute if data entity {C} data.sgs.prompt{{prompt_kind:"fire_cost"}} run return run function sanguosha:fire/select_cost\nfunction sanguosha:input/read_card with storage sanguosha:input dropped')
    put('fire/select_cost',[
        'function sanguosha:input/read_card with storage sanguosha:input dropped',
        'execute unless score #owned sgs_ctx matches 1 run return 0',
        f'data modify storage sanguosha:runtime frame set from entity {C} data.sgs.prompt',
        'scoreboard players set #eligible sgs_ctx 0','function sanguosha:response/eligibility',
        'execute unless score #eligible sgs_ctx matches 1 run return run function sanguosha:ui/open',
        'execute store result score @s sgs_selected run data get storage sanguosha:input dropped.id',
        'function sanguosha:ui/open',
    ])
    put('ui/prompt_fire_cost',[
        'function sanguosha:ui/hand',
        'function sanguosha:ui/text '+js({'text':{'text':'只显示可弃置的同花色手牌。先点选一张，再确认；放弃不扣牌。','color':'gray'}}),
        'execute if score @s sgs_selected matches 1.. run '+button('确认弃牌并造成火焰伤害',10),
        button('放弃火攻伤害',13,'gray'),
    ])


def nullification():
    edit('trick/start','data modify storage sanguosha:runtime frame.cancelled set value 0',
         'data modify storage sanguosha:runtime frame.cancelled set value 0\ndata remove storage sanguosha:runtime frame.counter_name')
    edit('trick/ask','function sanguosha:prompt/open','function sanguosha:trick/describe_nullification with storage sanguosha:runtime prompt\nfunction sanguosha:prompt/open')
    put('trick/describe_nullification',[
        'function sanguosha:feedback/chat_type with storage sanguosha:runtime prompt',
        'data modify storage sanguosha:runtime prompt.prompt_text set value {text:"无懈可击：",color:"yellow",extra:[]}',
        f'execute if entity {S} run data modify storage sanguosha:runtime prompt.prompt_text.extra append from entity {S} data.sgs.name',
        f'execute if entity {S} run data modify storage sanguosha:runtime prompt.prompt_text.extra append value {{text:"使用的",color:"gray"}}',
        f'execute unless entity {S} run data modify storage sanguosha:runtime prompt.prompt_text.extra append value {{text:"延时锦囊判定：",color:"gray"}}',
        'data modify storage sanguosha:runtime prompt.prompt_text.extra append from storage sanguosha:runtime chat_type',
        'data modify storage sanguosha:runtime prompt.prompt_text.extra append value {text:"，当前受影响玩家：",color:"gray"}',
        f'data modify storage sanguosha:runtime prompt.prompt_text.extra append from entity {T} data.sgs.name',
        'execute if data storage sanguosha:runtime prompt.counter_name run data modify storage sanguosha:runtime prompt.prompt_text.extra append value {text:"。上一张无懈可击由",color:"gray"}',
        'execute if data storage sanguosha:runtime prompt.counter_name run data modify storage sanguosha:runtime prompt.prompt_text.extra append from storage sanguosha:runtime prompt.counter_name',
        'execute if data storage sanguosha:runtime prompt.counter_name run data modify storage sanguosha:runtime prompt.prompt_text.extra append value {text:"打出",color:"gray"}',
        'execute if data storage sanguosha:runtime prompt{cancelled:0} run data modify storage sanguosha:runtime prompt.prompt_text.extra append value {text:"。确认打出将取消该锦囊对这名玩家的效果；也可不响应。",color:"yellow"}',
        'execute if data storage sanguosha:runtime prompt{cancelled:1} run data modify storage sanguosha:runtime prompt.prompt_text.extra append value {text:"。该效果已被抵消；现在打出将反制上一张无懈可击，使原效果恢复。",color:"yellow"}',
    ])
    edit('trick/nullify','$data modify storage sanguosha:runtime frame.actor set value $(effect_actor)',
         f'data modify storage sanguosha:runtime frame.counter_name set from entity {A} data.sgs.name\n$data modify storage sanguosha:runtime frame.actor set value $(effect_actor)')
    edit('trick/settle','$execute if predicate',
         'execute if data storage sanguosha:runtime frame.counter_name run function sanguosha:feedback/trick_result\n$execute if predicate')
    p=ROOT/'function/trick/settle.mcfunction'
    lines=p.read_text(encoding='utf8').splitlines()
    context='function sanguosha:queue/context with storage sanguosha:runtime frame'
    put('trick/settle',[context]+[line for line in lines if line!=context])
    put('feedback/trick_result',[
        'function sanguosha:feedback/chat_type with storage sanguosha:runtime frame',
        f'tellraw {U} [{{text:"[三国杀] ",color:"gold"}},{{nbt:"chat_type",storage:"sanguosha:runtime",interpret:true}},{{text:" 对 ",color:"gray"}},{{nbt:"data.sgs.name",entity:"{T}",interpret:true}},{{text:" 的效果",color:"gray"}},{{nbt:"chat_cancel_state",storage:"sanguosha:runtime",interpret:true}}]',
    ])
    # Set this immediately before sending; parity belongs to the original trick.
    p=ROOT/'function/feedback/trick_result.mcfunction';lines=p.read_text(encoding='utf8').splitlines()
    put('feedback/trick_result',lines[:1]+[
        'data modify storage sanguosha:runtime chat_cancel_state set value {text:"恢复生效。",color:"green"}',
        'execute if data storage sanguosha:runtime frame{cancelled:1} run data modify storage sanguosha:runtime chat_cancel_state set value {text:"被无懈可击抵消。",color:"gray"}',
    ]+lines[1:])


def state_changes():
    append('judge/lightning_move',[
        'function sanguosha:feedback/chat_type {kind:21}',
        f'tellraw {U} [{{text:"[三国杀] ",color:"gold"}},{{nbt:"chat_type",storage:"sanguosha:runtime",interpret:true}},{{text:" 从 ",color:"gray"}},{{nbt:"data.sgs.name",entity:"{A}",interpret:true}},{{text:" 的判定区转移至 ",color:"yellow"}},{{nbt:"data.sgs.name",entity:"@s",interpret:true}},{{text:" 的判定区。",color:"yellow"}}]',
    ])
    append('trick/delayed',[
        'function sanguosha:feedback/chat_type with storage sanguosha:runtime frame',
        f'tellraw {U} [{{text:"[三国杀] ",color:"gold"}},{{nbt:"chat_type",storage:"sanguosha:runtime",interpret:true}},{{text:" 已置入 ",color:"yellow"}},{{nbt:"data.sgs.name",entity:"{T}",interpret:true}},{{text:" 的判定区。",color:"yellow"}}]',
    ])
    append('trick/iron_chain',[
        'data modify storage sanguosha:runtime chat_chain_state set value {text:"解除横置。",color:"green"}',
        f'execute if score {T} sgs_chain matches 1 run data modify storage sanguosha:runtime chat_chain_state set value {{text:"被铁索连环横置。",color:"yellow"}}',
        f'tellraw {U} [{{text:"[三国杀] ",color:"gold"}},{{nbt:"data.sgs.name",entity:"{T}",interpret:true}},{{nbt:"chat_chain_state",storage:"sanguosha:runtime",interpret:true}}]',
    ])
    for name in ('damage/chain','damage/chain_one'):
        edit(name,f'scoreboard players set {T} sgs_chain 0',f'scoreboard players set {T} sgs_chain 0\nfunction sanguosha:feedback/chain_released')
    put('feedback/chain_released',[
        f'tellraw {U} [{{text:"[三国杀] ",color:"gold"}},{{nbt:"data.sgs.name",entity:"{T}",interpret:true}},{{text:" 因元素伤害传导解除横置。",color:"gray"}}]',
    ])
    edit('health/heal','$scoreboard players add @s sgs_hp $(n)',
         'scoreboard players operation #heal_before sgs_ctx = @s sgs_hp\n$scoreboard players add @s sgs_hp $(n)')
    edit('health/heal','function sanguosha:feedback/heal',
         'scoreboard players operation #heal_delta sgs_ctx = @s sgs_hp\nscoreboard players operation #heal_delta sgs_ctx -= #heal_before sgs_ctx\nfunction sanguosha:feedback/heal')
    append('feedback/heal',[
        f'execute if score #heal_delta sgs_ctx matches 1.. run tellraw {U} [{{text:"[三国杀] ",color:"gold"}},{{nbt:"data.sgs.name",entity:"@s",interpret:true}},{{text:" 回复了 ",color:"green"}},{{score:{{name:"#heal_delta",objective:"sgs_ctx"}},color:"green"}},{{text:" 点体力。",color:"green"}}]',
    ])
    edit('response/zone_apply','function sanguosha:system/bump','function sanguosha:feedback/zone_change\nfunction sanguosha:system/bump')
    put('feedback/zone_change',[
        'data modify storage sanguosha:runtime chat_zone set value {text:"装备区",color:"gray"}',
        'execute if data storage sanguosha:runtime choice{zone:"hand"} run data modify storage sanguosha:runtime chat_zone.text set value "手牌区"',
        'execute if data storage sanguosha:runtime choice{zone:"judge"} run data modify storage sanguosha:runtime chat_zone.text set value "判定区"',
        'data modify storage sanguosha:runtime chat_zone_verb set value {text:"弃置",color:"yellow"}',
        'execute if data storage sanguosha:runtime frame{kind:9} run data modify storage sanguosha:runtime chat_zone_verb.text set value "获得"',
        # A stolen hand card stays hidden from the other players.
        f'tellraw {U} [{{text:"[三国杀] ",color:"gold"}},{{nbt:"data.sgs.name",entity:"{S}",interpret:true}},{{text:" 从 ",color:"gray"}},{{nbt:"data.sgs.name",entity:"{T}",interpret:true}},{{text:" 的",color:"gray"}},{{nbt:"chat_zone",storage:"sanguosha:runtime",interpret:true}},{{nbt:"chat_zone_verb",storage:"sanguosha:runtime",interpret:true}},{{text:"了一张牌。",color:"yellow"}}]',
    ])
    for key,phase in [('indulgence','出牌'),('supply_shortage','摸牌')]:
        append('judge/delayed_result',[
            f'execute if data storage sanguosha:runtime frame{{reason:"{key}"}} if score {A} sgs_skip'+('play' if key=='indulgence' else 'draw')+f' matches 1 run tellraw {U} [{{text:"[三国杀] ",color:"gold"}},{{nbt:"data.sgs.name",entity:"{A}",interpret:true}},{{text:" 因{CARDS[key]["name"]}跳过本回合{phase}阶段。",color:"yellow"}}]',
        ])
    # Keep the menu item usable with F when the hand is empty, and explain it.
    edit('input/menu_item',js({'text':' 打开手牌窗口；弃牌阶段可在窗口中选牌弃置。'}),
         js({'text':' 打开手牌或重新打开误关的响应窗口；弃牌阶段可在窗口中选牌弃置。手持此道具按 '})+','+
         js({'keybind':'key.swapOffhand'})+','+js({'text':' 结束出牌，没手牌时也可使用。'}))


def build():
    card_messages();judgments();fire_attack();nullification();state_changes()


if __name__=='__main__':build()
