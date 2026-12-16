"""真实每手时钟与自动过牌开关回归；仅把过牌／超时终点桥接为计数器。"""
import json
import sys
import test_uno as base
from build_guandan_settings import FIELDS


class Fixtures(base.Fixtures):
    def case(self, name, commands):
        if name=='real_reload':self.optional_cases()
        super().case(name,commands)

    def setup_game(self,prefix):
        c=self.setup()+[f'tag {base.A} add ct.controller',f'tag {base.A} add {prefix}.current',f'tag {base.A} add {prefix}.controller',
                        f'tag {base.person(1)} add {prefix}.player',f'tag {base.person(1)} add {prefix}.audience']
        values=({'dd_state':3,'dd_id':101,'dd_turn':1,'dd_auto_seat':1,'dd_autopass':100,'dd_type':1,'dd_turn_clock':600,'dd_turn_limit':30}
                if prefix=='dd' else {'gd_state':3,'gd_turn':1,'gd_auto':100,'gd_anim':0,'gd_limit':30,'gd_clock':600,'gd_lastkind':1})
        for key,value in values.items():c += [f'scoreboard players set {base.A} {key} {value}']
        for key,value in {prefix+'_id':101,prefix+'_table':101,prefix+'_seat':1}.items():c += [f'scoreboard players set {base.person(1)} {key} {value}']
        return c+['scoreboard players set #auto_end ut 0','scoreboard players set #normal_end ut 0']

    def optional_cases(self):
        for game,prefix in [('doudizhu','dd'),('guandan','gd')]:
            clock='dd_turn_clock' if prefix=='dd' else 'gd_clock'
            cached='dd_autopass' if prefix=='dd' else 'gd_auto'
            step=([f'execute as {base.A} at @s run function {game}:autopass/tick'] if prefix=='dd' else [])+[f'execute as {base.A} at @s run function {game}:clock/tick']
            self.file(prefix+'_steps',step+['scoreboard players remove #steps ut 1',f'execute if score #steps ut matches 1.. run function uno_test:{prefix}_steps'])
            for fast in (0,1):
                n=120 if fast==0 else 100
                c=self.setup_game(prefix)+[f'scoreboard players set {base.A} {prefix}_fastpass {fast}',f'scoreboard players set #steps ut {n}',f'function uno_test:{prefix}_steps']
                c+=self.score('#auto_end','ut',fast,f'{prefix}_setting_{fast}_controls_five_second_pass')
                if fast==0:
                    c+=self.score(base.A,cached,100,f'{prefix}_disabled_retains_unbeatable_cache')
                    c+=self.score(base.A,clock,480,f'{prefix}_disabled_keeps_normal_clock')
                    c+=[f'scoreboard players set {base.A} {clock} 1',f'execute as {base.A} at @s run function {game}:clock/tick']
                    c+=self.score('#normal_end','ut',1,f'{prefix}_disabled_normal_timeout_still_works')
                base.Fixtures.case(self,f'{prefix}_fastpass_{fast}',c)
            c=self.setup_game(prefix)+[f'scoreboard players set {base.A} {prefix}_fastpass 0',f'scoreboard players set {base.A} {clock} 0']
            if prefix=='gd':c+=[f'scoreboard players set {base.A} gd_limit 0']
            c+=['scoreboard players set #steps ut 120',f'function uno_test:{prefix}_steps']
            c+=self.score('#auto_end','ut',0,f'{prefix}_disabled_unlimited_never_fast_passes')+self.score('#normal_end','ut',0,f'{prefix}_unlimited_waits_for_manual_pass')
            base.Fixtures.case(self,prefix+'_unlimited',c)

        c=self.setup_game('dd')+[f'scoreboard players set {base.A} dd_fastpass 0','scoreboard players set #hud_viewer dd_ctx 1',
            f'execute as {base.person(1)} run function doudizhu:hud/countdown']
        c+=self.score('#hud_ticks','ct_ctx',600,'dd_disabled_hud_uses_normal_time')
        c+=[f'scoreboard players set {base.A} dd_fastpass 1',f'execute as {base.person(1)} run function doudizhu:hud/countdown']
        c+=self.score('#hud_ticks','ct_ctx',100,'dd_enabled_hud_uses_fast_time')
        for p in ('dd','gd'):
            game='doudizhu' if p=='dd' else 'guandan'
            c=self.setup_game(p) if p=='gd' else c
            if p=='gd':
                c+=['data modify storage guandan:ui buttons set value []','scoreboard players set #ui_base gd_ctx 10000',f'scoreboard players set {base.A} gd_auto 0',f'execute as {base.person(1)} run function guandan:ui/play_buttons']
                c+=self.check('data storage guandan:ui buttons[{label:{text:"出牌",color:"aqua"}}]','gd_play_button_is_aqua')
            else:
                c+=['data modify storage doudizhu:ui controls set value []',f'scoreboard players set {base.A} dd_autopass 0',f'execute as {base.person(1)} run function doudizhu:dialog/play_buttons']
                c+=self.check('data storage doudizhu:ui controls[{label:{text:"出牌",color:"aqua"}}]','dd_play_button_is_aqua')
            storage='doudizhu:ui' if p=='dd' else 'guandan:ui'
            buttons='controls' if p=='dd' else 'buttons'
            cached='dd_autopass' if p=='dd' else 'gd_auto'
            function='dialog/play_buttons' if p=='dd' else 'ui/play_buttons'
            c += [f'scoreboard players set {base.A} {p}_fastpass 0',f'scoreboard players set {base.A} {cached} 100',
                  f'data modify storage {storage} {buttons} set value []',f'execute as {base.person(1)} run function {game}:{function}']
            c += [f'execute store success score #has_play ut run data get storage {storage} {buttons}[{{label:{{text:"出牌"}}}}]']
            c += self.score('#has_play','ut',0,p+'_disabled_unbeatable_hides_play')
            status='status' if p=='dd' else 'phase'
            message=('要不起：手牌中没有能压过上一手的组合，按正常操作时限等待，也可选择“不出”。' if p=='dd'
                     else '没有可跟的牌，按正常操作时限等待，也可选择不出。')
            c += self.check(f'data storage {storage} {{{status}:{{text:'+json.dumps(message,ensure_ascii=False)+'}}',p+'_disabled_dialog_has_normal_limit_message')
            base.Fixtures.case(self,p+'_button_and_hud',c)

        for fast in (0,1):
            c=self.setup_game('gd')+[f'scoreboard players set {base.A} gd_fastpass {fast}',
                f'scoreboard players set {base.person(1)} gd_fastpass {1-fast}', 'scoreboard players set #chat_fast ut 0',
                'scoreboard players set #chat_normal ut 0',f'execute as {base.A} run function guandan:autopass/check']
            c+=self.score('#chat_fast','ut',fast,'gd_chat_uses_controller_fast_setting_'+str(fast))
            c+=self.score('#chat_normal','ut',1-fast,'gd_chat_uses_controller_normal_setting_'+str(fast))
            base.Fixtures.case(self,'gd_chat_'+str(fast),c)

        c=self.setup_game('dd')+[f'execute as {base.A} run function doudizhu:game/init_table']
        c+=self.score(base.A,'dd_fastpass',1,'dd_legacy_tables_default_enabled')
        for value in (0,1,2):
            c+=['scoreboard players set #setting_field ct_ctx 11',f'scoreboard players set #setting_value ct_ctx {value}',f'execute as {base.A} run function cardtable:settings/apply_10']
            c+=self.score(base.A,'dd_fastpass',min(value,1),'dd_setting_value_'+str(value))
        c+=['scoreboard players set #setting_base ct_ctx 100000','data modify storage cardtable:settings close set value 100000',f'execute as {base.A} run function cardtable:settings/render_10']
        base.Fixtures.case(self,'dd_setting_roundtrip',c)

        c=self.setup_game('gd')+[f'scoreboard players set {base.A} ct_game 18',f'scoreboard players set {base.A} ct_state 0',f'execute as {base.A} run function guandan:game/init_table']
        c+=self.score(base.A,'gd_fastpass',1,'gd_legacy_tables_default_enabled')
        for value in (0,1,2):
            p=base.person(1)
            c += [f'scoreboard players set {p} gd_setnonce 1',f'scoreboard players set {p} gd_settable 101',f'scoreboard players operation {p} gd_setload = #ui_load gd_ctx',f'scoreboard players set {p} gd_settings {108000+value}',f'execute as {p} run function guandan:settings/save']
            c+=self.score(base.A,'gd_fastpass',min(value,1),'gd_setting_value_'+str(value))
        payload={key:choices[0][0] for _,key,_,choices in FIELDS};payload['close']=100000
        c+=['data merge storage guandan:settings '+json.dumps(payload),'scoreboard players set #setting_base gd_ctx 100000',f'execute as {base.A} run function guandan:settings/root']
        base.Fixtures.case(self,'gd_setting_roundtrip',c)


