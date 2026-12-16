"""真实BetterTitle面板：密码固化、双队构建顺序、多桌与非加密者隔离。"""
import re
import sys
import test_uno as base


class Fixtures(base.Fixtures):
    def case(self, name, commands):
        if name == 'real_reload':
            self.password_cases()
        super().case(name, commands)

    def build(self):
        super().build()
        self.cases = [name for name in self.cases if name.startswith('dc_')]
        self.expected = [name for name in self.expected if name.startswith('dc_')]
        for i, name in enumerate(self.cases):
            key = 'case/' + name
            body = re.sub(r'schedule function uno_test:case/[^\s]+ 1t\n', '', self.files[key])
            next_function = 'case/' + self.cases[i+1] if i+1 < len(self.cases) else 'finish'
            self.files[key] = body + f'schedule function uno_test:{next_function} 1t\n'
        self.files['bootstrap'] = re.sub(r'schedule function uno_test:case/[^\s]+ 10t',
            'schedule function uno_test:case/' + self.cases[0] + ' 10t', self.files['bootstrap'])

    def password_cases(self):
        label = lambda side: 'fimel_card.game.06.decrypto.title.append_' + side + '_password.text_001'
        def source(panel, side):
            return f'panels[{panel}]'
        def digit(path, index, expected, name):
            return [f'data modify storage dc_test:assert value set value "{expected}"',
                    f'execute store success score #different ut run data modify storage dc_test:assert value set from storage dc_test:panels {path}[{2*index}].text',
                    f'execute unless data storage dc_test:panels {path}[{2*index}].text run scoreboard players set #different ut 1'] + self.score('#different','ut',0,name)
        for order in ((1,6,8),(6,1,8)):
            key = 'dc_order_' + ''.join(map(str, order))
            c = self.setup() + ['function decrypto:title/ensure_library', 'data modify storage fimel_title:io panels set value [[],[],[],[],[],[],[]]',
                'data modify storage dc_test:panels panels set value [[],[],[],[]]',
                f'tag {base.A} add dc.controller', f'tag {base.A} add dc.title_controller',
                f'scoreboard players set {base.A} dc_id 101', f'scoreboard players set {base.A} dc_state 2',
                f'scoreboard players set {base.A} dc_sync 1','scoreboard players set #ctx dc_ctx 101',
                'data modify storage decrypto:hud white set value {text:"",extra:[]}',
                'data modify storage decrypto:hud black set value {text:"",extra:[]}']
            for target, values in [(base.A, (1,2,3,4,3,2)), (base.B, (3,1,4,2,4,1))]:
                for obj,value in zip(('dc_w1','dc_w2','dc_w3','dc_b1','dc_b2','dc_b3'),values):
                    c += [f'scoreboard players set {target} {obj} {value}']
            for seat, panel, team, encoder in [(1,1,1,1),(6,2,2,1),(8,3,1,0)]:
                for obj,value in [('dc_panel',panel),('dc_team',team),('dc_encoder',encoder),('dc_id',101)]:
                    c += [f'scoreboard players set {base.person(seat)} {obj} {value}']
            for seat in order:
                c += [f'execute as {base.person(seat)} run function decrypto:title/build_player']
                # 保存真实提交给BetterTitle的文本；数字必须已固化，不接受缺失字段冒充相等。
                panel = {1:1,6:2,8:3}[seat]
                c += [f'data modify storage dc_test:panels panels[{panel}] set from storage fimel_title:io text']
            for panel, side, values in [(1,'white',(1,2,3)),(2,'black',(4,3,2))]:
                for i,value in enumerate(values,1):
                    c += digit(source(panel,side),i,value,key+'_'+side+'_'+str(i))
            c += ['scoreboard players set #leaked ut 0']
            for side in ('white','black'):
                c += [f'execute if data storage dc_test:panels panels[3][{{translate:"{label(side)}"}}] run scoreboard players set #leaked ut 1']
            c += self.score('#leaked','ut',0,key+'_non_encoder_has_no_password')
            # 第二桌及临时storage覆盖后，第一桌已保存的面板仍须保持原密码。
            c += ['data modify storage fimel_title:io panel_buffer set value []',
                  f'execute as {base.B} run function decrypto:title/append_black_password',
                  'data modify storage decrypto:title password set value {d1:9,d2:9,d3:9}']
            for panel,side,values in [(1,'white',(1,2,3)),(2,'black',(4,3,2))]:
                for i,value in enumerate(values,1):
                    c += digit(source(panel,side),i,value,key+'_after_other_table_'+side+'_'+str(i))
            super().case(key,c)


original = base.write_test_pack


def write_test_pack(out, source):
    target, expected = original(out, source)
    # 仅省略与密码无关的笔记和阶段提示；真实密码路由、面板构建及保存函数完整执行。
    for name in ('load_white_notes','load_black_notes','append_action'):
        (target/f'data/decrypto/function/title/{name}.mcfunction').write_text('# Not part of password display\n',encoding='utf8')
    return target, expected


if __name__ == '__main__':
    base.Fixtures = Fixtures
    base.write_test_pack = write_test_pack
    sys.exit(base.main())
