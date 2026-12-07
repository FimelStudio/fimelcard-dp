"""Export ImageGen edits at the original card bounds and texture resolution."""
from pathlib import Path
import json
import numpy as np
from PIL import Image
from fix_table_card_models import roots

SOURCE=roots()[0].parents[1]/'.source/avalon-simplified'
SPECS=[('merlin','梅林','elderly white-bearded wizard in a blue hood, wooden staff, one muted blue crystal'),
       ('percival','派西维尔','young blond knight in blue cloak, plain armor, one warm lantern'),
       ('loyalist','忠臣','young brown-haired loyal knight, green field, plain blue shield'),
       ('morgana','莫甘娜','dark-haired woman in a dark burgundy hood, one half-mask held to her face, no magic smoke'),
       ('assassin','刺客','shadowed hooded assassin, muted dark red cloak, a single clearly drawn dagger'),
       ('oberon','奥伯伦','stern woodland king with simple antlers and dark green cloak, brown-gold background'),
       ('minion','爪牙','black-armored helmeted soldier holding a spear, muted red background')]


def bounds(image):
    mask=np.array(image.getchannel('A'))>200
    xs=np.where(mask.sum(0)>image.height*.2)[0]
    ys=np.where(mask[:,xs[0]:xs[-1]+1].sum(1)>len(xs)*.2)[0]
    return tuple(map(int,(xs[0],ys[0],xs[-1]+1,ys[-1]+1)))


def prompt(name,subject):
    return f'''Edit this existing Avalon identity card, simplifying it moderately while preserving the recognizable role, pose, original general palette, card silhouette and layout. Role: {name}; {subject}. Retain a portrait card centered on a square canvas with transparent margins matching the reference. Art direction: restrained hand-authored retro pixel illustration, clear confident pixel clusters, limited 12-16 color palette, broad flat shadows, one simple thin ochre frame, quiet flat background, no elaborate filigree or corner ornaments, no bloom, glowing sparkles, gradients, painterly glossy rendering, repeated tiny motifs or excessive detailing. Keep personality in the face and clean believable hands. This is a modest simplification of the reference, not a different character. Preserve a cream name plaque at the bottom with exactly the Chinese text "{name}", centered and readable. Every edge intentionally placed; avoid the generic ornate AI fantasy trading-card look. Same visual series across all seven role cards. No extra text.'''


def build():
    preview=Image.new('RGB',(256*7,256),'#18202b');records=[]
    for i,(role,name,subject) in enumerate(SPECS):
        original=Image.open(SOURCE/f'{role}-original.png').convert('RGBA')
        edited=Image.open(SOURCE/f'{role}-generated.png').convert('RGBA')
        target=bounds(original);crop=bounds(edited)
        # Packing only: preserve the generated art and the original in-game footprint.
        texture=Image.new('RGBA',original.size)
        fitted=edited.crop(crop).resize((target[2]-target[0],target[3]-target[1]),Image.Resampling.NEAREST)
        texture.paste(fitted,target[:2])
        texture.save(SOURCE/f'{role}-texture.png')
        for root in roots():texture.save(root/f'textures/avalon/{role}.png')
        preview.paste(texture,(256*i,0),texture)
        records.append({'role':role,'name':name,'tool':'image_gen built-in','prompt':prompt(name,subject),
                        'reference':f'{role}-original.png','generated':f'{role}-generated.png',
                        'output':f'{role}-texture.png','original_bounds':target,'generated_bounds':crop})
    preview.save(SOURCE/'preview.png')
    (SOURCE/'prompts.json').write_text(json.dumps(records,ensure_ascii=False,indent=2)+'\n',encoding='utf8')


if __name__=='__main__':build()