original=base.write_test_pack
def write_test_pack(out,source):
    target,expected=original(out,source)
    patches={
        'doudizhu/autopass/finish':'scoreboard players add #auto_end ut 1',
        'doudizhu/clock/submit':'scoreboard players add #normal_end ut 1',
        'guandan/game/pass':'scoreboard players add #auto_end ut 1',
        'guandan/clock/timeout':'scoreboard players add #normal_end ut 1',
        'guandan/system/context':'# Context tags supplied by the fixture',
        'guandan/autopass/probe':'scoreboard players set #probe_available gd_ctx 0',
        'cardtable/hud/append_countdown':'# Preserve hud_ticks for assertions',
        'cardtable/settings/open':'# Setting assignment is asserted separately',
        'guandan/settings/open':'# Setting assignment is asserted separately',
    }
    for key,body in patches.items():
        game,name=key.split('/',1);(target/f'data/{game}/function/{name}.mcfunction').write_text(body+'\n',encoding='utf8')
    path=target/'data/doudizhu/function/clock/tick.mcfunction'
    path.write_text(path.read_text(encoding='utf8').replace('@a[','@e['),encoding='utf8')
    path=target/'data/guandan/function/autopass/check.mcfunction'
    lines=[]
    for line in path.read_text(encoding='utf8').splitlines():
        if 'run tellraw' in line:
            key='#chat_fast' if '5秒' in line else '#chat_normal'
            line=line.split('run tellraw')[0].replace('@a[','@e[')+f'run scoreboard players add {key} ut 1'
        lines.append(line)
    path.write_text('\n'.join(lines)+'\n',encoding='utf8')
    return target,expected


if __name__=='__main__':
    base.Fixtures=Fixtures;base.write_test_pack=write_test_pack
    sys.exit(base.main())
