"""Localization boundaries: preserve game data, macros, component styles and order."""
import json
from pathlib import Path
import re
import unittest
import i18n


class LocalizationTests(unittest.TestCase):
    def test_japanese_names_and_protected_products(self):
        import japanese_localization as ja
        for source,expected in [('诸葛亮','諸葛亮'),('赵云','趙雲'),('观星','観星'),('龙胆','龍胆')]:
            self.assertEqual(ja.required(source),expected)
        for name in ('Fimel Card','Fimel Studio','Minecraft','Fast Card','UNO','BetterTitle'):
            self.assertEqual(ja.required(name,'cardtable'),name)
        self.assertEqual(ja.required('璀璨宝石','splendor'),'宝石の煌き')
        self.assertEqual(ja.required('情书','love_letter'),'ラブレター')

    def test_japanese_preserves_source_arguments(self):
        for record in json.loads(i18n.SOURCE.read_text(encoding='utf8')):
            chinese=i18n.language_template(record,'zh_cn')
            japanese=i18n.language_template(record,'ja_jp')
            args=lambda value:sorted(re.findall(r'(?<!%)%(\d+)\$s',value))
            self.assertEqual(args(chinese),args(japanese),record['key'])
            self.assertNotRegex(japanese,r'ZX(?:A|J|NL|CODE)\d*ZX',record['key'])
            if chinese and record.get('kind')!='layout':self.assertTrue(japanese,record['key'])
            for name in ('Fimel Card','Fimel Studio','Minecraft','Fast Card','UNO','BetterTitle'):
                if name in chinese:self.assertIn(name,japanese,record['key'])

    def test_japanese_missing_translation_fails_explicitly(self):
        import japanese_localization as ja
        with self.assertRaises(ValueError):
            ja.template({'key':'unreviewed','namespace':'cardtable','zh_cn':'尚未登记的全新测试句子不会被默默翻译','en_us':'This must not be used as a fallback.'})

    def test_japanese_wrap_respects_punctuation_and_row_width(self):
        import japanese_localization as ja
        source='カードを選んで「決定」を押してください。次の手番に進みます。'
        rows=ja.paragraph_rows(source,width=12)
        self.assertEqual(''.join(rows),source)
        self.assertTrue(all(len(row)<=12 for row in rows))
        self.assertTrue(all(not row.startswith(('、','。','」','）')) for row in rows))

    def test_semantic_control_components_keep_explicit_bindings(self):
        path=i18n.PACK/'data/skull/function/hand/menu.mcfunction'
        source=path.read_text(encoding='utf8')
        result=i18n.localize_output(path,source)
        self.assertEqual(result,source)
        self.assertIn('"with":[{"keybind":"key.drop"}]',result)
        self.assertNotIn('%%1$s',result)
        self.assertEqual(i18n.read_text(path,encoding='utf8'),source)

    def test_generic_english_polish_preserves_sanguosha_rows(self):
        record={'namespace':'sanguosha','context':'layout/test','kind':'layout','zh_cn':'手牌','en_us':'hand cards\uef1a'}
        i18n.polish_english([record])
        self.assertEqual(record['en_us'],'hand cards\uef1a')

    def test_empty_font_list_writes_are_guarded(self):
        source = 'data modify storage fimel_title:io neg_text_buffer[-1].extra[0].extra[].font set value "card:doudizhu/hand_neg"'
        result = i18n.guard_font_writes(source)
        self.assertTrue(result.startswith('execute if data storage fimel_title:io neg_text_buffer[-1].extra[0].extra[] run '))
        self.assertEqual(i18n.guard_font_writes(result), result)

    def test_nested_item_name_is_replaced_without_leaving_old_literal(self):
        source = '$data merge entity @s {item:{id:"minecraft:paper",components:{"minecraft:item_name":{translate:"label"}}},view_range:18f}'
        result = i18n.atomic_component_merges(source)
        self.assertIn('$data modify entity @s item.components."minecraft:item_name" set value {translate:"label"}', result)
        self.assertIn('view_range:18f', result)
        self.assertIn('id:"minecraft:paper"', result)
        metadata = 'data merge storage example:game {player:{score:4,name:"player",seat:2}}'
        self.assertEqual(i18n.atomic_component_merges(metadata), metadata)

    def test_text_leaf_reset_clears_prior_translation_and_keeps_macro_context(self):
        source = '$execute if score @s ca_side matches $(side) run data remove storage fimel_title:io text.extra[3].text'
        result = i18n.reset_component_content(source)
        self.assertIn('$execute if score @s ca_side matches $(side) run function cardtable:i18n/clear_content ', result)
        self.assertIn('"path":"text.extra[3]"', result)
        self.assertEqual(i18n.reset_component_content(result), result)
        helper = (i18n.PACK/'data/cardtable/function/i18n/clear_content.mcfunction').read_text(encoding='utf8')
        for field in ('text', 'translate', 'with', 'nbt', 'selector', 'keybind', 'fallback'):
            self.assertIn('$(path).'+field+'\n', helper)
        for field in ('font', 'color', 'extra', 'bold'):
            self.assertNotIn('$(path).'+field, helper)

    def test_component_merge_is_atomic_and_keeps_rule_metadata(self):
        source = 'execute if score #ui_card ll_ctx matches 2 run data merge storage love_letter:ui {role_name:"priest",role:{translate:"card.priest",fallback:"Priest"},glyph:"x"}'
        result = i18n.atomic_component_merges(source)
        self.assertIn('role_name:"priest"', result)
        self.assertIn('glyph:"x"', result)
        self.assertIn('data modify storage love_letter:ui role set value {translate:"card.priest",fallback:"Priest"}', result)
        self.assertNotIn('role:{', result)
        self.assertEqual(i18n.atomic_component_merges(result.splitlines()[0]), result.splitlines()[0])

    def test_entity_text_merge_is_replaced_without_rewriting_metadata(self):
        source = '$data merge entity @s {billboard:"vertical",text:{translate:"label",with:[$(name)]},background:0}'
        result = i18n.atomic_component_merges(source)
        self.assertIn('$data merge entity @s {billboard:"vertical",background:0}', result)
        self.assertIn('$data modify entity @s text set value {translate:"label",with:[$(name)]}', result)

    def test_plain_rule_merge_is_untouched(self):
        source = 'data merge storage example:game {seat:2,score:4,active:1b}'
        self.assertEqual(i18n.atomic_component_merges(source), source)

    def test_argument_audit_counts_placeholders_and_empty_arrays(self):
        from audit_translation_arguments import arguments_required,nodes
        self.assertEqual(arguments_required('100%% · %2$s · %1$s'),2)
        component={'translate':'fimel_card.test','with':[]}
        self.assertEqual(list(nodes(i18n.js(component))),[('fimel_card.test',0,'translate')])
        self.assertEqual(list(nodes(i18n.js({'stack':i18n.js(component)}))),[('fimel_card.test',0,'translate')])

    def test_nested_translated_hud_hint_receives_its_keybind_arguments(self):
        line='$data modify storage fimel_title:io text set value {translate:"fimel_card.game.22.splendor.hud.status.text_001",with:[{text:"$(round)"}],extra:[{nbt:"data.splendor.p$(turn).name",entity:"@s",interpret:true},{translate:"fimel_card.game.22.splendor.hud.status.text_002",color:"yellow"}]}'
        result=i18n.refresh_bindings('splendor','hud/status',line)
        nested=next(obj for obj in i18n.spans(result)[0] if 'text_002' in result[obj.start:obj.end] and 'with' in obj.keys and obj.start>result.index('{'))
        body=result[nested.start:nested.end]
        self.assertIn('"keybind":"key.use"',body)
        self.assertIn('"keybind":"key.attack"',body)
        self.assertIn('nbt:"data.splendor.p$(turn).name"',result)
        self.assertEqual(result,i18n.refresh_bindings('splendor','hud/status',result))

    def test_question_metadata_stays_string_valued(self):
        line='data modify storage wenfei:bank questions set value [{id:7,text:"测试问题"}]'
        result,_=i18n.localize_line('wenfei','test/metadata',line)
        self.assertIn('id:7,text:"fimel_card.',result)
        self.assertNotIn('id:7,"translate"',result)

    def test_function_argument_is_not_a_text_component(self):
        result,_=i18n.localize_line('catan','test/argument','function catan:notice {text:"测试消息"}')
        self.assertIn('{text:"fimel_card.',result)

    def test_command_example_does_not_turn_later_button_into_function_arguments(self):
        source='dialog show @s '+i18n.js({'type':'minecraft:notice','body':[{'type':'minecraft:plain_message','contents':{'text':'执行 /function doudizhu:admin/abort，中止游戏。'}}],'action':{'label':{'text':'关闭规则'},'width':140}})
        result,_=i18n.localize_line('doudizhu','rules/show',source)
        dialog=json.loads(result[len('dialog show @s '):])
        self.assertIn('translate',dialog['action']['label'])
        self.assertEqual(dialog['action']['label']['fallback'],'关闭规则')

    def test_literal_translation_key_is_repaired_as_a_component(self):
        record=i18n.entry('doudizhu','关闭规则','rules/show')
        source='dialog show @s '+i18n.js({'type':'minecraft:notice','action':{'label':{'text':record['key'],'color':'gold'},'width':140}})
        result,notes=i18n.localize_line('doudizhu','rules/show',source)
        label=json.loads(result[len('dialog show @s '):])['action']['label']
        self.assertEqual(label,{'translate':record['key'],'fallback':'关闭规则','color':'gold'})
        self.assertIn('关闭规则',notes)

    def test_all_generated_rule_buttons_use_translated_components(self):
        import build_game_rules
        for namespace in i18n.GAMES:
            source='dialog show @s '+i18n.js(build_game_rules.make_dialog(namespace))
            result,_=i18n.localize_line(namespace,i18n.RULE_CONTEXTS.get(namespace,'rules/show'),source)
            dialog=json.loads(result[len('dialog show @s '):])
            actions=dialog.get('actions',[dialog['action']] if 'action' in dialog else [])
            self.assertTrue(actions,namespace)
            for action in actions:
                label=action['label']
                self.assertIn('translate',label,namespace)
                self.assertNotIn('text',label,namespace)
                self.assertIn(label['translate'],i18n._by_key,namespace)

    def test_existing_rule_buttons_do_not_display_literal_translation_keys(self):
        import build_game_rules
        for namespace in i18n.GAMES:
            for path in (i18n.PACK/'data'/namespace/'function/rules').glob('*.mcfunction'):
                source=path.read_text(encoding='utf-8-sig')
                if not re.search(r'^\$?dialog show ',source,re.M):
                    continue
                dialog=build_game_rules.get_dialog(source)
                buttons=[dialog.get('action',{}),dialog.get('exit_action',{}),*dialog.get('actions',[])]
                for button in buttons:
                    label=button.get('label')
                    if isinstance(label,dict) and 'text' in label:
                        self.assertFalse(label['text'].startswith('fimel_card.'),str(path))

    def test_score_holders_are_identifiers(self):
        line='tellraw @a {score:{name:"@s",objective:"sk_wins"}}'
        self.assertEqual(i18n.localize_line('skull','test/score',line),(line,[]))

    def test_continued_macro_remains_one_command(self):
        path=i18n.PACK/'data/liars_holdem/function/testcase/continued.mcfunction'
        source='$tellraw @s {\\\n  text:"第$(round)轮"\\\n}\n'
        result=i18n.localize_output(path,source)
        commands=[line for line in result.splitlines() if not line.startswith('#')]
        self.assertEqual(len(commands),1)
        self.assertTrue(commands[0].startswith('$tellraw'))
        self.assertIn('$(round)',commands[0])

    def test_dynamic_label_keeps_its_argument(self):
        result,_=i18n.localize_line('skull','test/label','$function skull:ui/button {choice:12,label:"叫 $(number) 张花"}')
        self.assertIn('choice:12,label:{"translate":',result)
        self.assertIn('"with":[{"translate":"$(number)"',result)

    def test_component_label_is_inserted_as_a_component(self):
        result,_=i18n.localize_line('catan','test/consumer','$tellraw @s {text:"$(label)",color:"red"}')
        self.assertIn('"with":[$(label)]',result)
        self.assertIn('color:"red"',result)

    def test_serialized_item_is_localized_recursively(self):
        source='$function splendor:inventory/place {slot:0,item:\'minecraft:paper[minecraft:custom_name={text:"钻石发展卡"}]\'}'
        result,_=i18n.localize_line('splendor','test/item',source)
        self.assertIn('item:"minecraft:paper[',result)
        self.assertIn('custom_name={\\"translate\\":',result)
        self.assertIn('slot:0',result)

    def test_identical_items_keep_identical_components(self):
        line='give @s paper[minecraft:custom_name={text:"同款卡牌"},minecraft:lore=[{text:"相同效果"}]]'
        first,_=i18n.localize_line('splendor','inventory/card/0',line)
        second,_=i18n.localize_line('splendor','inventory/card/1',line)
        self.assertEqual(first,second)

    def test_dynamic_item_name_is_a_component(self):
        result,_=i18n.localize_line('skull','test/dynamic_item','$give @s paper[minecraft:item_name="$(name)"]')
        self.assertIn('minecraft:item_name={"translate":',result)
        self.assertIn('"with":[$(name)]',result)

    def test_postprocessors_read_chinese_source(self):
        source='$function skull:ui/button {choice:2,label:"叫 $(number) 张花"}'
        localized,_=i18n.localize_line('skull','test/source',source)
        restored=i18n.source_line('skull',localized)
        self.assertIn('label:"叫 $(number) 张花"',restored)
        self.assertNotIn('fimel_card.',restored)
        self.assertEqual(i18n.localize_line('skull','test/source',restored)[0],localized)

    def test_postprocessor_fallback_edits_are_preserved(self):
        source='tellraw @s {text:"按Q两次确认"}'
        localized,_=i18n.localize_line('catan','test/replace',source)
        restored=i18n.source_line('catan',localized.replace('两次确认','一次确认'))
        self.assertIn('按Q一次确认',restored)
        self.assertNotIn('按Q两次确认',restored)

    def test_source_reader_unwraps_compatibility_call(self):
        source='execute as @a run function cardtable:i18n/call '+i18n.js({'fn':'skull:ui/button','source':'storage','target':'skull:ui','path':'button','prefix':'button.','label':1,'line_count':0,'count_text':0,'name':0})
        self.assertEqual(i18n.source_line('skull',source),'execute as @a run function skull:ui/button with storage skull:ui button')

    def test_runtime_keyword_copy_keeps_a_component(self):
        source='data modify entity @s data.decrypto.keywords.white.extra[1].text set from storage decrypto:words selected[0]'
        result=i18n.normalize_copies('decrypto','words/save',source)
        self.assertIn('function cardtable:i18n/coerce',result)
        self.assertIn('data remove entity @s data.decrypto.keywords.white.extra[1].text',result)
        self.assertIn('merge from storage cardtable:i18n component',result)

    def test_player_authored_answer_copy_is_unchanged(self):
        source='data modify storage ito:hud answer.extra[1].text set from entity @s data.description'
        self.assertEqual(i18n.normalize_copies('ito','hud/card',source),source)

    def test_english_can_reorder_source_arguments(self):
        record={'key':'test','zh_cn':'$(player)支付$(amount)%','en_us':'$(amount)% paid by $(player)'}
        self.assertEqual(i18n.language_template(record,'en_us'),'%2$s%% paid by %1$s')

    def test_controls_are_client_keybind_components(self):
        fallback,args=i18n.template('$(player)按Q出牌、F弃牌，左Shift加右键，左键取消')
        self.assertEqual([v.get('keybind') for v in args[1:]],['key.drop','key.swapOffhand','key.sneak','key.use','key.attack'])
        record={'key':'test','zh_cn':'$(player)按Q出牌','en_us':'Press Q to play, $(player)'}
        self.assertEqual(i18n.language_template(record,'en_us'),'Press %2$s to play, %1$s')
        self.assertNotIn('Q',fallback)

    def test_card_queen_and_debug_keys_are_not_input_hints(self):
        for original in ('黑桃Q','桃(♥Q)','Iron Chain(♠Q)','10、J、Q、K、A','10, J, Q, K, A','F3+T','Q&A','Q'):
            self.assertEqual(i18n.input_mentions(original),[],original)
        source='共10、J、Q、K四种点数；按Q出牌'
        result,args=i18n.template(source)
        self.assertIn('10、J、Q、K',result)
        self.assertEqual(args,[{'keybind':'key.drop'}])

    def test_controls_roundtrip_to_original_chinese(self):
        source='$tellraw @s {text:"$(player)按Q，Shift或潜行右键；左键取消"}'
        localized,_=i18n.localize_line('catan','test/controls',source)
        self.assertIn('"keybind":"key.drop"',localized)
        self.assertEqual(i18n.localize_line('catan','test/controls',i18n.source_line('catan',localized))[0],localized)
        self.assertIn('Shift或潜行右键',i18n.source_line('catan',localized))

    def test_sneak_mouse_hint_uses_both_bindings(self):
        record={'key':'test','zh_cn':'潜行右键预约','en_us':'Sneak-right-click to reserve'}
        self.assertEqual(i18n.language_template(record,'en_us'),'hold %1$s and press %2$s to reserve')

    def test_translated_card_name_keeps_control_arguments(self):
        result,_=i18n.localize_line('hanabi','test/hand','data modify storage hanabi:item name set value "未知牌（Q出牌／F弃牌）"')
        self.assertIn('name set value {"translate":',result)
        self.assertIn('"keybind":"key.swapOffhand"',result)
        consumer,_=i18n.localize_line('hanabi','items','$give @s paper[minecraft:item_name={text:"$(name)"}]')
        self.assertIn('"with":[$(name)]',consumer)

    def test_upgraded_scalar_name_keeps_its_stable_key(self):
        old=i18n.entry('hanabi','隐藏牌（Q出牌）','test/legacy','value')
        new=i18n.component('hanabi','隐藏牌（Q出牌）','test/legacy','name')
        self.assertEqual(new['translate'],old['key'])
        path=i18n.PACK/'data/hanabi/function/testcase/legacy.mcfunction'
        source='# 原中文：'+i18n.js([old['key']])+'\ndata modify storage hanabi:item name set value '+i18n.js(old['key'])+'\n'
        result=i18n.localize_output(path,source)
        self.assertIn('# 原中文：["隐藏牌（Q出牌）"]',result)
        self.assertNotIn('# 原中文：["fimel_card.',result)

    def test_default_ito_description_is_translatable(self):
        source='execute if data entity @s {data:{description:""}} run data modify storage ito:hud answer.extra[1].text set value "尚未描述"'
        result,_=i18n.localize_text_leaf('ito','hud/card',source)
        self.assertIn('data remove storage ito:hud answer.extra[1].text',result)
        self.assertIn('merge value {"translate":',result)

    def test_showdown_name_is_component_but_card_glyph_is_text(self):
        source='data modify storage liars_holdem:showdown chat_card.text set from storage liars_holdem:card def.name'
        self.assertIn('function cardtable:i18n/coerce',i18n.normalize_copies('liars_holdem','showdown/append_card',source))
        glyph=source.replace('chat_card.text','card.text').replace('def.name','def.glyph')
        self.assertEqual(i18n.normalize_copies('liars_holdem','showdown/append_card',glyph),glyph)

    def test_existing_translation_is_unchanged(self):
        line='tellraw @s {translate:"fimel_card.test",fallback:"原中文",with:[{translate:"$(name)",fallback:"$(name)"}]}'
        self.assertEqual(i18n.localize_line('catan','test/existing',line),(line,[]))

    def test_component_leaf_mutation_preserves_other_fields(self):
        line='execute if score @s ca_edit matches 3 run data modify storage fimel_title:io text.text set value "银行兑换"'
        result,_=i18n.localize_text_leaf('catan','test/leaf',line)
        self.assertIn('data remove storage fimel_title:io text.text',result)
        self.assertIn('data modify storage fimel_title:io text merge value {"translate":',result)
        self.assertEqual(result.count('execute if score @s ca_edit matches 3 run '),2)

    def test_runtime_nbt_label_is_coerced_before_display(self):
        line='tellraw @a {nbt:"data.ito.theme.text",entity:"@s"}'
        result=i18n.bridge_scalars('ito','themes/check',line)
        self.assertIn('value set from entity @s data.ito.theme.text',result)
        self.assertIn('function cardtable:i18n/coerce',result)
        self.assertIn('interpret:true',result)

    def test_source_regeneration_is_idempotent(self):
        path=i18n.PACK/'data/magical_athlete/function/ui/pawn_label.mcfunction'
        source='$function magical_athlete:ui/button {code:$(code),label:"$(name)行动",color:"green"}\n'
        first=i18n.localize_output(path,source)
        self.assertEqual(i18n.localize_output(path,first),first)

    def test_catalog_and_language_files(self):
        rows=json.loads(i18n.SOURCE.read_text(encoding='utf-8'))
        keys=[r['key'] for r in rows]
        self.assertEqual(len(keys),len(set(keys)))
        self.assertEqual(rows,sorted(rows,key=i18n.sort_key))
        for record in rows:
            self.assertRegex(record['key'],r'^fimel_card\.(?:common\.[a-z_]+|game\.\d{2}\.[a-z_]+)\.[a-z0-9_.]+$')
            if not record['en_us']:
                self.assertEqual((record['namespace'],record.get('kind'),record.get('allow_empty_en')),('sanguosha','layout',True),record['key'])
            english=record['en_us']
            if record['namespace']=='cardtable' and record['context']=='menu/picker/about':
                # Creator display names are proper names, retained in both locales.
                english=english.replace('歪浪Ylong','Ylong').replace('水晶Cesmos','Cesmos').replace('橙子炒面包','chengzi_bucheng')
            self.assertNotRegex(english,r'[\u3400-\u9fff]',record['key'])
            self.assertEqual(sorted(i18n.MACRO.findall(record['zh_cn'])),sorted(i18n.MACRO.findall(record['en_us'])),record['key'])
        for locale in ('zh_cn','en_us','ja_jp'):
            path=i18n.RP/f'assets/card/lang/{locale}.json'
            data=json.loads(path.read_text(encoding='utf-8'))
            self.assertEqual([key for key in data if key.startswith('fimel_card.')],keys)
            for record in rows:
                self.assertEqual(data[record['key']],i18n.language_template(record,locale),record['key'])

    def test_reviewed_rules_cover_all_games_and_existing_keys(self):
        rules=json.loads((i18n.SOURCE.parent/'rules_english.json').read_text(encoding='utf8'))
        self.assertEqual(set(rules),set(i18n.GAMES))
        for namespace,entries in rules.items():
            for suffix in entries:
                rows=[r for r in i18n.catalog() if r['namespace']==namespace and r['context']==i18n.RULE_CONTEXTS.get(namespace,'rules/show') and r['key'].rsplit('.',1)[-1]==suffix]
                self.assertEqual(len(rows),1,(namespace,suffix))

    def test_rule_review_does_not_replace_another_pages_same_number(self):
        records=[dict(r) for r in i18n.catalog() if r['namespace']=='liars_holdem' and r['key'].endswith('.text_004') and r['context'] in ('rules/show','rules/hand_types')]
        i18n.polish_english(records)
        main=next(r for r in records if r['context']=='rules/show')
        secondary=next(r for r in records if r['context']=='rules/hand_types')
        self.assertIn('52-card deck',main['en_us'])
        self.assertEqual(secondary['en_us'].strip(),'Comparing Equal Hand Types')

    def test_runtime_keys_are_present(self):
        keys={r['key'] for r in i18n.catalog()}
        for path in (i18n.PACK/'data').rglob('*.mcfunction'):
            source='\n'.join(line for line in path.read_text(encoding='utf-8-sig').splitlines() if not line.lstrip().startswith('#'))
            for key in re.findall(r'fimel_card\.[a-z0-9_.]+',source):
                self.assertIn(key,keys,str(path))
        for path in i18n.RP.glob('assets/*/sounds.json'):
            for sound in json.loads(path.read_text(encoding='utf-8')).values():
                if isinstance(sound,dict) and sound.get('subtitle','').startswith('fimel_card.'):
                    self.assertIn(sound['subtitle'],keys,str(path))


if __name__=='__main__':
    # Isolated examples must not add test-only keys to the persistent catalog.
    i18n.catalog()
    original=list(i18n._catalog)
    try:
        result=unittest.main(exit=False).result
    finally:
        i18n._catalog=original
        i18n._dirty=False
    raise SystemExit(not result.wasSuccessful())
