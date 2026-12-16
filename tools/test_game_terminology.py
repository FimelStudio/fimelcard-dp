"""Regressions for game terms that must not be translated word for word."""
import json,re,unittest
import i18n


class GameTerminologyTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.records=json.loads(i18n.SOURCE.read_text(encoding='utf8'))
        cls.languages={locale:json.loads((i18n.RP/f'assets/card/lang/{locale}.json').read_text(encoding='utf8')) for locale in ('en_us','ja_jp')}

    def translations(self,namespace,source,locale):
        values=[self.languages[locale][r['key']] for r in self.records if r['namespace']==namespace and r['zh_cn']==source]
        self.assertTrue(values,(namespace,source))
        return values

    def test_capture_is_not_eating_children(self):
        for ns in ('chess','xiangqi'):
            for value in self.translations(ns,'（吃子）','en_us'):self.assertIn('capture',value.lower())
            for value in self.translations(ns,'（吃子）','ja_jp'):self.assertIn('駒を取る',value)
        for r in self.records:
            if r['namespace'] not in ('chess','xiangqi','gomoku','weiqi'):continue
            self.assertNotRegex(self.languages['en_us'][r['key']],r'(?i)\beat(?:ing|en)?\b|regret|repent|\bchild(?:ren)?\b')
            self.assertNotRegex(self.languages['ja_jp'][r['key']],r'子供|子ども|後悔')

    def test_pass_and_not_yet_played_are_distinct(self):
        for ns in ('doudizhu','guandan'):
            for v in self.translations(ns,'不出','en_us'):self.assertEqual(v.strip().lower(),'pass')
            for v in self.translations(ns,'不出','ja_jp'):self.assertEqual(v.strip(),'パス')
            for v in self.translations(ns,'尚未出牌','en_us'):self.assertNotEqual(v.strip().lower(),'passed')
        for v in self.translations('guandan',' 不出。','en_us'):self.assertIn('passed',v.lower())
        for v in self.translations('doudizhu',' 不叫。','en_us'):self.assertIn('passed',v.lower())

    def test_same_chinese_piece_name_depends_on_game(self):
        for ns,name,english in [('chess','马','Knight'),('xiangqi','马','Horse'),('chess','象','Bishop'),('xiangqi','相／象','Elephant')]:
            for value in self.translations(ns,name,'en_us'):self.assertEqual(value.strip(),english)

    def test_roles_and_reload_do_not_gain_unrelated_meanings(self):
        for r in self.records:
            value=self.languages['ja_jp'][r['key']]
            if r['namespace']=='bullshit':self.assertNotRegex(value,r'視覚障害|愚か者|偉大な賢')
            if r['namespace']=='sanguosha':self.assertNotIn('リ主公',value)
            if r['namespace']=='uno':self.assertNotIn('電話',value)

    def test_draw_is_not_drawing_a_picture(self):
        for ns in ('chess','xiangqi','gomoku'):
            for source in ('同意和棋','拒绝和棋'):
                for value in self.translations(ns,source,'ja_jp'):
                    self.assertIn('引き分け',value)
        for value in self.translations('chess','升变为后','en_us'):
            self.assertIn('Queen',value)
        for value in self.translations('xiangqi','帅／将','en_us'):
            self.assertEqual(value,'General')

    def test_bids_cards_and_go_points_are_not_literal_misreadings(self):
        for value in self.translations('doudizhu','不叫','en_us'):
            self.assertEqual(value,'Pass')
        for value in self.translations('guandan','同花顺 10JQKA（梅花）','en_us'):
            self.assertIn('Straight Flush',value)
            self.assertIn('Clubs',value)
        for value in self.translations('guandan','单张 大王','en_us'):
            self.assertEqual(value,'Single Big Joker')
        for value in self.translations('weiqi','7½目','en_us'):
            self.assertEqual(value,'7½ points')

    def test_queen_rank_is_not_the_drop_control(self):
        for source in ('单张 Q','对子 Q'):
            self.assertEqual(i18n.template(source), (source, []))
        self.assertEqual(i18n.template('按Q出牌')[1], [{'keybind':'key.drop'}])
        for value in self.translations('guandan','单张 Q','en_us'):
            self.assertEqual(value,'Single Q')


if __name__=='__main__':unittest.main()
