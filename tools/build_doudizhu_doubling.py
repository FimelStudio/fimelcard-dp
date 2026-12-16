"""Classic three-seat pre-play doubling; separate landlord/farmer transfers."""
from pathlib import Path
import json

ROOT = Path(__file__).resolve().parents[1]
F = ROOT / 'data/doudizhu/function'
OBJECTIVES = {'dd_double': 'dummy', 'dd_factor': 'dummy', 'dd_dchosen': 'dummy',
              'dd_dtime': 'dummy', 'dd_depoch': 'dummy', 'dd_double_pick': 'trigger'}


def put(name, text):
    p = F / (name + '.mcfunction')
    p.parent.mkdir(parents=True, exist_ok=True)
    p.write_text(text.strip() + '\n', encoding='utf-8')


def edit(path, old, new):
    s = path.read_text(encoding='utf-8')
    if new in s:
        return
    assert old in s, (path, old)
    path.write_text(s.replace(old, new, 1), encoding='utf-8')


def build():
    put('double/begin', '''
execute unless score @s dd_double matches 1 run return 0
execute unless score @s dd_mode matches 0 run return 0
execute unless score @s dd_humans matches 3 run return 0
execute if score @s dd_lane matches 1..2 run return 0
scoreboard players operation #ctx dd_ctx = @s dd_id
function doudizhu:player/audience
scoreboard players add #double_serial dd_ctx 1
execute unless score #double_serial dd_ctx matches 1..10000000 run scoreboard players set #double_serial dd_ctx 1
scoreboard players operation @s dd_depoch = #double_serial dd_ctx
scoreboard players operation @e[tag=dd.actors] dd_depoch = @s dd_depoch
scoreboard players set @e[tag=dd.actors] dd_factor 1
scoreboard players set @e[tag=dd.actors] dd_dchosen 0
scoreboard players set @s dd_state 5
scoreboard players set @s dd_dtime 200
scoreboard players set @s dd_turn_clock 0
scoreboard players set @s dd_autopass -1
tellraw @a[tag=dd.audience] {text:"加倍阶段：10秒内选择不加倍×1、加倍×2或超级加倍×4；未选择视为不加倍。每名农民仅影响自己与地主之间的一份。",color:"gold"}
execute as @e[tag=dd.actors,tag=dd.bot] run function doudizhu:double/bot
tag @s add dd.current
# The first stage tick opens dialogs after the bidding callback has cleared its old window.
function doudizhu:input/sync
''')
    put('double/bot', '''
function doudizhu:action/context
function doudizhu:bot/bid_strength
scoreboard players set @s dd_factor 1
execute if score #bid_strength dd_ctx matches 19.. run scoreboard players set @s dd_factor 2
execute if score #bid_strength dd_ctx matches 28.. run scoreboard players set @s dd_factor 4
scoreboard players set @s dd_dchosen 1
function doudizhu:action/clear_context
''')
    put('double/reopen', '''
function doudizhu:action/context
execute if entity @e[tag=dd.current,scores={dd_state=5},limit=1] run function doudizhu:double/open
function doudizhu:action/clear_context
''')
    put('double/popup_all', '''
scoreboard players operation #ctx dd_ctx = @s dd_id
scoreboard players operation #double_table dd_ctx = @s dd_id
function doudizhu:player/audience
execute as @a[tag=dd.actors,tag=dd.audience,tag=ct.player] if score @s ct_id = #double_table dd_ctx run function doudizhu:double/reopen
function doudizhu:action/clear_context
tag @a[tag=dd.audience] remove dd.audience
tag @e[tag=dd.actors] remove dd.actors
''')
    put('double/tick', '''
execute if score @s ct_paused matches 1 run return 0
execute unless score @s dd_state matches 5 run return 0
execute if score @s dd_dtime matches 200 run function doudizhu:double/popup_all
scoreboard players remove @s dd_dtime 1
execute if score @s dd_dtime matches ..0 run function doudizhu:double/finish
''')
    put('double/finish', '''
execute unless score @s dd_state matches 5 run return 0
scoreboard players operation #ctx dd_ctx = @s dd_id
function doudizhu:player/audience
execute as @e[tag=dd.actors] unless score @s dd_factor matches 1 unless score @s dd_factor matches 2 unless score @s dd_factor matches 4 run scoreboard players set @s dd_factor 1
scoreboard players set @e[tag=dd.actors] dd_dchosen 1
scoreboard players set @s dd_dtime 0
scoreboard players set @s dd_state 3
scoreboard players operation @s dd_turn = @s dd_lord
tag @s add dd.current
execute as @e[tag=dd.actors] run tellraw @a[tag=dd.audience] [{selector:"@s"},{text:" 本局个人加倍系数 ×",color:"gray"},{score:{name:"@s",objective:"dd_factor"},color:"gold"}]
execute as @a[tag=dd.audience] run dialog clear @s
scoreboard players reset @a[tag=dd.audience] dd_double_pick
function doudizhu:round/announce
function doudizhu:system/refresh
function doudizhu:action/clear_context
''')
    put('double/handle', '''
execute if score @s ct_paused matches 1 run return 0
function doudizhu:action/context
scoreboard players operation #double_input dd_ctx = @s dd_double_pick
scoreboard players set @s dd_double_pick 0
function doudizhu:double/submit
function doudizhu:action/clear_context
''')
    put('double/submit', '''
execute unless entity @s[tag=dd.actor,tag=dd.player,tag=ct.player] run return 0
execute unless entity @e[tag=dd.current,scores={dd_state=5,dd_mode=0,dd_double=1,dd_humans=3},limit=1] run return 0
execute unless score @e[tag=dd.current,limit=1] dd_dtime matches 1..200 run return 0
execute unless score @s dd_id = @e[tag=dd.current,limit=1] dd_id run return 0
execute unless score @s ct_id = @e[tag=dd.current,limit=1] ct_id run return 0
execute if score @s dd_dchosen matches 1 run return 0
scoreboard players set #double_ten dd_ctx 10
scoreboard players operation #double_epoch dd_ctx = #double_input dd_ctx
scoreboard players operation #double_epoch dd_ctx /= #double_ten dd_ctx
execute unless score #double_epoch dd_ctx = @e[tag=dd.current,limit=1] dd_depoch run return 0
execute unless score #double_epoch dd_ctx = @s dd_depoch run return 0
scoreboard players operation #double_factor dd_ctx = #double_input dd_ctx
scoreboard players operation #double_factor dd_ctx %= #double_ten dd_ctx
execute unless score #double_factor dd_ctx matches 1 unless score #double_factor dd_ctx matches 2 unless score #double_factor dd_ctx matches 4 run return 0
scoreboard players operation @s dd_factor = #double_factor dd_ctx
scoreboard players set @s dd_dchosen 1
tellraw @s [{text:"已锁定本局个人加倍系数 ×",color:"green"},{score:{name:"@s",objective:"dd_factor"}}]
dialog clear @s
''')
    put('double/open', '''
execute unless score @e[tag=dd.current,limit=1] dd_state matches 5 run return 0
execute if score @s dd_dchosen matches 1 run return run tellraw @s [{text:"已选择 ×",color:"gold"},{score:{name:"@s",objective:"dd_factor"}},{text:"，等待加倍阶段结束。"}]
scoreboard players set @s dd_double_pick 0
scoreboard players enable @s dd_double_pick
function doudizhu:hud/view_context
function doudizhu:hand/build
function doudizhu:dialog/grid
data modify storage doudizhu:double grid set from storage doudizhu:ui grid
scoreboard players operation #double_seconds dd_ctx = @e[tag=dd.current,limit=1] dd_dtime
scoreboard players add #double_seconds dd_ctx 19
scoreboard players set #double_twenty dd_ctx 20
scoreboard players operation #double_seconds dd_ctx /= #double_twenty dd_ctx
execute store result storage doudizhu:double seconds int 1 run scoreboard players get #double_seconds dd_ctx
scoreboard players set #double_ten dd_ctx 10
scoreboard players operation #double_code dd_ctx = @e[tag=dd.current,limit=1] dd_depoch
scoreboard players operation #double_code dd_ctx *= #double_ten dd_ctx
scoreboard players add #double_code dd_ctx 1
execute store result storage doudizhu:double one int 1 run scoreboard players get #double_code dd_ctx
scoreboard players add #double_code dd_ctx 1
execute store result storage doudizhu:double two int 1 run scoreboard players get #double_code dd_ctx
scoreboard players add #double_code dd_ctx 2
execute store result storage doudizhu:double four int 1 run scoreboard players get #double_code dd_ctx
function doudizhu:double/show with storage doudizhu:double
''')
    put('double/show', '''
$function cardtable:dialog/with_actions {title:{text:"斗地主 · 出牌前加倍",color:"gold"},body:[{type:"minecraft:plain_message",width:440,contents:{text:"剩余$(seconds)秒，超时不加倍，提交后锁定。农民只加倍自己与地主的一份，地主加倍影响两份。赢副制仍按胜局记1分。",color:"gray"}},{type:"minecraft:plain_message",width:690,contents:$(grid)}],columns:3,actions:[{label:{text:"不加倍 ×1"},action:{type:"minecraft:run_command",command:"trigger dd_double_pick set $(one)"}},{label:{text:"加倍 ×2"},action:{type:"minecraft:run_command",command:"trigger dd_double_pick set $(two)"}},{label:{text:"超级加倍 ×4"},action:{type:"minecraft:run_command",command:"trigger dd_double_pick set $(four)"}}],exit_action:{label:{text:"稍后选择（Q重开）"},action:{type:"minecraft:run_command",command:"trigger dd_action set 104"}}}
''')
    put('double/score', '''
# Two independent transfers conserve zero-sum points even for unequal farmer factors.
scoreboard players set #lord_factor dd_ctx 1
scoreboard players operation #score_table dd_ctx = @s dd_id
scoreboard players set @e[tag=dd.actors] dd_points 0
execute if score @s dd_double matches 1 as @e[tag=dd.actors] if score @s dd_seat = #lord dd_ctx if score @s dd_factor matches 1 run scoreboard players set #lord_factor dd_ctx 1
execute if score @s dd_double matches 1 as @e[tag=dd.actors] if score @s dd_seat = #lord dd_ctx if score @s dd_factor matches 2 run scoreboard players set #lord_factor dd_ctx 2
execute if score @s dd_double matches 1 as @e[tag=dd.actors] if score @s dd_seat = #lord dd_ctx if score @s dd_factor matches 4 run scoreboard players set #lord_factor dd_ctx 4
scoreboard players set #double_enabled dd_ctx 0
scoreboard players operation #double_enabled dd_ctx = @s dd_double
execute as @e[tag=dd.actors] unless score @s dd_seat = #lord dd_ctx run function doudizhu:double/score_farmer
''')
    put('double/score_farmer', '''
scoreboard players operation #share dd_ctx = #unit dd_ctx
scoreboard players operation #share dd_ctx *= #lord_factor dd_ctx
execute if score #double_enabled dd_ctx matches 1 if score @s dd_factor matches 2 run scoreboard players operation #share dd_ctx += #share dd_ctx
execute if score #double_enabled dd_ctx matches 1 if score @s dd_factor matches 4 run scoreboard players operation #share dd_ctx += #share dd_ctx
execute if score #double_enabled dd_ctx matches 1 if score @s dd_factor matches 4 run scoreboard players operation #share dd_ctx += #share dd_ctx
scoreboard players operation @s dd_points = #share dd_ctx
execute if score #winner dd_ctx = #lord dd_ctx run scoreboard players operation @s dd_points -= #share dd_ctx
execute if score #winner dd_ctx = #lord dd_ctx run scoreboard players operation @s dd_points -= #share dd_ctx
execute as @e[tag=dd.actors] if score @s dd_id = #score_table dd_ctx if score @s dd_seat = #lord dd_ctx run scoreboard players operation @s dd_points -= #share dd_ctx
execute if score #winner dd_ctx = #lord dd_ctx as @e[tag=dd.actors] if score @s dd_id = #score_table dd_ctx if score @s dd_seat = #lord dd_ctx run scoreboard players operation @s dd_points += #share dd_ctx
execute if score #winner dd_ctx = #lord dd_ctx as @e[tag=dd.actors] if score @s dd_id = #score_table dd_ctx if score @s dd_seat = #lord dd_ctx run scoreboard players operation @s dd_points += #share dd_ctx
''')
    additions = '\n'.join(f'scoreboard objectives add {o} {kind}' for o, kind in OBJECTIVES.items())
    edit(F/'load.mcfunction', 'scoreboard objectives add dd_ctx dummy', additions+'\nscoreboard objectives add dd_ctx dummy')
    edit(F/'game/init_table.mcfunction', '# 设置保存在控制器上', 'execute unless score @s dd_double matches 0..1 run scoreboard players set @s dd_double 0\n# 设置保存在控制器上')
    edit(F/'deal/start.mcfunction', 'execute as @e[tag=dd.actors] run scoreboard players set @s dd_action 0', 'scoreboard players set @e[tag=dd.actors] dd_factor 1\nscoreboard players set @e[tag=dd.actors] dd_dchosen 0\nscoreboard players reset @a[tag=dd.audience] dd_double_pick\nexecute as @e[tag=dd.actors] run scoreboard players set @s dd_action 0')
    edit(F/'bid/finish.mcfunction', 'function doudizhu:round/announce', 'function doudizhu:double/begin\nexecute if score @s dd_state matches 5 run return 0\nfunction doudizhu:round/announce')
    edit(F/'tick.mcfunction', 'function doudizhu:music/tick', 'execute as @a[tag=dd.player,scores={dd_double_pick=1..}] unless score @s ct_paused matches 1 run function doudizhu:double/handle\nexecute as @e[type=minecraft:marker,tag=dd.controller,scores={dd_state=5}] unless score @s ct_paused matches 1 at @s run function doudizhu:double/tick\nfunction doudizhu:music/tick')
    edit(F/'dialog/open.mcfunction', 'execute unless score @e[tag=dd.current,limit=1] dd_state matches 2..3', 'execute if score @e[tag=dd.current,limit=1] dd_state matches 5 run function doudizhu:double/open\nexecute if score @e[tag=dd.current,limit=1] dd_state matches 5 run return run function doudizhu:action/clear_context\nexecute unless score @e[tag=dd.current,limit=1] dd_state matches 2..3')
    edit(F/'input/sync.mcfunction', 'scoreboard players operation #tool_phase dd_ctx = @s dd_state', 'scoreboard players operation #tool_phase dd_ctx = @s dd_state\nexecute if score @s dd_state matches 5 run scoreboard players set #tool_turn dd_ctx -1')
    edit(F/'input/sync_player.mcfunction', 'execute unless score #tool_phase dd_ctx matches 2..3 run', 'execute unless score #tool_phase dd_ctx matches 2..3 unless score #tool_phase dd_ctx matches 5 run')
    edit(F/'game/finish.mcfunction', 'execute unless score @s dd_humans matches 4 as @e[tag=dd.actors] run function doudizhu:game/score', 'execute unless score @s dd_humans matches 4 unless score #scoring dd_ctx matches 1 run function doudizhu:double/score\nexecute unless score @s dd_humans matches 4 as @e[tag=dd.actors] run function doudizhu:game/score')
    p=F/'game/score.mcfunction'; s=p.read_text(encoding='utf-8')
    if 'scoreboard players operation @s dd_points =' in s:
        a=s.index('scoreboard players operation @s dd_points ='); b=s.index('scoreboard players add @s dd_total 0',a); p.write_text(s[:a]+s[b:],encoding='utf-8')
    p=F/'player/clear_state.mcfunction'; s=p.read_text(encoding='utf-8'); extra='\n'.join(f'scoreboard players reset @s {o}' for o in ['dd_factor','dd_dchosen','dd_depoch','dd_double_pick'])+'\n';
    if 'reset @s dd_double_pick' not in s:p.write_text(s+extra,encoding='utf-8')
    settings=ROOT/'data/cardtable/function/settings'
    edit(settings/'apply_10.mcfunction', 'execute unless score #setting_field ct_ctx matches 1..11 run return 0', 'execute if score #setting_field ct_ctx matches 12 unless score #setting_value ct_ctx matches 0..1 run return 0\nexecute if score #setting_field ct_ctx matches 12 unless score @s dd_mode matches 0 run return 0\nexecute unless score #setting_field ct_ctx matches 1..12 run return 0')
    edit(settings/'apply_10.mcfunction','scoreboard players add @s ct_ch_epoch 1','execute if score #setting_field ct_ctx matches 12 run scoreboard players operation @s dd_double = #setting_value ct_ctx\nscoreboard players add @s ct_ch_epoch 1')
    edit(settings/'render_10.mcfunction','function cardtable:settings/show_10 with storage cardtable:settings','''execute unless score @s dd_double matches 0..1 run scoreboard players set @s dd_double 0
scoreboard players operation #setting_current ct_ctx = @s dd_double
data modify storage cardtable:settings field12 set value {text:"出牌前加倍（10秒）：",color:"gray",extra:[]}
scoreboard players set #setting_fieldbase ct_ctx 12000
scoreboard players operation #setting_fieldbase ct_ctx += #setting_base ct_ctx
execute if score @s dd_mode matches 0 run function cardtable:settings/choice {field:12,value:0,label:{text:"关闭"}}
execute if score @s dd_mode matches 0 run function cardtable:settings/choice {field:12,value:1,label:{text:"开启"}}
execute unless score @s dd_mode matches 0 run data modify storage cardtable:settings field12 set value {text:"出牌前加倍：仅标准3人模式可选",color:"dark_gray"}
function cardtable:settings/show_10 with storage cardtable:settings''')
    edit(settings/'show_10.mcfunction','"contents":$(field11)},','"contents":$(field11)},{"type":"minecraft:plain_message","width":440,"contents":$(field12)},')
    # Keep the explicit uninstall inventory current without rewriting unrelated games.
    p=ROOT/'tools/uninstall_manifest.json'; m=json.loads(p.read_text(encoding='utf-8')); m['objectives']=sorted(set(m['objectives'])|set(OBJECTIVES)); m['storages']=sorted(set(m['storages'])|{'doudizhu:double'}); p.write_text(json.dumps(m,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
    u=ROOT/'data/cardtable/function/uninstall'
    p=u/'finish.mcfunction'; s=p.read_text(encoding='utf-8'); marker='scoreboard objectives remove dd_ctx'; missing='\n'.join('scoreboard objectives remove '+o for o in OBJECTIVES if 'scoreboard objectives remove '+o+'\n' not in s); p.write_text(s.replace(marker,missing+'\n'+marker) if missing else s,encoding='utf-8')
    p=u/'player.mcfunction'; s=p.read_text(encoding='utf-8');
    for o in OBJECTIVES:
        if f'scoreboard players reset @s {o}\n' not in s:s+=f'scoreboard players reset @s {o}\n'
    p.write_text(s,encoding='utf-8')


if __name__=='__main__':
    build()
