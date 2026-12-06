"""谍报风云：持久数据按桌保存，道具与提交按身份/回合验证。"""
from pathlib import Path
import re

ROOT = Path(__file__).resolve().parents[1] / 'data/decrypto/function'


def write(name, text):
    path = ROOT / (name + '.mcfunction')
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(text.rstrip() + '\n', encoding='utf8')


def change(name, old, new):
    path = ROOT / (name + '.mcfunction')
    text = path.read_text(encoding='utf8')
    if new in text:
        return
    assert old in text, (name, old)
    write(name, text.replace(old, new))


def build():
    # 所有面向玩家的记录先绑定本桌；NBT组件立即在命令上下文中解析。
    write('notes/bind', '''scoreboard players set #notes_ok dc_ctx 0
execute unless entity @s[tag=dc.player,tag=ct.player] run return 0
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[tag=ct.paused_return] run return 0
execute unless score @s dc_id = @s ct_id run return 0
scoreboard players operation #notes_id dc_ctx = @s dc_id
tag @e[tag=dc.notes_table] remove dc.notes_table
execute as @e[type=minecraft:marker,tag=dc.controller,scores={dc_state=1..8}] if score @s dc_id = #notes_id dc_ctx run tag @s add dc.notes_table
execute if entity @e[tag=dc.notes_table,limit=1] run scoreboard players set #notes_ok dc_ctx 1
''')
    for side, history in [('white','white'),('black','black')]:
        name = f'notes/show_own_{side}'
        text = (ROOT/(name+'.mcfunction')).read_text(encoding='utf8')
        if '#notes_ok' not in text:
            text = 'function decrypto:notes/bind\nexecute unless score #notes_ok dc_ctx matches 1 run return 0\n' + text
        text = re.sub(r"nbt:'(?:white|black)\.([1-4])\[\]',storage:'decrypto:notes'",
                      lambda m: f"nbt:'data.decrypto.sync_history.{history}.k{m[1]}[]',entity:'@e[tag=dc.notes_table,limit=1]'", text)
        write(name,text)
    # 保留旧的全队笔记入口，但限定本桌收件人并读取本桌控制器。
    for side, team, history in [('white',1,'black'),('black',2,'white')]:
        name=f'notes/show_{side}'
        text=(ROOT/(name+'.mcfunction')).read_text(encoding='utf8')
        text=text.replace(f'@a[tag=dc.player,scores={{dc_team={team}}}]', f'@a[tag=dc.audience,scores={{dc_team={team}}}]')
        text=re.sub(r"nbt:'(?:white|black)\.([1-4])\[\]',storage:'decrypto:notes'",
                    lambda m:f"nbt:'data.decrypto.sync_history.{history}.k{m[1]}[]',entity:'@s'",text)
        if not text.startswith('function decrypto:player/audience'):
            text='function decrypto:player/audience\n'+text
        write(name,text)
    change('notes/record', '$data modify storage decrypto:notes $(side).$(digit) append from storage decrypto:input name',
           '# 原始记录只保存在本桌，公开历史由sync/archive保存。')
    # 超时缺失一方不能继续沿用其他桌/上一轮的缓存。
    change('sync/load_clues', 'execute if data entity @s data.decrypto.sync.white.clues[0]',
           'data modify storage decrypto:round white set value {}\ndata modify storage decrypto:round black set value {}\nexecute if data entity @s data.decrypto.sync.white.clues[0]')
    # 三人无时限旧流程同样有本桌副本，结算前恢复本桌公开提示。
    for state, side in [(2,'white'),(4,'black')]:
        for n in (1,2,3):
            anchor=f'execute if score @s dc_state matches {state} if score @s dc_clue matches {n} run data modify storage decrypto:round {side}.{n} set from storage decrypto:input name'
            change('input/save_prompt',anchor,anchor+f'\nexecute if score @s dc_state matches {state} if score @s dc_clue matches {n} run data modify entity @s data.decrypto.round.{side}.{n} set from storage decrypto:input name')
    write('round/load_clues', '''data modify storage decrypto:round white set value {}
data modify storage decrypto:round black set value {}
execute if data entity @s data.decrypto.round.white run data modify storage decrypto:round white set from entity @s data.decrypto.round.white
execute if data entity @s data.decrypto.round.black run data modify storage decrypto:round black set from entity @s data.decrypto.round.black
# 更新前正在进行的旧回合可从本桌公开快照恢复。
execute unless data entity @s data.decrypto.round.white if score @s dc_state matches 5..6 run data modify storage decrypto:round white set from entity @s data.decrypto.active_clues
execute unless data entity @s data.decrypto.round.black if score @s dc_state matches 7..8 run data modify storage decrypto:round black set from entity @s data.decrypto.active_clues
''')
    change('round/resolve_guess','function decrypto:player/audience','execute unless score @s dc_sync matches 1 run function decrypto:round/load_clues\nfunction decrypto:player/audience')
    # 用于记录的书和答题染料都只接受本人掉落，不能捡别人的Q操作。
    change('input/find_drop','scoreboard players operation #ctx dc_ctx = @s dc_id', '''execute unless entity @s[tag=dc.player,tag=ct.player] run return 0
execute if entity @s[tag=ct.paused_return] run return 0
execute unless score @s dc_id = @s ct_id run return 0
scoreboard players operation #ctx dc_ctx = @s dc_id''')
    write('input/own_note', '''scoreboard players set #owned_note dc_ctx 0
execute on origin if entity @s[tag=dc.note_owner] run scoreboard players set #owned_note dc_ctx 1
execute unless score #owned_note dc_ctx matches 1 run return 0
scoreboard players set #has_note dc_ctx 1
kill @s
''')
    path=ROOT/'notes/use_item.mcfunction'
    text=path.read_text(encoding='utf8').replace('kill @e[type=minecraft:item,tag=dc.note_drop,limit=1]', '''function decrypto:notes/bind
execute unless score #notes_ok dc_ctx matches 1 run return 0
tag @s add dc.note_owner
scoreboard players set #has_note dc_ctx 0
execute as @e[type=minecraft:item,tag=dc.note_drop] run function decrypto:input/own_note
tag @s remove dc.note_owner
execute unless score #has_note dc_ctx matches 1 run return 0''')
    write('notes/use_item',text)
    for name in ('sync/bind','sync/prompt_authorize'):
        change(name,'scoreboard players set #sync_ok dc_ctx 0' if name=='sync/bind' else 'scoreboard players set #form_ok dc_ctx 0',
               ('scoreboard players set #sync_ok dc_ctx 0' if name=='sync/bind' else 'scoreboard players set #form_ok dc_ctx 0')+'\nexecute if entity @s[tag=ct.paused_return] run return 0')
    change('prompt/authorize','function decrypto:sync/bind', '''scoreboard players set #form_ok dc_ctx 0
tag @e[tag=dc.form_controller] remove dc.form_controller
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[tag=ct.paused_return] run return 0
function decrypto:sync/bind''')
    change('prompt/authorize','if score @s dc_id = #ctx dc_ctx run tag @s add dc.form_controller',
           'if score @s dc_id = #ctx dc_ctx unless score @s ct_paused matches 1 run tag @s add dc.form_controller')
    change('sync/bind','if score @s dc_id = #ctx dc_ctx run tag @s add dc.sync_controller',
           'if score @s dc_id = #ctx dc_ctx unless score @s ct_paused matches 1 run tag @s add dc.sync_controller')
    # 超时通知记录所属桌号及本次加密令牌，旧局、旧回合通知直接丢弃。
    change('timer/encoding_timeout','function decrypto:player/audience','function decrypto:player/audience\nexecute store result storage decrypto:timer notice.table int 1 run scoreboard players get @s dc_id\nexecute store result storage decrypto:timer notice.token int 1 run scoreboard players get @s dc_form')
    change('timer/give_notice',"tool:'timeout',round:$(round)","tool:'timeout',round:$(round),table:$(table),token:$(token)")
    write('timer/drop_notice', '''data modify storage decrypto:timer notice set value {}
scoreboard players set #notice_round dc_ctx -1
scoreboard players set #notice_table dc_ctx -1
scoreboard players set #notice_token dc_ctx -1
execute store result storage decrypto:timer notice.round int 1 store result score #notice_round dc_ctx run data get entity @s Item.components."minecraft:custom_data".decrypto.round
execute store result score #notice_table dc_ctx run data get entity @s Item.components."minecraft:custom_data".decrypto.table
execute store result score #notice_token dc_ctx run data get entity @s Item.components."minecraft:custom_data".decrypto.token
execute on origin if entity @s[tag=dc.player,tag=ct.player,tag=!ct.paused_return] unless score @s ct_paused matches 1 run function decrypto:timer/open_notice
kill @s
''')
    write('timer/open_notice', '''function decrypto:sync/bind
execute unless score #sync_ok dc_ctx matches 1 run return 0
execute unless score @s dc_id = #notice_table dc_ctx run return 0
execute unless score @e[tag=dc.sync_controller,limit=1] dc_round = #notice_round dc_ctx run return 0
execute unless score @e[tag=dc.sync_controller,limit=1] dc_form = #notice_token dc_ctx run return 0
execute unless score @e[tag=dc.sync_controller,limit=1] dc_state matches 5 run return 0
execute if entity @s[tag=dc.notice_opened] run return 0
tag @s add dc.notice_opened
clear @s minecraft:purple_dye[minecraft:custom_data~{decrypto:{tool:'timeout'}}]
function decrypto:guess/bind
execute if score #guess_phase dc_ctx matches 5..8 run return run function decrypto:timer/recover_guess
function decrypto:timer/show_notice with storage decrypto:timer notice
''')
    write('timer/recover_guess', 'function decrypto:input/give_guess\nfunction decrypto:guess/open\n')
    write('timer/coalesce_tools', '''function decrypto:guess/bind
execute if score #guess_phase dc_ctx matches 5..8 run clear @s minecraft:purple_dye[minecraft:custom_data~{decrypto:{tool:'timeout'}}]
''')
    change('sync/open_guesses','execute as @a[tag=dc.audience] run function decrypto:sync/give_guess',
           'execute as @a[tag=dc.audience] run function decrypto:sync/give_guess\nexecute as @a[tag=dc.audience] run function decrypto:timer/coalesce_tools')
    change('sync/resume','execute if score @s dc_state matches 5 as @a[tag=dc.audience] run function decrypto:sync/give_guess',
           'execute if score @s dc_state matches 5 as @a[tag=dc.audience] run function decrypto:sync/give_guess\nexecute if score @s dc_state matches 5 as @a[tag=dc.audience] run function decrypto:timer/coalesce_tools')
    notice_line='execute if data entity @e[tag=dc.guess_table,limit=1] data.decrypto.sync.white.timed_out run function decrypto:timer/append_guess_notice\nexecute unless data entity @e[tag=dc.guess_table,limit=1] data.decrypto.sync.white.timed_out if data entity @e[tag=dc.guess_table,limit=1] data.decrypto.sync.black.timed_out run function decrypto:timer/append_guess_notice'
    change('guess/render','scoreboard players operation #guess_selected dc_ctx = @s dc_g1',notice_line+'\nscoreboard players operation #guess_selected dc_ctx = @s dc_g1')
    # 复用现有译文，不要求资源包新增条目。
    notice=(ROOT/'timer/show_notice.mcfunction').read_text(encoding='utf8')
    body=notice[notice.index('body:[')+6:notice.index('],action:')]
    write('timer/append_guess_notice','data modify storage decrypto:guess dialog.body append value '+body)
    # 通知先处理，当前有效的答题/加密操作最后显示；同刻重复提示工具只打开一次。
    path=ROOT/'tick.mcfunction';text=path.read_text(encoding='utf8')
    line="execute as @e[type=minecraft:item,tag=!ct.paused_return] if items entity @s contents minecraft:purple_dye[minecraft:custom_data~{decrypto:{tool:'timeout'}}] run function decrypto:timer/drop_notice\n"
    text=text.replace(line,'')
    anchor='# 加密对话框工具按实际丢出者识别，不占用拦截/解密染料。'
    if 'tag @a remove dc.notice_opened' not in text:
        text=text.replace(anchor,'tag @a remove dc.notice_opened\ntag @a remove dc.prompt_opened\n'+line+anchor)
    write('tick',text)
    change('prompt/drop','if entity @s[tag=dc.player] at @s run function decrypto:prompt/open',
           'if entity @s[tag=dc.player,tag=!dc.prompt_opened] at @s run function decrypto:prompt/drop_open')
    write('prompt/drop_open','tag @s add dc.prompt_opened\nfunction decrypto:prompt/open\n')
    # 答案持久化边界再校验一次，防止内部旧调用覆盖已提交/超时取消的答案。
    change('sync/store_answers','$data modify entity @s', '''execute unless score @s dc_state matches 5 run return 0
execute unless data storage decrypto:guess {phase:5} unless data storage decrypto:guess {phase:6} unless data storage decrypto:guess {phase:7} unless data storage decrypto:guess {phase:8} run return 0
$execute if data entity @s data.decrypto.sync.answers.p$(phase) run return 0
$data modify entity @s''')
    # 老数字按钮没有窗口/回合令牌，不能再用于任何解密或拦截阶段。
    change('action/handle','execute unless score #choice dc_ctx matches 101..104 run return 0', '''execute unless score #choice dc_ctx matches 101..104 run return 0
execute unless entity @s[tag=dc.player,tag=ct.player] run return 0
execute if entity @s[tag=ct.paused_return] run return 0
execute unless score @s dc_id = @s ct_id run return 0''')
    change('action/handle','as @e[type=minecraft:marker,tag=dc.controller] if score @s dc_id = #ctx dc_ctx run tag @s add dc.current',
           'as @e[type=minecraft:marker,tag=dc.controller,scores={dc_state=1..3}] if score @s dc_id = #ctx dc_ctx unless score @s dc_sync matches 1 unless score @s ct_paused matches 1 run tag @s add dc.current')
    books()


