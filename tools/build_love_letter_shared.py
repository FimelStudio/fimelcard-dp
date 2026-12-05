"""Share full-resolution model faces with six small dialog glyph strips."""
from pathlib import Path
import json,re
from boardgame_assets import PACK

ROOT=PACK/'data/love_letter/function/ui'


def fragments(index):
    return [chr(0xE800+index*6+j)+chr(0xF100+index*6+j)+chr(0xED00+j)+chr(0xF200+j) for j in range(6)]


def build_ui():
    def write(name,text):
        (ROOT/(name+'.mcfunction')).write_bytes((text.strip()+'\n').encode('utf8'))
    role=(ROOT/'role.mcfunction').read_text(encoding='utf8')
    for index in range(10):
        old='"glyph":'+json.dumps(chr(0xE800+index),ensure_ascii=False)
        # Keep the existing translated labels and effects intact.
        if old+',"glyphs":' not in role:
            role=role.replace(old,old+',"glyphs":'+json.dumps(fragments(index),ensure_ascii=False,separators=(',',':')))
    write('role',role)
    for name in ('begin','open','chancellor'):
        text=(ROOT/(name+'.mcfunction')).read_text(encoding='utf8')
        lines=text.splitlines();result=[]
        for line in lines:
            if line.startswith('data modify storage love_letter:ui cards set value '):
                result+=['data modify storage love_letter:ui cards set value {text:"",shadow_color:0,extra:[]}',
                         'data modify storage love_letter:ui card_cells set value []']
            elif line!='data modify storage love_letter:ui card_cells set value []':result.append(line)
        write(name,'\n'.join(result))
    text=(ROOT/'card_append.mcfunction').read_text(encoding='utf8')
    prefix='$data modify storage love_letter:ui cards.extra append value '
    lines=[]
    for line in text.splitlines():
        if line.startswith(prefix):
            component=line[len(prefix):]
            # Preserve the published command, translated hover and spacing.
            line='$data modify storage love_letter:ui card_cells append value {glyphs:$(glyphs),component:'+component+'}'
        lines.append(line)
    write('card_append','\n'.join(lines))
    text=(ROOT/'normalize.mcfunction').read_text(encoding='utf8')
    call='function love_letter:ui/render_cards'
    if call not in text:write('normalize',call+'\n'+text)
    write('render_cards','\n'.join([
        'execute unless data storage love_letter:ui card_cells[0] run return 0',
        'data modify storage love_letter:ui cards set value {text:"",shadow_color:0,extra:[]}',
        *[line for strip in range(6) for line in (
            *[f'function love_letter:ui/render_cell {{index:{i},strip:{strip}}}' for i in range(3)],
            'data modify storage love_letter:ui cards.extra append value {text:"\\n"}' if strip<5 else '# last strip',
        )],
    ]))
    write('render_cell','\n'.join([
        '$execute unless data storage love_letter:ui card_cells[$(index)] run return 0',
        '$data modify storage love_letter:ui render_cell set from storage love_letter:ui card_cells[$(index)]',
        '$data modify storage love_letter:ui render_cell.component.extra[0].text set from storage love_letter:ui render_cell.glyphs[$(strip)]',
        'data remove storage love_letter:ui render_cell.component.extra[0].translate',
        'data remove storage love_letter:ui render_cell.component.extra[0].fallback',
        'data modify storage love_letter:ui cards.extra append from storage love_letter:ui render_cell.component',
    ]))


if __name__=='__main__':build_ui()
