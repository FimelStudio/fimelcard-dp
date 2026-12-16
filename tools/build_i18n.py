"""Extract/update localizable game text and build ordered resource-pack languages."""
from pathlib import Path
import argparse
import json
import i18n
from compact_game_functions import MARKER as COMPACT_MARKER


def build(apply=False, prune=False):
    changed = []
    for path in sorted((i18n.PACK / 'data').rglob('*.mcfunction')):
        before = path.read_text(encoding='utf-8-sig')
        import re
        # Sanguosha owns semantic fixed-width layout keys and has its own
        # final localization pass. Compacted output has already been localized;
        # its quoted macro operands are protocol data, not new text fields.
        relative=path.relative_to(i18n.PACK/'data')
        if relative.parts[0]=='sanguosha' or '_compact' in relative.parts or before.startswith(COMPACT_MARKER+'\n'):
            i18n.USED_KEYS.update(re.findall(r'fimel_card\.[a-z0-9_.]+',before))
            continue
        after = i18n.localize_output(path, before)
        i18n.USED_KEYS.update(re.findall(r'fimel_card\.[a-z0-9_.]+', after))
        if after != before:
            changed.append((path, after))
    i18n.flush()
    records = sorted(i18n.catalog(), key=i18n.sort_key)
    if prune:
        records = [record for record in records if record['key'] in i18n.USED_KEYS or record.get('kind') == 'sound']
    i18n.polish_english(records)
    i18n.SOURCE.write_text(json.dumps(records, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
    missing = [record['key'] for record in records if not record['en_us'] and not (record['namespace']=='sanguosha' and record.get('kind')=='layout' and record.get('allow_empty_en'))]
    if apply and missing:
        raise ValueError(f'{len(missing)} English translations are missing; complete the catalog before publishing.')
    if apply:
        # Fail before writing any runtime output if Japanese is incomplete.
        for record in records:i18n.language_template(record,'ja_jp')
    if apply:
        for path, after in changed:
            path.write_bytes(after.encode('utf-8'))
        helper = i18n.PACK / 'data/cardtable/function/i18n/coerce.mcfunction'
        helper.parent.mkdir(parents=True, exist_ok=True)
        # Preserve color/font/extra when replacing a component's text leaf,
        # while dropping every competing content discriminator and old args.
        (helper.parent/'clear_content.mcfunction').write_text(
            '# 原中文：替换文字内容前清除旧内容类型和翻译参数，保留样式与兄弟组件。\n' +
            '\n'.join('$data remove $(source) $(target) $(path).' + key for key in
                      ('type','text','translate','fallback','with','selector','score','nbt',
                       'block','entity','storage','interpret','separator','keybind','object')) + '\n',
            encoding='utf-8')
        helper.write_text('''# 原中文：将动态显示文字转为翻译组件；玩家输入及数字按原值显示。
data modify storage cardtable:i18n component set value {translate:""}
data modify storage cardtable:i18n component.translate set string storage cardtable:i18n value
execute if data storage cardtable:i18n value.translate run data modify storage cardtable:i18n component set from storage cardtable:i18n value
execute if data storage cardtable:i18n value.text run data modify storage cardtable:i18n component set from storage cardtable:i18n value
execute if data storage cardtable:i18n value.selector run data modify storage cardtable:i18n component set from storage cardtable:i18n value
execute if data storage cardtable:i18n value.score run data modify storage cardtable:i18n component set from storage cardtable:i18n value
execute if data storage cardtable:i18n value.keybind run data modify storage cardtable:i18n component set from storage cardtable:i18n value
execute if data storage cardtable:i18n value.nbt run data modify storage cardtable:i18n component set from storage cardtable:i18n value
execute if data storage cardtable:i18n value.object run data modify storage cardtable:i18n component set from storage cardtable:i18n value
execute if data storage cardtable:i18n value[0] run data modify storage cardtable:i18n component set from storage cardtable:i18n value
''', encoding='utf-8')
        call = ['# 原中文：宏调用前兼容旧存档的字符串标签，保留玩家输入及原有执行上下文。']
        for field in i18n.DISPLAY_FIELDS:
            call.append('$execute if predicate {condition:"minecraft:value_check",value:$(' + field + '),range:1} '
                        'if data $(source) $(target) $(prefix)' + field + ' '
                        'unless data $(source) $(target) $(prefix)' + field + '.translate '
                        'unless data $(source) $(target) $(prefix)' + field + '.text '
                        'run function cardtable:i18n/coerce_field {source:"$(source)",target:"$(target)",path:"$(prefix)' + field + '"}')
        # An empty optional path leaves trailing whitespace in a macro command.
        # Brigadier then attempts to parse an NBT path and rejects the whole
        # invocation. Dispatch before compiling the final command instead.
        call.extend([
            '$data modify storage cardtable:i18n invocation set value {fn:"$(fn)",source:"$(source)",target:"$(target)",path:"$(path)"}',
            'execute if data storage cardtable:i18n invocation{path:""} run return run function cardtable:i18n/invoke_root with storage cardtable:i18n invocation',
            'return run function cardtable:i18n/invoke_path with storage cardtable:i18n invocation',
        ])
        (helper.parent/'call.mcfunction').write_text('\n'.join(call)+'\n',encoding='utf-8')
        (helper.parent/'invoke_root.mcfunction').write_text(
            '# 原中文：读取整个数据源作为宏参数，命令末尾不拼接空路径。\n'
            '$return run function $(fn) with $(source) $(target)\n',encoding='utf-8')
        (helper.parent/'invoke_path.mcfunction').write_text(
            '# 原中文：读取指定子路径作为宏参数，保留原调用者和返回值。\n'
            '$return run function $(fn) with $(source) $(target) $(path)\n',encoding='utf-8')
        (helper.parent/'coerce_field.mcfunction').write_text('''# 原中文：只将显示用字符串包装为翻译组件，不处理分数、座位和规则参数。
$data modify storage cardtable:i18n value set from $(source) $(target) $(path)
function cardtable:i18n/coerce
$data modify $(source) $(target) $(path) set from storage cardtable:i18n component
''',encoding='utf-8')
        for path in i18n.RP.glob('assets/*/sounds.json'):
            before = path.read_text(encoding='utf-8')
            after = i18n.localize_output(path, before)
            if before != after:
                path.write_bytes(after.encode('utf-8'))
        aliases = json.loads((i18n.SOURCE.parent / 'sound_aliases.json').read_text(encoding='utf-8'))
        for locale in ('zh_cn', 'en_us', 'ja_jp'):
            path = i18n.RP / f'assets/card/lang/{locale}.json'
            existing = json.loads(path.read_text(encoding='utf-8')) if path.exists() else {}
            output = {key: value for key, value in existing.items() if not key.startswith('fimel_card.') and key not in aliases}
            for record in records:
                output[record['key']] = i18n.language_template(record, locale)
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_text(json.dumps(output, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
    print(json.dumps({'keys': len(records), 'missing_english': len(missing), 'changed_functions': len(changed)}, ensure_ascii=False))


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--apply', action='store_true', help='Write localized functions and all three language files.')
    parser.add_argument('--prune', action='store_true', help='Remove catalog entries unused by the current generator output.')
    options = parser.parse_args()
    build(options.apply, options.prune)
