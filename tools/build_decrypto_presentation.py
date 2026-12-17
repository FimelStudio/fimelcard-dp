"""公开密电档案、平放电报和七秒结算。"""
import json
from pathlib import Path

ROOT=Path(__file__).resolve().parents[1]/'data/decrypto/function'
def put(name,text):
    p=ROOT/(name+'.mcfunction');p.parent.mkdir(parents=True,exist_ok=True)
    p.write_text(('\n'.join(text) if isinstance(text,list) else text).rstrip()+'\n',encoding='utf8')
def edit(name,old,new):
    p=ROOT/(name+'.mcfunction');text=p.read_text(encoding='utf8')
    if new in text:return
    assert old in text,(name,old)
    put(name,text.replace(old,new))
def j(value):return json.dumps(value,ensure_ascii=False,separators=(',',':'))

def build():
    # 初次发放、Q重开和重载恢复都会补发染料；说明按本轮加密职责去重。
    p=ROOT/'prompt/give_tool.mcfunction';t=p.read_text(encoding='utf8')
    messages=[line for line in t.splitlines() if line.startswith('tellraw @s ') and 'prompt.give_tool.text_001' in line]
    if not messages:
        messages=[line for line in (ROOT/'prompt/instructions.mcfunction').read_text(encoding='utf8').splitlines() if line.startswith('tellraw @s ')]
    assert len(messages)==1
    t='\n'.join(line for line in t.splitlines() if not (line.startswith('tellraw @s ') and 'prompt.give_tool.text_001' in line))
    if 'function decrypto:prompt/instructions' not in t:t+='\nfunction decrypto:prompt/instructions'
    put('prompt/give_tool',t)
    put('prompt/instructions',['execute if entity @s[tag=dc.prompt_informed] run return 0','tag @s add dc.prompt_informed',messages[0]])
    put('prompt/reset_instructions', 'scoreboard players operation #instruction_table dc_ctx = @s dc_id\nexecute as @a[tag=dc.player,tag=dc.prompt_informed] if score @s dc_id = #instruction_table dc_ctx run tag @s remove dc.prompt_informed')
    for name in ('round/start_white_prompt','round/start_black_prompt'):
        p=ROOT/(name+'.mcfunction');t=p.read_text(encoding='utf8')
        if 'function decrypto:prompt/reset_instructions' not in t:put(name,'function decrypto:prompt/reset_instructions\n'+t)
    p=ROOT/'player/clear_state.mcfunction';t=p.read_text(encoding='utf8')
    if 'tag @s remove dc.prompt_informed' not in t:put('player/clear_state',t+'\ntag @s remove dc.prompt_informed')
    row=ROOT/'guess/row.mcfunction';text=row.read_text(encoding='utf8').splitlines()
    text=[('data modify storage decrypto:guess row set value {type:"minecraft:plain_message",width:320,contents:{text:"",color:"gold",extra:[]}}' if line.startswith('$data modify storage decrypto:guess row set value') else line) for line in text]
    put('guess/row',text)
    use=ROOT/'notes/use_item.mcfunction';text=use.read_text(encoding='utf8')
    text=text[:text.index('# 物品栏')]+'function decrypto:notes/open_history\n' if '# 物品栏' in text else text
    marker='function decrypto:input/give_notes'
    if 'dc.note_opened' not in text:
        text=text.replace(marker,'execute if entity @s[tag=dc.note_opened] run return 0\ntag @s add dc.note_opened\n'+marker)
    put('notes/use_item',text)
    put('notes/drop', '''# 按掉落物的实际丢出者处理，不依赖丢弃统计或三格范围。
tag @e[tag=dc.note_drop] remove dc.note_drop
tag @s add dc.note_drop
execute on origin if entity @s[tag=dc.player,tag=ct.player,tag=!ct.paused_return] unless score @s ct_paused matches 1 at @s run function decrypto:notes/use_item
tag @e[tag=dc.note_drop] remove dc.note_drop
''')
    lines=['function decrypto:notes/bind','execute unless score #notes_ok dc_ctx matches 1 run return 0',
           'data modify storage decrypto:history body set value []']
    for side,color,title in [('white','red','红队'),('black','blue','蓝队')]:
        lines += ['data modify storage decrypto:history body append value '+j({'type':'minecraft:plain_message','width':460,'contents':{'text':title+' · 已公开历史提示','color':color,'bold':True}})]
        for digit in range(1,5):
            lines += ['data modify storage decrypto:history row set value '+j({'type':'minecraft:plain_message','width':460,'contents':{'text':str(digit)+'：','extra':[]}}),
                      'data modify storage decrypto:history pending set value []',
                      f'execute if data entity @e[tag=dc.notes_table,limit=1] data.decrypto.sync_history.{side}.k{digit} run data modify storage decrypto:history pending set from entity @e[tag=dc.notes_table,limit=1] data.decrypto.sync_history.{side}.k{digit}',
                      'function decrypto:notes/history_items',
                      'execute unless data storage decrypto:history row.contents.extra[0] run data remove storage decrypto:history row.contents.extra',
                      'data modify storage decrypto:history body append from storage decrypto:history row']
    lines += ['execute if data entity @e[tag=dc.notes_table,limit=1] data.decrypto.history_pages[] run data modify storage decrypto:history body append from entity @e[tag=dc.notes_table,limit=1] data.decrypto.history_pages[]',
              'function decrypto:notes/history_dialog with storage decrypto:history']
    put('notes/open_history',lines)
    put('notes/history_items', '''execute unless data storage decrypto:history pending[0] run return 0
data modify storage decrypto:history row.contents.extra append from storage decrypto:history pending[0]
data remove storage decrypto:history pending[0]
execute if data storage decrypto:history pending[0] run data modify storage decrypto:history row.contents.extra append value {text:"、",color:"gray"}
execute if data storage decrypto:history pending[0] run function decrypto:notes/history_items
''')
    put('notes/history_dialog','$dialog show @s {type:"minecraft:notice",title:{text:"密电记录 · 两队公开档案",color:"aqua"},body:$(body),action:{label:{text:"关闭"}},pause:false}')
    edit('game/start','data remove entity @s data.decrypto.sync_history','data remove entity @s data.decrypto.sync_history\ndata remove entity @s data.decrypto.history_pages\nscoreboard players set @s dc_review 0\nscoreboard players set @s dc_review_end 0')
    p=ROOT/'load.mcfunction';text=p.read_text(encoding='utf8')
    if 'objectives add dc_review ' not in text:
        text=text.replace('scoreboard objectives add dc_sync dummy','scoreboard objectives add dc_review dummy\nscoreboard objectives add dc_review_end dummy\nscoreboard objectives add dc_sync dummy');put('load',text)
    put('table/clear', '''scoreboard players operation #dc_visual_id dc_ctx = @s dc_id
execute as @e[tag=dc.telegraph] if score @s dc_id = #dc_visual_id dc_ctx run kill @s
execute as @e[tag=dc.review_display] if score @s dc_id = #dc_visual_id dc_ctx run kill @s
''')
    # text_display以纸的底边为原点；先平移半张纸的高度，再随视角旋转，纸心才会落在桌心。
    # 每行9像素，渲染像素为0.025格，字号0.6；双队11行，三人局单队6行。
    put('table/spawn_telegram', '''$summon minecraft:text_display ~ ~1.08 ~ {Tags:["dc.telegraph","dc.game_entity","dc.visual_new"],text:$(text),billboard:"vertical",alignment:"left",line_width:240,background:-1385540,default_background:0b,shadow:0b,see_through:0b,view_range:24f,brightness:{block:15,sky:15},transformation:{translation:[0f,0f,$(offset)f],left_rotation:[-0.7071068f,0f,0f,0.7071068f],scale:[0.6f,0.6f,0.6f],right_rotation:[0f,0f,0f,1f]}}
''')
    tele=['scoreboard players operation #dc_visual_id dc_ctx = @s dc_id','execute as @e[tag=dc.telegraph] if score @s dc_id = #dc_visual_id dc_ctx run kill @s',
          'data modify storage decrypto:table text set value [{text:"",color:"black",bold:0b}]',
          'data modify storage decrypto:table offset set value 0.405d',
          'execute if score @s dc_mode matches 4 run data modify storage decrypto:table offset set value 0.7425d']
    for side,color,title in [('white','dark_red','红队电报'),('black','dark_blue','蓝队电报')]:
        section=['data modify storage decrypto:table text append value '+j({'text':'\n  ── '+title+' ──  \n','color':color,'bold':True})]
        for index in range(3):
            section += ['data modify storage decrypto:table text append value {text:"  "}',
                        f'execute if data entity @s data.decrypto.sync.{side}.clues[{index}] run data modify storage decrypto:table text append from entity @s data.decrypto.sync.{side}.clues[{index}]']
            if index==0:
                section += [f'execute unless data entity @s data.decrypto.sync.{side}.clues run data modify storage decrypto:table text append value {{text:"加密超时",color:"dark_red"}}']
            section += ['data modify storage decrypto:table text append value {text:"  \\n"}']
        prefix='execute if score @s dc_mode matches 4 run ' if side=='black' else ''
        tele += [prefix+line for line in section]
    tele += ['function decrypto:table/spawn_telegram with storage decrypto:table',
             'execute as @e[tag=dc.visual_new] run scoreboard players operation @s dc_id = #dc_visual_id dc_ctx','tag @e[tag=dc.visual_new] remove dc.visual_new']
    put('table/show_telegrams',tele)
    edit('sync/open_guesses','function decrypto:sync/load_clues','function decrypto:sync/load_clues\nfunction decrypto:table/show_telegrams')
    edit('round/start_white_prompt','data remove entity @s data.decrypto.legacy_books','function decrypto:table/clear\nscoreboard players set @s dc_review 0\nscoreboard players set @s dc_review_end 0\ndata remove entity @s data.decrypto.legacy_books')
    # 每行密码由数值宏立即固化，实体不能引用共享的临时storage。
    put('review/line','$data modify storage decrypto:review text append value {text:"$(label)：$(a)$(sep)$(b)$(sep)$(c)\\n",color:"$(color)"}')
    result=['data modify storage decrypto:review text set value []',
            'execute store result storage decrypto:review round int 1 run scoreboard players get @s dc_round',
            'function decrypto:review/header with storage decrypto:review']
    for side,color,title,code,inter,decode in [('white','red','红队','w',5,6),('black','blue','蓝队','b',7,8)]:
        for kind,label,phase in [('code','正确密码',None),('inter','对手拦截',inter),('decode','队友解密',decode)]:
            helper=f'review/{side}_{kind}'
            h=['data modify storage decrypto:review line set value '+j({'label':title+' · '+label,'a':'—','b':'—','c':'—','sep':'-','color':color})]
            for i,key in enumerate(('a','b','c')):
                if phase is None:
                    h += [f'execute store result storage decrypto:review line.{key} int 1 run scoreboard players get @s dc_{code}{i+1}']
                else:
                    h += [f'execute if data entity @s data.decrypto.sync.answers.p{phase}[{i}] store result storage decrypto:review line.{key} int 1 run data get entity @s data.decrypto.sync.answers.p{phase}[{i}]']
            if phase is not None:
                h += [f'execute if data entity @s data.decrypto.sync.answers{{p{phase}:[-1,-1,-1]}} run data modify storage decrypto:review line merge value {{a:"取消",b:"",c:"",sep:""}}',
                      f'execute if data entity @s data.decrypto.sync.answers{{p{phase}:[0,0,0]}} run data modify storage decrypto:review line merge value {{a:"未提交",b:"",c:"",sep:""}}']
                if kind=='inter':h+=['execute if score @s dc_round matches 1 run data modify storage decrypto:review line merge value {a:"首轮不拦截",b:"",c:"",sep:""}']
            h += ['function decrypto:review/line with storage decrypto:review line'];put(helper,h)
            result += [('execute if score @s dc_mode matches 4 run ' if side=='black' else '')+'function decrypto:'+helper]
    result += ['data modify entity @s data.decrypto.review_text set from storage decrypto:review text']
    put('review/build',result)
    put('review/header','$data modify storage decrypto:review text append value {text:"第$(round)轮结算\\n",color:"gold",bold:true}')
    put('review/spawn', '''scoreboard players operation #dc_visual_id dc_ctx = @s dc_id
execute as @e[tag=dc.review_display] if score @s dc_id = #dc_visual_id dc_ctx run kill @s
data modify storage decrypto:review text set from entity @s data.decrypto.review_text
function decrypto:review/spawn_text with storage decrypto:review
execute as @e[tag=dc.visual_new] run scoreboard players operation @s dc_id = #dc_visual_id dc_ctx
tag @e[tag=dc.visual_new] remove dc.visual_new
''')
    put('review/spawn_text','$summon minecraft:text_display ~ ~1.62 ~ {Tags:["dc.review_display","dc.game_entity","dc.visual_new"],text:$(text),billboard:"center",alignment:"center",line_width:360,background:1073741824,shadow:1b,view_range:24f,brightness:{block:15,sky:15},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[0.42f,0.42f,0.42f],right_rotation:[0f,0f,0f,1f]}}')
    archive=['execute unless data entity @s data.decrypto.history_pages run data modify entity @s data.decrypto.history_pages set value []',
             'data modify storage decrypto:review page set value {type:"minecraft:plain_message",width:460,contents:{text:"",extra:[]}}',
             'data modify storage decrypto:review page.contents.extra set from entity @s data.decrypto.review_text',
             'data modify entity @s data.decrypto.history_pages append from storage decrypto:review page']
    for side,title,color in [('white','红队','red'),('black','蓝队','blue')]:
        archive+=['data modify storage decrypto:review page set value '+j({'type':'minecraft:plain_message','width':460,'contents':{'text':title+'提示：','color':color,'extra':[]}})]
        for index in range(3):archive += [f'execute if data entity @s data.decrypto.sync.{side}.clues[{index}] run data modify storage decrypto:review page.contents.extra append from entity @s data.decrypto.sync.{side}.clues[{index}]','data modify storage decrypto:review page.contents.extra append value {text:" / "}']
        archive+= [('execute if score @s dc_mode matches 4 run ' if side=='black' else '')+'data modify entity @s data.decrypto.history_pages append from storage decrypto:review page']
    put('review/archive',archive)
    put('review/begin', '''execute if score @s dc_review matches 1.. run return 0
execute unless score @s dc_sync matches 1 run function decrypto:review/legacy_snapshot
scoreboard players set @s dc_state 8
scoreboard players set @s dc_timer 0
scoreboard players set @s dc_review 140
function decrypto:player/audience
function decrypto:input/clear_guess
function decrypto:review/build
function decrypto:review/archive
function decrypto:marker/update
function decrypto:review/spawn
''')
    legacy=['data modify entity @s data.decrypto.sync set value {white:{clues:[]},black:{},answers:{p6:[0,0,0]}}']
    for i in range(3):
        legacy += [f'execute if data entity @s data.decrypto.round.white.{i+1} run data modify entity @s data.decrypto.sync.white.clues append from entity @s data.decrypto.round.white.{i+1}',
                   f'execute store result entity @s data.decrypto.sync.answers.p6[{i}] int 1 run scoreboard players get @s dc_guess{i+1}']
    legacy+=['execute if score @s dc_round matches 2.. run data modify entity @s data.decrypto.sync.answers.p5 set value [0,0,0]']
    for i in range(3):legacy += [f'execute if score @s dc_round matches 2.. store result entity @s data.decrypto.sync.answers.p5[{i}] int 1 run scoreboard players get @s dc_bg{i+1}']
    put('review/legacy_snapshot',legacy)
    put('review/begin_finish','scoreboard players set @s dc_review_end 1\nfunction decrypto:review/begin')
    put('review/tick','scoreboard players remove @s dc_review 1\nexecute if score @s dc_review matches 0 run function decrypto:review/finish')
    put('review/finish', '''scoreboard players set @s dc_review -1
execute if score @s dc_review_end matches 1 run return run function decrypto:game/finish
function decrypto:sync/check_win
execute unless score @s dc_state matches 1..8 run return 0
function decrypto:round/next
''')
    edit('sync/resolve','function decrypto:sync/check_win\nexecute if score @s dc_state matches 1..8 run function decrypto:round/next','function decrypto:review/begin')
    edit('sync/resolve','scoreboard players set @s dc_timer 0','execute if score @s dc_review matches 1.. run return 0\nscoreboard players set @s dc_timer 0')
    # 即使胜负由加密超时直接触发，也给桌面留下七秒结果展示。
    edit('game/finish','function decrypto:game/announce_keywords','execute unless score @s dc_review matches -1 run return run function decrypto:review/begin_finish\nfunction decrypto:game/announce_keywords')
    edit('round/resolve_guess','execute if score @s dc_sync matches 1 run return 0','execute if score @s dc_sync matches 1 run return 0\nexecute if score @s dc_review matches 1.. run return 0')
    edit('round/resolve_guess','run function decrypto:round/next','run function decrypto:review/begin')
    edit('game/abort','function decrypto:game/cleanup_drops','function decrypto:table/clear\nscoreboard players reset @s dc_review\nscoreboard players reset @s dc_review_end\nfunction decrypto:game/cleanup_drops')
    put('review/resume','function decrypto:marker/update\nfunction decrypto:review/spawn\nfunction decrypto:table/show_telegrams')
    p=ROOT/'game/resume.mcfunction';t=p.read_text(encoding='utf8')
    guards=['execute if score @s dc_review matches 1.. run return run function decrypto:review/resume',
            'execute if score @s dc_state matches 5..8 at @s run function decrypto:table/show_telegrams']
    for line in guards:t=t.replace(line+'\n','')
    put('game/resume',t.replace('function decrypto:input/migrate_books','\n'.join(guards)+'\nfunction decrypto:input/migrate_books'))
    tick=ROOT/'tick.mcfunction';t=tick.read_text(encoding='utf8')
    driver='execute as @e[type=minecraft:marker,tag=dc.controller,scores={dc_review=1..}] unless score @s ct_paused matches 1 at @s run function decrypto:review/tick\n'
    t=t.replace(driver,'').replace('# 加密对话框工具按实际丢出者识别',driver+'# 加密对话框工具按实际丢出者识别');put('tick',t)
    edit('round/reveal_notes','function decrypto:hud/clues','function decrypto:table/show_legacy\nfunction decrypto:hud/clues')
    legacy_clues=['data modify entity @s data.decrypto.sync.white.clues set value []']
    for i in (1,2,3):legacy_clues+=[f'data modify entity @s data.decrypto.sync.white.clues append from storage decrypto:round white.{i}']
    put('table/show_legacy',legacy_clues+['function decrypto:table/show_telegrams'])
    tick=ROOT/'tick.mcfunction';t=tick.read_text(encoding='utf8')
    if 'tag @a remove dc.note_opened' not in t:t=t.replace('tag @a remove dc.prompt_opened','tag @a remove dc.note_opened\ntag @a remove dc.prompt_opened')
    driver="execute as @e[type=minecraft:item] unless score @s ct_paused matches 1 unless entity @s[tag=ct.paused_return] at @s if items entity @s contents minecraft:book[minecraft:custom_data~{decrypto:{tool:'notes'}}] run function decrypto:notes/drop\n"
    if driver not in t:t=t.replace('# 丢弃统计可能',driver+'# 丢弃统计可能')
    put('tick',t)
    from build_decrypto_ui import build as build_ui
    build_ui()
    # 和通用卸载清单一起维护，避免新展示或临时缓存残留。
    pack=ROOT.parents[2]
    manifest=pack/'tools/uninstall_manifest.json'
    m=json.loads(manifest.read_text(encoding='utf8'))
    additions={'objectives':['dc_review','dc_review_end'],'storages':['decrypto:history','decrypto:table','decrypto:review'],
               'tags':['dc.telegraph','dc.review_display','dc.visual_new','dc.note_opened','dc.prompt_informed','dc.ui_opened','dc.ui_guess']}
    for key,values in additions.items():
        for value in values:
            if value not in m[key]:m[key].append(value)
    manifest.write_text(json.dumps(m,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
    u=pack/'data/cardtable/function/uninstall'
    f=u/'finish.mcfunction';t=f.read_text(encoding='utf8')
    for objective in additions['objectives']:
        line='scoreboard objectives remove '+objective
        if line not in t:t=t.replace('scoreboard objectives remove ct_ctx',line+'\nscoreboard objectives remove ct_ctx')
    f.write_text(t,encoding='utf8')
    f=u/'player.mcfunction';t=f.read_text(encoding='utf8')
    for tag in ('dc.note_opened','dc.prompt_informed','dc.ui_opened','dc.ui_guess'):
        if 'tag @s remove '+tag not in t:t+='tag @s remove '+tag+'\n'
    f.write_text(t,encoding='utf8')
    f=u/'entities.mcfunction';t=f.read_text(encoding='utf8')
    for tag in additions['tags']:
        line=f'kill @e[type=!minecraft:player,tag={tag}]'
        if line not in t:t+=line+'\n'
    f.write_text(t,encoding='utf8')
    f=u/'step.mcfunction';lines=f.read_text(encoding='utf8').splitlines()
    for i,line in enumerate(lines):
        if line.startswith('data modify storage cardtable:uninstall queue set value [') and 'decrypto:wrap' in line:
            prefix,raw=line.split(' set value ',1);queue=json.loads(raw)
            for identifier in additions['storages']:
                if not any(item['id']==identifier for item in queue):queue.append({'id':identifier})
            lines[i]=prefix+' set value '+j(queue)
    f.write_text('\n'.join(lines)+'\n',encoding='utf8')


if __name__=='__main__':build()
