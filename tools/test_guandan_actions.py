"""真实服务端逐刻验证掼蛋人机行动、过牌清理与对话框颜色。"""
import re
import tempfile
from test_guandan_game import Suite as GameSuite, TABLE, OTHER, part, person, card, prepare_target
from test_guandan_cards import PACK, pick, run


class Suite(GameSuite):
    def fixture(self, values, cap=4, table=101, reset=True):
        seats = (1, 2, 3, 4) if cap == 4 else (1, 3, 5, 7)
        spare = [v for v in range(108) if v not in values]
        hands = {1: values}
        for i, seat in enumerate(seats[1:]):
            hands[seat] = tuple(spare[2*i:2*i+2])
        ctrl = TABLE if table == 101 else OTHER
        c = self.setup_game(cap, seats, table, reset) + self.start(table) + self.fixture_hands(hands, table)
        c += [f'scoreboard players set {ctrl} gd_turn 1', f'scoreboard players set {ctrl} gd_limit 0',
              f'tag {part(1, table)} add gd.bot']
        return c + self.call('system/context', table) + self.call('game/bump_epoch', table) + self.call('clock/reset', table)

    def bot_case(self, name, commands, assertions):
        self.file('assert/' + name, assertions)
        self.case(name, commands + ['scoreboard players set #bot_ticks gt 0',
                                   'schedule function guandan_test:bot_steps 1t',
                                   f'schedule function guandan_test:assert/{name} 75t'])

    def build(self):
        self.prepare()
        self.file('bot_steps', f'''execute as {TABLE} at @s run function guandan:clock/tick
execute as {TABLE} at @s run function guandan:bot/tick
scoreboard players add #bot_ticks gt 1
execute if score {TABLE} gd_turn matches 1 if score {TABLE} gd_state matches 3 if score #bot_ticks gt matches ..69 run schedule function guandan_test:bot_steps 1t
''')
        # 关闭自动过牌并保留旧缓存，也必须让人机正常跳过无法跟的牌。
        for fast in (0, 1):
            values = pick([3, 3, 4])
            c = self.fixture(values) + [f'scoreboard players set {TABLE} gd_fastpass {fast}',
                f'scoreboard players set {TABLE} gd_auto 100', f'scoreboard players set {TABLE} gd_lastkind 2',
                f'scoreboard players set {TABLE} gd_lastsize 2', f'scoreboard players set {TABLE} gd_lasthi 14',
                f'scoreboard players set {TABLE} gd_lastpow 0', f'scoreboard players set {TABLE} gd_lastseat 2']
            a = self.score(TABLE, 'gd_turn', 4, f'bot_no_response_{fast}_advances')
            a += self.score('#bot_ticks', 'gt', '..20', f'bot_no_response_{fast}_quick')
            a += self.score(part(), 'gd_count', 3, f'bot_no_response_{fast}_keeps_cards')
            self.bot_case('no_response_' + str(fast), c, a)

        values = pick([5, 5, 3, 4])
        c = self.fixture(values, 8) + [f'scoreboard players set {TABLE} gd_lastkind 2',
            f'scoreboard players set {TABLE} gd_lastsize 2', f'scoreboard players set {TABLE} gd_lasthi 4',
            f'scoreboard players set {TABLE} gd_lastpow 0', f'scoreboard players set {TABLE} gd_lastseat 3']
        a = self.score(TABLE, 'gd_turn', 7, 'bot_sparse_seats_advance')
        a += self.score(part(), 'gd_count', 2, 'bot_plays_legal_pair') + self.score('#bot_ticks', 'gt', '..20', 'bot_pair_response_quick')
        self.bot_case('legal_pair', c, a)

        values = pick([3,4,5,6,7], suits=[0]*5)
        c = self.fixture(values) + [f'scoreboard players set {TABLE} gd_lastkind 1',
            f'scoreboard players set {TABLE} gd_lastsize 1', f'scoreboard players set {TABLE} gd_lasthi 14',
            f'scoreboard players set {TABLE} gd_lastpow 0', f'scoreboard players set {TABLE} gd_lastseat 2']
        a = self.score(part(),'gd_count',0,'bot_straight_flush_can_answer_single')
        a += self.score(TABLE,'gd_lastkind',9,'bot_straight_flush_keeps_bomb_status')
        self.bot_case('flush_response',c,a)

        # 九、十张炸弹也进入候选，双逢人配不会把合法领出遗漏成“不出”。
        values = pick([3]*8) + (26, 80)
        c = self.fixture(values)
        a = self.score(part(), 'gd_count', 0, 'bot_ten_card_bomb_finishes_hand')
        a += self.score(TABLE, 'gd_lastsize', 10, 'bot_ten_card_bomb_size')
        a += self.score('#bot_ticks', 'gt', '..61', 'bot_wild_search_is_bounded')
        self.bot_case('ten_card_bomb', c, a)

        # 最大27张混合手牌不得仍搜索数百个不可能的组合。
        values = pick([3,3,3,4,4,5,5,6,7,8,9,10,11,12,13,14,2,2,15,16,6,7,8,9,10]) + (26,80)
        c = self.fixture(values) + self.call('bot/begin')
        c += ['scoreboard players set #queue_size gt 0', f'execute store result score #queue_size gt run data get entity {TABLE} data.guandan.bot.todo']
        a = self.score('#queue_size', 'gt', '..250', 'bot_filters_impossible_candidates')
        a += self.check(f'score {TABLE} gd_turn matches 2..8', 'bot_mixed_hand_advances')
        a += self.score('#bot_ticks', 'gt', '..61', 'bot_mixed_search_is_bounded')
        self.bot_case('mixed_hand', c, a)

        # 未找到候选、提交时缓存失效，两种情况都可从领出继续。
        for invalid in (False, True):
            label = str(invalid).lower()
            c = self.fixture(pick([3, 4])) + ['scoreboard players set #actor gd_ctx 1',
                f'scoreboard players set {TABLE} gd_best {0 if invalid else -1000000}',
                f'scoreboard players set {TABLE} gd_bestchoice 999', 'scoreboard players set @e[tag=gd.cards] gd_botpick 0']
            c += self.call('bot/finish') + self.score(TABLE, 'gd_turn', 4, f'bot_fallback_{label}_advances')
            c += self.score(part(), 'gd_count', 1, f'bot_fallback_{label}_plays_one')
            self.case('fallback_' + label, c)

        for passes in (0, 2):
            values = pick([3, 4])
            c = self.fixture(values) + [f'tag {part()} remove gd.bot', f'scoreboard players set {TABLE} gd_lastkind 1',
                f'scoreboard players set {TABLE} gd_lastseat 2', f'scoreboard players set {TABLE} gd_passes {passes}',
                f'scoreboard players set {card(values[0])} gd_sel 1', f'tag {card(values[0])} add gd.selected',
                'scoreboard players set #actor gd_ctx 1', 'scoreboard players set #other_card gt -1',
                'execute as @e[tag=gd.cards,scores={gd_owner=2},limit=1] run scoreboard players set @s gd_sel 1']
            c += self.call('game/pass') + self.score(card(values[0]), 'gd_sel', 0, f'pass_{passes}_clears_own_selection')
            c += self.count('@e[tag=gd.cards,scores={gd_owner=2,gd_sel=1}]', 1, f'pass_{passes}_preserves_other_selection')
            c += self.count('@e[tag=gd.selected,scores={gd_owner=1}]', 0, f'pass_{passes}_clears_selected_tag')
            self.case('pass_selection_' + str(passes), c)

        c = self.fixture(pick([3, 4])) + [f'tag {part()} remove gd.bot', f'scoreboard players set {TABLE} gd_lastkind 1',
            f'scoreboard players set {TABLE} gd_auto 0', f'execute as {person()} at @s run function guandan:ui/open']
        for text, color in [('出牌','aqua'), ('不出','red'), ('提示','white'), ('清空所选','white')]:
            c += self.check(f'data storage guandan:ui buttons[{{label:{{text:"{text}",color:"{color}"}}}}]', 'gd_button_' + color + str(len(c)))
        c += [f'tag {TABLE} add dd.current', f'scoreboard players set {TABLE} dd_autopass 0',
              'data modify storage doudizhu:ui controls set value []', f'execute as {person()} run function doudizhu:dialog/play_buttons']
        c += self.check('data storage doudizhu:ui controls[{label:{text:"不出",color:"red"}}]', 'dd_pass_button_red')
        self.case('button_colors', c)

        # 同位置另一张桌的手牌不能进入候选，也不能被清除选择。
        values = pick([3, 4])
        c = self.fixture(values) + self.fixture(pick([5,5]), table=202, reset=False)
        c += self.call('system/context', 202) + [f'scoreboard players set {card(pick([5,5])[0],202)} gd_sel 1']
        c += self.call('system/context') + [f'scoreboard players set {TABLE} gd_best -1000000', 'scoreboard players set #actor gd_ctx 1'] + self.call('bot/finish')
        c += self.score(part(1,202),'gd_count',2,'bot_other_table_hand_preserved')
        c += self.score(card(pick([5,5])[0],202),'gd_sel',1,'bot_other_table_selection_preserved')
        self.case('table_isolation', c)

        c = self.fixture((31,85)) + [f'scoreboard players set {TABLE} gd_level 7',
            'scoreboard players set #level gd_ctx 2'] + self.call('bot/begin')
        c += self.score('#wild','gd_ctx',2,'bot_uses_own_table_level')
        c += self.score('#bot_r3','gd_ctx',2,'bot_counts_current_wild_cards')
        self.case('level_context',c)

        self.file('all_bot_steps', f'''execute as {TABLE} at @s run function guandan:game/tick
scoreboard players add #round_ticks gt 1
execute if score {TABLE} gd_state matches 3 if score #round_ticks gt matches ..599 run schedule function guandan_test:all_bot_steps 1t
''')
        hands = {1:pick([3,3,4,4,5,5]), 2:pick([6,6,7,7,8,8]), 3:pick([9,9,10,10,11,11]), 4:pick([12,12,13,13,14,14])}
        c = self.fixture(hands[1]) + self.fixture_hands(hands) + self.call('system/context')
        c += ['tag @e[tag=gd.board] add gd.bot', f'scoreboard players set {TABLE} gd_turn 1',
              'scoreboard players set #round_ticks gt 0', 'schedule function guandan_test:all_bot_steps 1t',
              'schedule function guandan_test:assert/all_bots 605t']
        a = self.score(TABLE,'gd_state','4..5','all_bots_finish_round')
        a += self.call('system/context') + [f'execute as {TABLE} run function guandan_test:conservation']
        a += self.score('#total','gt',108,'all_bots_keep_108_cards') + self.score('#invalid','gt',0,'all_bots_keep_hand_counts')
        self.file('assert/all_bots',a)
        self.case('all_bots', c)

        self.finish()
        for name in self.cases:
            delay = 610 if name == 'all_bots' else 80
            key = 'case/' + name
            self.files[key] = re.sub(r'(schedule function guandan_test:[a-z_0-9/]+) 1t\n$', rf'\1 {delay}t\n', self.files[key])
        self.setup_ticks = len(self.cases)*80 + 700


if __name__ == '__main__':
    # 使用短路径临时世界，避免Windows长路径复制失败；不接触实际存档。
    tempfile.tempdir = str(PACK.parents[3] / 'resourcepacks')
    suite=Suite(); suite.build()
    raise SystemExit(run(suite, isolated=False, prefix='.gd-actions-', prepare_target=prepare_target))
