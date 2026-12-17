"""谍报聊天、对话框入口与结算边界修复。"""
from pathlib import Path
import re
ROOT=Path(__file__).resolve().parents[1]/'data/decrypto/function'

def edit(name,fn):
 p=ROOT/(name+'.mcfunction');p.write_text(fn(p.read_text(encoding='utf8')).rstrip()+'\n',encoding='utf8')

def prefix(name,lines):
 def apply(t):
  for line in lines:t=t.replace(line+'\n','')
  return '\n'.join(lines)+'\n'+t
 edit(name,apply)

def build():
 # 七秒结算期必须先拒绝旧按钮，不能先计分、发消息再返回。
 prefix('round/resolve_guess',['execute if score @s dc_review matches 1.. run return 0'])
 edit('guess/phase',lambda t:t.replace('execute unless score #phase dc_ctx matches 5..8 run return 0','execute unless score #phase dc_ctx matches 5..8 run return 0\nexecute if score @e[tag=dc.guess_table,limit=1] dc_review matches 1.. run return 0') if 'dc_review' not in t else t)
 # 同刻有效答题窗口优先；记录书仍返还，下一刻可再次主动打开。
 for name in ('input/use_guess','timer/recover_guess'):
  anchor='function decrypto:input/give_guess'
  edit(name,lambda t:t.replace('execute if entity @s[tag=dc.ui_opened] run return 0\n','').replace(anchor,anchor+'\nexecute if entity @s[tag=dc.ui_opened] run return 0'))
 edit('notes/use_item',lambda t:t if 'dc.ui_opened' in t else t.replace('function decrypto:notes/open_history','execute if entity @s[tag=dc.ui_opened] run return 0\nfunction decrypto:notes/open_history'))
 for name in ('prompt/show','guess/show','notes/history_dialog','timer/show_notice'):
  flags=['tag @s add dc.ui_opened',('tag @s add dc.ui_guess' if name=='guess/show' else 'tag @s remove dc.ui_guess')]
  edit(name,lambda t,flags=flags:'\n'.join(line for line in t.splitlines() if line not in flags).replace('$dialog show','\n'.join(flags)+'\n$dialog show'))
 # 暂时关闭只移除窗口标记，草稿仍保留。
 close='execute if score #guess_command dc_ctx matches 91 run '
 edit('guess/handle',lambda t:t if close+'tag @s remove dc.ui_guess' in t else t.replace(close+'return run dialog clear @s',close+'tag @s remove dc.ui_guess\n'+close+'return run dialog clear @s'))
 prefix('guess/confirm', ['tag @s remove dc.ui_guess'])
 edit('sync/resolve',lambda t:t.replace('@a[tag=dc.audience,scores={dc_gserial=1..}]','@a[tag=dc.audience,tag=dc.ui_guess]'))
 edit('review/begin',lambda t:t if 'tag=dc.ui_guess' in t else t.replace('function decrypto:input/clear_guess','execute as @a[tag=dc.audience,tag=dc.ui_guess] run dialog clear @s\ntag @a[tag=dc.audience] remove dc.ui_guess\nscoreboard players reset @a[tag=dc.audience] dc_gserial\nfunction decrypto:input/clear_guess'))
 # 缺失提示也保留合法空白行，而不是生成不可解析的extra:[]。
 edit('guess/row',lambda t:t if 'row.contents.extra[0]' in t else t.replace('data modify storage decrypto:guess dialog.body append from storage decrypto:guess row','execute unless data storage decrypto:guess row.contents.extra[0] run data remove storage decrypto:guess row.contents.extra\ndata modify storage decrypto:guess dialog.body append from storage decrypto:guess row',1))
 # 同步提交已有全桌确认，提交者不再额外收到同义确认。
 edit('prompt/receive',lambda t:t.replace('tellraw @s {"translate":"fimel_card.game.06.decrypto.prompt.receive.text_001"','execute unless score @e[tag=dc.form_controller,limit=1] dc_sync matches 1 run tellraw @s {"translate":"fimel_card.game.06.decrypto.prompt.receive.text_001"') if 'run tellraw @s' not in t else t)
 edit('input/accept_book',lambda t:t.replace('tellraw @a[tag=dc.submitter,limit=1]','execute unless score @s dc_sync matches 1 run tellraw @a[tag=dc.submitter,limit=1]') if 'dc_sync matches 1 run tellraw' not in t else t)
 # 重建检测顺序：先处理超时和有效操作，记录书最后处理，避免覆盖答题。
 p=ROOT/'tick.mcfunction';lines=p.read_text(encoding='utf8').splitlines()
 lines=[x for x in lines if not any(x.endswith('run function decrypto:'+n) for n in ('timer/drop_notice','notes/drop','input/find_note_drop')) and x!='tag @a remove dc.ui_opened']
 at=lines.index('tag @a remove dc.notice_opened');lines.insert(at,'tag @a remove dc.ui_opened')
 at=next(i for i,x in enumerate(lines) if x.startswith('# 加密对话框工具'))
 lines.insert(at,"execute as @e[type=minecraft:item] unless score @s ct_paused matches 1 unless entity @s[tag=ct.paused_return] if items entity @s contents minecraft:purple_dye[minecraft:custom_data~{decrypto:{tool:'timeout'}}] run function decrypto:timer/drop_notice")
 at=next(i for i,x in enumerate(lines) if x.startswith('# 只有内容超过'))
 lines[at:at]=["execute as @e[type=minecraft:item] unless score @s ct_paused matches 1 unless entity @s[tag=ct.paused_return] if items entity @s contents minecraft:book[minecraft:custom_data~{decrypto:{tool:'notes'}}] run function decrypto:notes/drop",'execute as @a[tag=dc.player,scores={dc_drop_book=1..}] unless score @s ct_paused matches 1 unless entity @s[tag=ct.paused_return] at @s run function decrypto:input/find_note_drop','']
 p.write_text(re.sub(r'\n{3,}', '\n\n', '\n'.join(lines))+'\n',encoding='utf8')
 edit('input/find_drop',lambda t:t.replace('function decrypto:input/find_note_drop\n',''))
 for tag in ('dc.ui_opened','dc.ui_guess'):
  edit('player/clear_state',lambda t,tag=tag:t if 'tag @s remove '+tag in t else t+'\ntag @s remove '+tag)

if __name__=='__main__':build()