def books():
    write('input/bind_table',(ROOT/'notes/bind.mcfunction').read_text(encoding='utf8').replace('#notes_ok','#input_ok').replace('#notes_id','#input_id').replace('dc.notes_table','dc.input_table'))
    write('input/new_book_token','''scoreboard players add #form_sequence dc_ctx 1
scoreboard players operation @s dc_form = #form_sequence dc_ctx
''')
    write('input/migrate_books','''execute if data entity @s data.decrypto.book_binding_version run return 0
execute unless score @s dc_form matches 1.. run function decrypto:input/new_book_token
# 仅兼容更新前正在填写的本轮草稿；每队接受一次，换轮/新局清除。
execute if score @s dc_state matches 2 run data modify entity @s data.decrypto.legacy_books set value {white:1b,black:1b}
execute if score @s dc_state matches 4 run data modify entity @s data.decrypto.legacy_books set value {black:1b}
data modify entity @s data.decrypto.book_binding_version set value 1b
''')
    change('game/resume','execute if score @s dc_state matches 1..8 at @s', 'function decrypto:input/migrate_books\nexecute if score @s dc_state matches 1..8 at @s')
    change('game/start','scoreboard players set @s dc_sync 0','scoreboard players set @s dc_sync 0\ndata modify entity @s data.decrypto.book_binding_version set value 1b\ndata remove entity @s data.decrypto.legacy_books')
    change('round/start_white_prompt','execute if score @s dc_mode matches 4 run return', 'data remove entity @s data.decrypto.legacy_books\ndata remove entity @s data.decrypto.round\nexecute if score @s dc_mode matches 4 run return')
    for name in ('round/start_white_prompt','round/start_black_prompt'):
        state=2 if 'white' in name else 4
        change(name, f'scoreboard players set @s dc_state {state}',f'function decrypto:input/new_book_token\nscoreboard players set @s dc_state {state}')
    path=ROOT/'input/give_book.mcfunction'
    text=path.read_text(encoding='utf8')
    if 'function decrypto:input/bind_table' not in text:
        item='\n'.join(line.replace('decrypto:{clue:1b}', 'decrypto:{clue:1b,table:$(table),round:$(round),token:$(token),team:$(team)}') if line.startswith('give ') else line for line in text.splitlines())
        item='\n'.join('$'+line if line.startswith('give ') else line for line in item.splitlines())
        write('input/give_book_item',item)
        write('input/give_book','''function decrypto:input/bind_table
execute unless score #input_ok dc_ctx matches 1 run return 0
execute unless score @s dc_encoder matches 1 run return 0
execute unless score @e[tag=dc.input_table,limit=1] dc_state matches 2 unless score @e[tag=dc.input_table,limit=1] dc_state matches 4 run return 0
execute as @e[tag=dc.input_table,limit=1] unless score @s dc_form matches 1.. run function decrypto:input/new_book_token
execute store result storage decrypto:book binding.table int 1 run scoreboard players get @s dc_id
execute store result storage decrypto:book binding.team int 1 run scoreboard players get @s dc_team
execute store result storage decrypto:book binding.round int 1 run scoreboard players get @e[tag=dc.input_table,limit=1] dc_round
execute store result storage decrypto:book binding.token int 1 run scoreboard players get @e[tag=dc.input_table,limit=1] dc_form
function decrypto:input/give_book_item with storage decrypto:book binding
''')
    item=(ROOT/'input/give_book_item.mcfunction').read_text(encoding='utf8')
    item='\n'.join('clear @s minecraft:writable_book[minecraft:custom_data~{decrypto:{clue:1b}}]' if line.startswith('clear ') else line for line in item.splitlines())
    write('input/give_book_item',item)
    write('input/check_book_token','''scoreboard players set #book_valid dc_ctx 0
execute if score @s ct_paused matches 1 run return 0
scoreboard players operation #book_team dc_ctx = @a[tag=dc.submitter,limit=1] dc_team
execute unless score @s dc_state matches 2 unless score @s dc_state matches 4 run return 0
execute unless data entity @e[tag=dc.submitted_book,limit=1] Item.components."minecraft:custom_data".decrypto.token run return run function decrypto:input/legacy_book_token
scoreboard players set #book_table dc_ctx -1
scoreboard players set #book_round dc_ctx -1
scoreboard players set #book_token dc_ctx -1
scoreboard players set #book_owner_team dc_ctx -1
execute store result score #book_table dc_ctx run data get entity @e[tag=dc.submitted_book,limit=1] Item.components."minecraft:custom_data".decrypto.table
execute store result score #book_round dc_ctx run data get entity @e[tag=dc.submitted_book,limit=1] Item.components."minecraft:custom_data".decrypto.round
execute store result score #book_token dc_ctx run data get entity @e[tag=dc.submitted_book,limit=1] Item.components."minecraft:custom_data".decrypto.token
execute store result score #book_owner_team dc_ctx run data get entity @e[tag=dc.submitted_book,limit=1] Item.components."minecraft:custom_data".decrypto.team
execute unless score @s dc_id = #book_table dc_ctx run return 0
execute unless score @s dc_round = #book_round dc_ctx run return 0
execute unless score @s dc_form = #book_token dc_ctx run return 0
execute unless score #book_owner_team dc_ctx = #book_team dc_ctx run return 0
scoreboard players set #book_valid dc_ctx 1
''')
    write('input/legacy_book_token','''execute if score #book_team dc_ctx matches 1 if data entity @s data.decrypto.legacy_books.white run scoreboard players set #book_valid dc_ctx 1
execute if score #book_team dc_ctx matches 2 if data entity @s data.decrypto.legacy_books.black run scoreboard players set #book_valid dc_ctx 1
''')
    change('input/check_book_drop','tag @s add dc.submitted_book','''tag @s add dc.submitted_book
scoreboard players set #book_valid dc_ctx 0
execute as @e[type=minecraft:marker,tag=dc.controller] if score @s dc_id = #ctx dc_ctx run function decrypto:input/check_book_token
execute unless score #book_valid dc_ctx matches 1 run return run tag @s remove dc.submitted_book''')
    change('input/accept_book','kill @e[type=minecraft:item,tag=dc.submitted_book,limit=1]', '''scoreboard players operation #book_team dc_ctx = @a[tag=dc.submitter,limit=1] dc_team
execute if score #book_team dc_ctx matches 1 run data remove entity @s data.decrypto.legacy_books.white
execute if score #book_team dc_ctx matches 2 run data remove entity @s data.decrypto.legacy_books.black
kill @e[type=minecraft:item,tag=dc.submitted_book,limit=1]''')


if __name__ == '__main__':
    build()
