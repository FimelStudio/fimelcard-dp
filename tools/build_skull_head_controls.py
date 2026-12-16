"""Physical target heads; bid-only dialogs and turn-scoped bid dye."""
from pathlib import Path
import json,re
from fix_table_card_models import roots

PACK=Path(__file__).resolve().parents[1]
WORDS={}


def text(name,zh,en,**style):
    key='fimel_card.game.09.skull.controls.'+name
    WORDS[key]=(zh,en)
    return {'translate':key,'fallback':zh,**style}


def js(value):return json.dumps(value,ensure_ascii=False,separators=(',',':'))
def put(name,body):
    path=PACK/f'data/skull/function/{name}.mcfunction'
    path.parent.mkdir(parents=True,exist_ok=True)
    path.write_text((body if isinstance(body,str) else '\n'.join(body)).strip()+'\n',encoding='utf8')


def build():
    drop=[{'keybind':'key.drop'}]
    menu=text('menu','叫几张花（%1$s打开）','Bid flowers (%1$s to open)',with_=drop)
    menu['with']=menu.pop('with_')
    head_label=text('head',' · %1$s翻此人的堆顶',' · %1$s to reveal this stack',with_=drop)
    head_label['with']=head_label.pop('with_')
    discard=text('discard','[仅你可见] 翻到了自己的骷髅。选中要永久弃掉的牌，按%1$s确认；包括本轮已扣下的牌。','[Private] You revealed your own skull. Select any owned card, including one already played, and press %1$s to discard it permanently.',color='red',with_=drop)
    discard['with']=discard.pop('with_')
    bid_hint=text('bid_hint','轮到你：可以扣牌时选中手牌按%1$s；紫色染料按%1$s叫花。','Your turn: press %1$s on a card to play when allowed, or on the purple dye to bid.',color='yellow',with_=drop)
    bid_hint['with']=bid_hint.pop('with_')
    put('hand/menu',f'$give @s minecraft:purple_dye[minecraft:item_name={js(menu)},minecraft:custom_data={{skull:{{menu:1b,table:$(table),owner:$(seat),epoch:$(epoch)}}}},minecraft:max_stack_size=1]')
    put('player/controls',[
        'function skull:player/audience',
        'clear @a[tag=sk.audience] *[minecraft:custom_data~{skull:{menu:1b}}]',
        'clear @a[tag=sk.audience] *[minecraft:custom_data~{skull:{head:1b}}]',
        'execute store result storage skull:controls table int 1 run scoreboard players get @s sk_id',
        'execute store result storage skull:controls epoch int 1 run scoreboard players get @s sk_epoch',
        'scoreboard players operation #control_turn sk_ctx = @s sk_turn',
        'execute if score @s sk_state matches 2..3 as @a[tag=sk.audience,scores={sk_pass=0}] if score @s sk_seat = #control_turn sk_ctx run function skull:player/bid_tool',
        'execute if score @s sk_state matches 4 run function skull:player/heads',
    ])
    put('player/bid_tool',[
        'execute store result storage skull:controls seat int 1 run scoreboard players get @s sk_seat',
        'function skull:hand/menu with storage skull:controls',
    ])
    put('player/heads',[
        'execute store result storage skull:io flip.seat int 1 run scoreboard players get @s sk_lead',
        'scoreboard players set #own sk_ctx 0',
        'function skull:challenge/check_own with storage skull:io flip',
        'execute if score #own sk_ctx matches 1 run return 0',
        'tag @e[tag=sk.head_table] remove sk.head_table', 'tag @s add sk.head_table',
        'tag @a[tag=sk.head_receiver] remove sk.head_receiver',
        'scoreboard players operation #head_owner sk_ctx = @s sk_lead',
        'execute as @a[tag=sk.audience] if score @s sk_seat = #head_owner sk_ctx run tag @s add sk.head_receiver',
        'execute store result storage skull:controls owner int 1 run scoreboard players get @s sk_lead',
        'scoreboard players set #head_slot sk_ctx 4',
        *[f'execute if data entity @s data.skull.seats.s{i}.stack[-1] as @a[tag=sk.audience,scores={{sk_seat={i}}}] unless score @s sk_seat = #head_owner sk_ctx run function skull:player/head_data' for i in range(1,9)],
        'tag @a[tag=sk.head_receiver] remove sk.head_receiver',
    ])
    put('player/head_data',[
        'execute if score #head_slot sk_ctx matches 9.. run return 0',
        'execute at @s run function avalon:name/resolve',
        'data modify storage skull:controls name set from storage avalon:name resolved',
        'data modify storage skull:controls uuid set from entity @s UUID',
        'execute store result storage skull:controls target int 1 run scoreboard players get @s sk_seat',
        'execute store result storage skull:controls slot int 1 run scoreboard players get #head_slot sk_ctx',
        'execute as @a[tag=sk.head_receiver,limit=1] run function skull:player/head_item with storage skull:controls',
        'scoreboard players add #head_slot sk_ctx 1',
    ])
    put('player/head_make_room',[
        f'$execute unless items entity @s inventory.{i} * run return run item replace entity @s inventory.{i} from entity @s hotbar.$(slot)' for i in range(27)
    ]+['return fail'])
    put('player/head_item',[
        'scoreboard players set #head_moved sk_ctx 0',
        '$execute if items entity @s hotbar.$(slot) * store success score #head_moved sk_ctx run function skull:player/head_make_room with storage skull:controls',
        '$execute if score #head_moved sk_ctx matches 1 run item replace entity @s hotbar.$(slot) with minecraft:air',
        '$execute if items entity @s hotbar.$(slot) * run return 0',
        f'$item replace entity @s hotbar.$(slot) with minecraft:player_head[minecraft:profile={{id:$(uuid)}},minecraft:item_name=[$(name),{js(head_label)}],minecraft:custom_data={{skull:{{head:1b,table:$(table),epoch:$(epoch),owner:$(owner),target:$(target)}}}},minecraft:max_stack_size=1]',
    ])
    put('input/head',[
        'execute if score @s ct_paused matches 1 run return 0',
        'execute unless entity @s[tag=sk.player,tag=ct.player] run return 0',
        '$execute unless score @s sk_id matches $(table) run return 0',
        '$execute unless score @s sk_seat matches $(owner) run return 0',
        'execute unless score @s sk_id = @s ct_id run return 0',
        'tag @e[tag=sk.head_table] remove sk.head_table',
        'scoreboard players operation #head_table sk_ctx = @s sk_id',
        'execute as @e[type=minecraft:marker,tag=sk.controller,scores={sk_state=4}] if score @s sk_id = #head_table sk_ctx run tag @s add sk.head_table',
        '$execute unless entity @e[tag=sk.head_table,scores={sk_epoch=$(epoch),sk_lead=$(owner)},limit=1] run return 0',
        'tag @a[tag=sk.actor] remove sk.actor', 'tag @s add sk.actor',
        'scoreboard players operation #actor_seat sk_ctx = @s sk_seat',
        '$scoreboard players set #choice sk_ctx $(target)', 'scoreboard players add #choice sk_ctx 40',
        'execute as @e[tag=sk.head_table,limit=1] at @s run function skull:challenge/choose',
        'execute as @e[tag=sk.head_table,scores={sk_state=1..7},limit=1] at @s run function skull:player/controls',
        'tag @a[tag=sk.actor] remove sk.actor',
    ])
    path=PACK/'data/skull/function/input/from_player.mcfunction'
    value=path.read_text(encoding='utf8')
    marker='scoreboard players set #menu sk_ctx 0'
    block='''scoreboard players set #head_drop sk_ctx 0
execute if items entity @e[tag=sk.drop,limit=1] contents minecraft:player_head[minecraft:custom_data~{skull:{head:1b}}] run scoreboard players set #head_drop sk_ctx 1
execute if score #head_drop sk_ctx matches 1 run data modify storage skull:io head set from entity @e[tag=sk.drop,limit=1] Item.components."minecraft:custom_data".skull
execute if score #head_drop sk_ctx matches 1 run kill @e[tag=sk.drop,limit=1]
execute if score #head_drop sk_ctx matches 1 run return run function skull:input/head with storage skull:io head
'''
    if 'skull:input/head' not in value:value=value.replace(marker,block+marker)
    path.write_text(value,encoding='utf8')
    path=PACK/'data/skull/function/hand/sync.mcfunction'
    value=path.read_text(encoding='utf8').replace('function skull:hand/menu with storage skull:io hand','execute as @e[type=minecraft:marker,tag=sk.controller] if score @s sk_id = #hand_table sk_ctx run function skull:player/controls')
    path.write_text(value,encoding='utf8')
    path=PACK/'data/skull/function/hand/load.mcfunction'
    value=path.read_text(encoding='utf8')
    marker='execute if data storage skull:io cards[0]'
    line='$execute if score @s sk_state matches 5 if score @s sk_lead matches $(seat) run data modify storage skull:io cards set from entity @s data.skull.seats.s$(seat).owned'
    if line not in value:value=value.replace(marker,line+'\n'+marker,1)
    path.write_text(value,encoding='utf8')
    path=PACK/'data/skull/function/round/epoch.mcfunction'
    value=path.read_text(encoding='utf8')
    if 'skull:player/controls' not in value:value+='function skull:player/controls\n'
    path.write_text(value,encoding='utf8')
    path=PACK/'data/skull/function/input/play.mcfunction'
    value=path.read_text(encoding='utf8')
    line='execute if score @s sk_state matches 5 if score @s sk_lead = #actor_seat sk_ctx run return run function skull:input/discard with storage skull:io action'
    if line not in value:value+='\n'+line+'\n'
    path.write_text(value,encoding='utf8')
    put('input/discard',[
        '$execute unless data entity @s data.skull.seats.s$(seat).owned[{slot:$(slot)}] run return 0',
        'scoreboard players set #played sk_ctx 1',
        'function skull:discard/remove with storage skull:io action',
    ])
    path=PACK/'data/skull/function/action/dispatch.mcfunction'
    value=path.read_text(encoding='utf8')
    value='\n'.join(line for line in value.splitlines() if not any(v in line for v in ('skull:challenge/choose','skull:discard/choose')))+'\n'
    path.write_text(value,encoding='utf8')
    put('ui/refresh',[
        'function skull:player/audience', 'function skull:player/controls',
        'scoreboard players operation #turn sk_ctx = @s sk_turn',
        'scoreboard players operation #lead sk_ctx = @s sk_lead',
        'execute if score @s sk_state matches 2..3 as @a[tag=sk.audience] if score @s sk_seat = #turn sk_ctx run function skull:hand/sync',
        f'execute if score @s sk_state matches 2..3 as @a[tag=sk.audience] if score @s sk_seat = #turn sk_ctx run tellraw @s {js(bid_hint)}',
        'execute if score @s sk_state matches 5 as @a[tag=sk.audience] if score @s sk_seat = #lead sk_ctx run function skull:hand/sync',
        f'execute if score @s sk_state matches 5 as @a[tag=sk.audience] if score @s sk_seat = #lead sk_ctx run tellraw @s {js(discard)}',
    ])
    put('ui/build',[
        'execute unless score @s sk_state matches 2..3 run return 0',
        'execute unless score @s sk_turn = #view_seat sk_ctx run return 0',
        'execute unless entity @a[tag=sk.viewer,scores={sk_pass=0},limit=1] run return 0',
        'data modify storage skull:ui dialog set value '+js({'type':'minecraft:multi_action','title':text('title','叫几张花','Bid flowers'),'body':[],'actions':[],'columns':4,'exit_action':{'label':{'text':'×'},'action':{'type':'minecraft:run_command','command':'trigger ct_ui_close set 1'}},'pause':False,'after_action':'none'}),
        'scoreboard players operation #base sk_ctx = @s sk_epoch', 'scoreboard players operation #base sk_ctx *= #hundred sk_ctx',
        'function skull:ui/bids',
        'execute as @a[tag=sk.viewer,limit=1] run function skull:ui/show with storage skull:ui',
    ])
    # Keep legacy descriptive keys accurate in both resource pack variants.
    key='fimel_card.game.09.skull.round.begin.text_002'
    WORDS[key]=(' 轮：每人选中一张手牌按%1$s秘密扣下；轮到自己叫花时才会获得紫色染料。',' Round: each player presses %1$s on a card to place it face down. Purple dye is issued only on your bidding turn.')
    path=PACK/'data/skull/function/round/begin.mcfunction'
    value=path.read_text(encoding='utf8').replace(' 轮：每人选中一张手牌按%1$s秘密扣下；紫色染料按%1$s打开叫号等操作界面。',WORDS[key][0])
    path.write_text(value,encoding='utf8')
    rules={
        'text_006':('扣牌、选人和弃牌均按%1$s使用对应牌或玩家头颅；只有叫花数量使用对话框，紫色染料只在轮到你可以叫花时出现。桌心显示扣牌数量，各玩家前方展示牌堆。',
                    'Press %1$s on a card or player head to play, choose a stack or discard. Only flower bids use a dialog. Purple dye is issued only on your bidding turn. The center shows card counts and stacks sit in front of their owners.'),
        'text_011':('轮到自己叫花时，用紫色染料按%1$s选择数量或放弃竞标。叫花不能小于自己扣牌数，也不能超过桌面总牌数。\n开始叫花后，全桌不能加牌，只能提高叫花或放弃；放弃者的牌仍参与挑战。叫到桌面总数时直接成为挑战者。',
                    'On your bidding turn, press %1$s on the purple dye to choose a bid or pass. A bid must include your own cards and cannot exceed all cards on the table.\nAfter bidding starts, no more cards may be played. Players raise or pass; passed players\' cards remain in play. Bidding the total starts the challenge immediately.'),
        'text_013':('挑战者先从上往下自动翻自己的全部牌，再丢出对应玩家的头颅选择其他牌堆，每次翻堆顶一张。翻牌阶段不会发放紫色染料。\n翻够叫花数量且全是花牌：成功一次。翻到任意骷髅：立即失败。',
                    'The challenger automatically reveals their own stack first, then drops a player head to reveal one top card from that player\'s stack. No purple dye is issued during reveals.\nReveal the bid number of flowers to succeed. Any skull fails the challenge.'),
        'text_016':('翻到别人的骷髅：从挑战者全部剩余牌中等概率随机永久弃一张。\n翻到自己的骷髅：秘密选一张牌丢出，确认永久弃掉，包含本轮已扣牌。弃牌内容仅本人可见，无牌者淘汰。\n剩余牌收回，永久弃牌不补。挑战者先开始下一轮；若已淘汰，则顺时针下一人开始。',
                    'Another player\'s skull: randomly lose one of your remaining cards permanently.\nYour own skull: privately drop any owned card, including one already played, to discard it permanently. Only you see the discarded card. Lose all cards and you are eliminated.\nRemaining cards return for the next round; discarded cards are never replaced. The challenger starts next, or the next living player clockwise if eliminated.')}
    path=PACK/'data/skull/function/rules/show.mcfunction'
    value=path.read_text(encoding='utf8')
    for suffix,pair in rules.items():
        key='fimel_card.game.09.skull.rules.show.'+suffix;WORDS[key]=pair
        pattern=r'("translate"\s*:\s*"'+re.escape(key)+r'"\s*,\s*"fallback"\s*:\s*)"(?:\\.|[^"\\])*"'
        value=re.sub(pattern,lambda m:m[1]+js(pair[0]),value)
    path.write_text(value,encoding='utf8')
    catalog_path=PACK/'tools/i18n/catalog.json'
    records=json.loads(catalog_path.read_text(encoding='utf8'));by_key={r['key']:r for r in records}
    for key,(zh,en) in WORDS.items():
        record=by_key.get(key)
        if record is None:
            record={'key':key,'namespace':'skull','context':'controls'};records.append(record)
        record.update(zh_cn=zh,en_us=en)
    catalog_path.write_text(json.dumps(records,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
    for root in roots():
        for locale,column in (('zh_cn',0),('en_us',1)):
            path=root/f'lang/{locale}.json';words=json.loads(path.read_text(encoding='utf8'))
            words.update({key:pair[column] for key,pair in WORDS.items()})
            path.write_text(json.dumps(words,ensure_ascii=False,indent=2)+'\n',encoding='utf8')


if __name__=='__main__':build()
