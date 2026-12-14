"""English terminology for this pack's classic Sanguosha rules, keyed by IDs.

The Chinese engine catalog remains authoritative; this module changes display
text only. Texture lettering and recorded voices are intentionally unchanged.
"""
import re,json
from pathlib import Path
from textwrap import wrap
from functools import lru_cache
from sanguosha_catalog import CARDS, HEROES, SKILLS, SUIT_CHARS, deck

HERO_NAMES = '''Cao Cao|Sima Yi|Xiahou Dun|Zhang Liao|Xu Chu|Guo Jia|Zhen Ji|Liu Bei|Guan Yu|Zhang Fei|Zhuge Liang|Zhao Yun|Ma Chao|Huang Yueying|Sun Quan|Gan Ning|Lu Meng|Huang Gai|Zhou Yu|Da Qiao|Lu Xun|Sun Shangxiang|Hua Tuo|Lu Bu|Diao Chan|Xiahou Yuan|Dian Wei|Huang Zhong|Wei Yan|Xiao Qiao|Taishi Ci|Pang De|Yan Liang & Wen Chou|Yuan Shao|Zhang Jiao|Xu Huang|Xun Yu|Cao Pi|Pang Tong|Meng Huo|Zhu Rong|Jiang Wei|Sun Jian|Sun Ce|Jia Xu'''.split('|')

CARD_EN = {
 'slash':('Slash','Once per Play Phase, target another character within attack range. They must play a Jink or take 1 normal damage.'),
 'jink':('Jink','Play in response to a Slash to cancel it. Cannot be played on its own during your Play Phase.'),
 'peach':('Peach','During your Play Phase, recover 1 HP. You may also use it on a dying character to recover 1 HP.'),
 'analeptic':('Analeptic','Once per Play Phase, add 1 damage to your next Slash this turn. When dying, you may use it to recover 1 HP.'),
 'fire_slash':('Fire Slash','Follows the usage limit and range of Slash. Deals fire damage, which can spread through chained characters.'),
 'thunder_slash':('Thunder Slash','Follows the usage limit and range of Slash. Deals thunder damage, which can spread through chained characters.'),
 'duel':('Duel','Starting with the target, you alternately play Slashes. The first character unable to do so takes 1 damage from the other.'),
 'dismantlement':('Dismantlement',"Discard one card from another character's hand, equipment area, or judgment area. Their hand cards remain face down."),
 'snatch':('Snatch',"Take one card from the hand, equipment area, or judgment area of another character at distance 1."),
 'ex_nihilo':('Ex Nihilo','Draw two cards.'),
 'savage_assault':('Savage Assault','In turn order, every other living character must play a Slash or take 1 damage from you.'),
 'archery_attack':('Archery Attack','In turn order, every other living character must play a Jink or take 1 damage from you.'),
 'god_salvation':('God Salvation','In turn order, all wounded living characters, including you, recover 1 HP.'),
 'amazing_grace':('Amazing Grace','Reveal as many cards as there are living characters. Starting with you, each character takes one. Discard any leftovers.'),
 'collateral':('Collateral','Choose another armed character, then a character within their attack range. The first must use a Slash on the second or give you their weapon.'),
 'nullification':('Nullification',"Cancel a trick's effect on one target, or cancel the previous Nullification. Does not cancel the effects on other targets of a group trick."),
 'fire_attack':('Fire Attack','The target reveals a hand card. You may discard a hand card of the same suit to deal 1 fire damage to them.'),
 'iron_chain':('Iron Chain','Choose one or two characters and toggle their chained status, turning their hero cards sideways or upright. Alternatively, choose no targets to recast: discard this card and draw one. Fire or thunder damage to a chained character spreads to other chained characters with the same source, amount, and element.'),
 'indulgence':('Indulgence',"Place in another character's judgment area. In their Judgment Phase, if the result is not a heart, they skip their Play Phase this turn."),
 'supply_shortage':('Supply Shortage',"Place in the judgment area of another character at distance 1. If the judgment is not a club, they skip their Draw Phase."),
 'lightning':('Lightning','Place in your judgment area. A judgment of spades 2-9 deals 3 thunder damage; otherwise, pass it to the next living character who can receive it.'),
 'crossbow':('Crossbow','While equipped, you may use any number of Slashes during your Play Phase.'),
 'double_sword':('Double Sword','When you use a Slash on a character of the opposite gender, you may make them discard a hand card or let you draw one card.'),
 'qinggang_sword':('Qinggang Sword',"Your Slashes ignore the target's armor during resolution."),
 'blade':('Green Dragon Blade','After your Slash is canceled by Jink, you may use another Slash on the same target without counting toward your normal limit.'),
 'spear':('Serpent Spear','Use or play two hand cards as one Slash. If both are red or both black, the Slash has that color; otherwise, it is colorless.'),
 'axe':('Axe','After your Slash is canceled by Jink, you may discard two cards to make it hit anyway. The Axe itself cannot pay this cost.'),
 'halberd':('Halberd','If your Slash is your last hand card, you may choose up to three legal targets.'),
 'kylin_bow':('Kylin Bow',"When your Slash deals damage, you may discard one horse from the target's equipment area."),
 'ice_sword':('Ice Sword',"When your Slash would deal damage, you may prevent it and instead discard two of the target's hand or equipment cards, one at a time."),
 'guding_blade':('Guding Blade','Your Slashes deal 1 extra damage to targets with no hand cards.'),
 'fan':('Vermilion Fan','When using a normal Slash, you may turn it into a Fire Slash.'),
 'eight_diagram':('Eight Trigrams','When you need a Jink, you may judge. A red result counts as playing a Jink. If it fails, you may still play a Jink normally.'),
 'renwang_shield':('Renwang Shield','Black Slashes have no effect on you, unless an effect such as Qinggang Sword ignores your armor.'),
 'vine':('Vine Armor','Normal Slashes, Savage Assault, and Archery Attack have no effect on you. Fire damage you take is increased by 1.'),
 'silver_lion':('Silver Lion','Each instance of damage you take is capped at 1. When you lose this equipment, recover 1 HP if you are alive and wounded.'),
 'jueying':('Jueying','Other characters add 1 when calculating their distance to you.'),
 'dilu':('Dilu','Other characters add 1 when calculating their distance to you.'),
 'zhuahuangfeidian':('Zhuahuang Feidian','Other characters add 1 when calculating their distance to you.'),
 'hualiu':('Hualiu','Other characters add 1 when calculating their distance to you.'),
 'chitu':('Red Hare','Subtract 1 when calculating your distance to other characters, to a minimum of 1.'),
 'dayuan':('Dayuan','Subtract 1 when calculating your distance to other characters, to a minimum of 1.'),
 'zixing':('Zixing','Subtract 1 when calculating your distance to other characters, to a minimum of 1.'),
}

# Names are transliterated consistently; descriptions define the exact version.
SKILL_EN = {
 'jianxiong':('Jianxiong','After you take damage, you may obtain the physical card that caused it if it is still being resolved.'),
 'hujia':('Hujia','Lord skill: when you need a Jink, you may ask other Wei characters in order to play one for you.'),
 'fankui':('Fankui',"After taking damage, you may take one hand or equipment card from the damage source."),
 'guicai':('Guicai','Before a judgment takes effect, you may replace its card with a hand card. Discard the original judgment card.'),
 'ganglie':('Ganglie','After taking damage, you may judge. If it is not a heart, the damage source must discard two hand cards or take 1 normal damage from you.'),
 'tuxi':('Tuxi','During your Draw Phase, you may forgo the usual two cards to take one hand card each from one or two other characters.'),
 'luoyi':('Luoyi','During your Draw Phase, you may draw one fewer card to add 1 to damage you deal with Slash or Duel this turn.'),
 'tiandu':('Tiandu','After your judgment resolves, you may obtain the judgment card.'),
 'yiji':('Yiji','After each point of damage you take, you may draw two cards and distribute those cards to any characters as you choose.'),
 'qingguo':('Qingguo','You may play a black hand card as a Jink.'),
 'luoshen':('Luoshen','During your Preparation Phase, you may judge repeatedly. Obtain black judgment cards; a red result ends the skill. You may stop before each further judgment.'),
 'rende':('Rende','During your Play Phase, give hand cards to other characters. Once you have given at least two cards this phase, recover 1 HP, at most once per phase.'),
 'jijiang':('Jijiang','Lord skill: when you need to use or play a Slash, you may ask other Shu characters in order to play one for you.'),
 'wusheng':('Wusheng','You may use or play one of your red hand or equipment cards as a Slash.'),
 'paoxiao':('Paoxiao','Locked: you may use any number of Slashes during your Play Phase.'),
 'guanxing':('Guanxing','During your Preparation Phase, look at cards from the top of the deck equal to the number of living characters, up to five. Place them on top or beneath the deck in any order.'),
 'kongcheng':('Kongcheng','Locked: while you have no hand cards, you cannot be targeted by Slash or Duel.'),
 'longdan':('Longdan','You may use or play a hand Slash as a Jink, or a hand Jink as a Slash.'),
 'mashu':('Mashu','Locked: subtract 1 from your distance to other characters.'),
 'tieji':('Tieji','When you use Slash on a target, you may judge. A red result prevents that target from responding to this Slash with Jink.'),
 'jizhi':('Jizhi','Whenever you use a non-delayed trick, you may draw one card.'),
 'qicai':('Qicai','Locked: your tricks have no distance limit. All other targeting restrictions still apply.'),
 'zhiheng':('Zhiheng','Once per Play Phase, discard any number of hand and equipment cards, then draw that many cards.'),
 'jiuyuan':('Jiuyuan','Lord skill: when you are dying, Peaches used on you by other Wu characters recover 1 extra HP.'),
 'qixi':('Qixi','You may use a black hand or equipment card as Dismantlement.'),
 'keji':('Keji','If you have neither used nor played a Slash in your Play Phase this turn, you may skip your Discard Phase.'),
 'kurou':('Kurou','During your Play Phase, you may lose 1 HP, then draw two cards. If this makes you dying, resolve rescue first; draw only if you survive.'),
 'yingzi':('Yingzi','During your Draw Phase, you may draw one extra card.'),
 'fanjian':('Fanjian','Once per Play Phase, another character guesses a suit, then obtains a random hand card from you. If the guess is wrong, they take 1 damage from you.'),
 'guose':('Guose','You may use a diamond hand or equipment card as Indulgence.'),
 'liuli':('Liuli','When targeted by Slash, you may discard a hand or equipment card to redirect it to another legal character in your attack range, other than the attacker.'),
 'qianxun':('Qianxun','Locked: you cannot be targeted by Snatch or Indulgence.'),
 'lianying':('Lianying','After losing your last hand card, you may draw one card.'),
 'jieyin':('Jieyin','Once per Play Phase, discard two hand cards. You and another wounded male character each recover 1 HP.'),
 'xiaoji':('Xiaoji','After each card you lose from your equipment area, you may draw two cards.'),
 'jijiu':('Jijiu','Outside your turn, you may use a red hand or equipment card as a Peach.'),
 'qingnang':('Qingnang','Once per Play Phase, discard a hand card to let any one wounded character recover 1 HP.'),
 'wushuang':('Wushuang','Locked: your Slash requires two consecutive Jinks. In a Duel with you, the opponent must play two consecutive Slashes each time.'),
 'lijian':('Lijian','Once per Play Phase, discard a hand or equipment card to make two other male characters resolve a Duel.'),
 'biyue':('Biyue','During your End Phase, you may draw one card.'),
 'shensu':('Shensu','You may skip your Judgment and Draw Phases, or skip your Play Phase and discard an equipment card. Each choice counts as using a Slash with no distance limit. You may choose each option separately.'),
 'qiangxi':('Qiangxi','Once per Play Phase, lose 1 HP or discard a weapon to deal 1 normal damage to another character in attack range. If you discard a weapon, check range without that weapon.'),
 'liegong':('Liegong',"When you target someone with Slash in your Play Phase, you may prevent their Jink response if their hand size is at least your HP or at most your attack range."),
 'kuanggu':('Kuanggu','Locked: after each point of damage you deal to a character at distance 1 or less, recover 1 HP. Distance is checked before that damage reduces HP.'),
 'tianxiang':('Tianxiang',"When taking damage, you may discard a heart hand card to transfer that damage to another character. After resolution, if they survive, they draw cards equal to their lost HP."),
 'hongyan':('Hongyan','Locked: your spades count as hearts, including hand cards, equipment, and judgment results. Delayed tricks waiting in your judgment area are unchanged.'),
 'tianyi':('Tianyi','Once per Play Phase, compare cards with another character. If you win, this turn you may use one extra Slash, and your Slashes have no distance limit and may target one extra character. Otherwise, you cannot use Slash this turn.'),
 'mengjin':('Mengjin',"After your Slash is canceled by the target's Jink, you may discard one of their hand or equipment cards."),
 'shuangxiong':('Shuangxiong',"In your Draw Phase, you may forgo normal drawing to judge and obtain that card. This turn, you may use a hand card of the opposite color to that judgment as a Duel."),
 'luanji':('Luanji','You may use two hand cards of the same suit as Archery Attack.'),
 'xueyi':('Xueyi','Lord skill, locked: your hand limit increases by twice the number of other living Qun characters.'),
 'leiji':('Leiji','Whenever you use or play a Jink, you may make a character judge. If the result is a spade, you deal 2 thunder damage to them.'),
 'guidao':('Guidao','Before a judgment takes effect, you may replace its card with a black hand or equipment card and obtain the replaced card.'),
 'huangtian':('Huangtian','Lord skill: once during each of their Play Phases, other Qun characters may give you a Jink or Lightning.'),
 'duanliang':('Duanliang','You may use a black basic or equipment card as Supply Shortage. You may use Supply Shortage on characters at distance 2 or less.'),
 'quhu':('Quhu','Once per Play Phase, compare cards with a character whose HP is higher than yours. If you win, make them deal 1 damage to another character you choose within their attack range. Otherwise, they deal 1 damage to you.'),
 'jieming':('Jieming','After each point of damage you take, you may let a character draw up to their max HP, capped at five hand cards.'),
 'xingshang':('Xingshang','When another character dies, you may obtain all their hand and equipment cards. Their judgment cards are still discarded.'),
 'fangzhu':('Fangzhu','After you take damage, you may let another character draw cards equal to your lost HP, then turn their hero card over.'),
 'songwei':('Songwei','Lord skill: after a black judgment takes effect for another Wei character, they may let you draw one card.'),
 'lianhuan':('Lianhuan','You may use or recast a club hand card as Iron Chain.'),
 'niepan':('Niepan','Limited: when dying, you may discard all your hand, equipment, and judgment cards, unchain yourself, turn face up, draw three cards, and recover to 3 HP. Once per game.'),
 'huoshou':('Huoshou','Locked: Savage Assault has no effect on you. When another character uses it, you become its damage source instead.'),
 'zaiqi':('Zaiqi','If wounded in your Draw Phase, you may forgo normal drawing to reveal cards equal to your lost HP. Each heart recovers 1 HP and is discarded; take the remaining cards into your hand.'),
 'juxiang':('Juxiang','Locked: Savage Assault has no effect on you. After a physical Savage Assault used by another character finishes resolving, you obtain it.'),
 'lieren':('Lieren','After your Slash damages its target, you may compare cards with them. If you win, take one of their hand or equipment cards.'),
 'tiaoxin':('Tiaoxin','Once per Play Phase, choose another character who has you in attack range. They must use a Slash on you, or you discard one of their hand or equipment cards.'),
 'zhiji':('Zhiji','Awakening: at the start of your Preparation Phase, if you have no hand cards, recover 1 HP or draw two cards, then lose 1 max HP and gain Guanxing. Once per game.'),
 'yinghun':('Yinghun','If wounded in your Preparation Phase, choose another character to draw X cards then discard one, or draw one then discard X. X is your lost HP.'),
 'jiang':('Jiang','After you target someone with a Duel or red Slash, or become the target of a Duel or red Slash, you may draw one card.'),
 'hunzi':('Hunzi','Awakening: at the start of your Preparation Phase, if your HP is 1, lose 1 max HP and gain Yingzi and Yinghun. Once per game.'),
 'zhiba':('Zhiba','Lord skill: once in each of their Play Phases, other Wu characters may compare cards with you. If they do not win, you may obtain both compared cards. After awakening Hunzi, you may refuse the comparison.'),
 'wansha':('Wansha','Locked: during your turn, only you and the dying character may use Peaches.'),
 'luanwu':('Luanwu','Limited: in your Play Phase, every other living character, in order, must use Slash on another character at the shortest distance or lose 1 HP. Once per game.'),
 'weimu':('Weimu','Locked: you cannot be targeted by black tricks, including black delayed tricks.'),
}

def terminology():
    result={}
    for card in CARDS.values():
        name,description=CARD_EN[card['key']]
        result[card['name']]=name;result[card['description']]=description
    for skill in SKILLS.values():
        name,description=SKILL_EN[skill['key']]
        result[skill['name']]=name;result[skill['description']]=description
    result.update({h['name']:name for h,name in zip(HEROES,HERO_NAMES)})
    # Card/skill names can overlap (e.g. Mashu is shared by several heroes).
    for card in deck():
        result[card['label']]=CARD_EN[card['key']][0]+f'({SUIT_CHARS[card["suit"]]}'+card['label'].split('(',1)[1][1:]
    return result


TERMS={
 '三国杀':'Sanguosha','地主':'Landlord','农民':'Farmer','主公':'Lord','忠臣':'Loyalist','反贼':'Rebel','内奸':'Renegade',
 '魏':'Wei','蜀':'Shu','吴':'Wu','群':'Qun','势力':' faction','阵营：':'Faction: ','基础体力：':'Base HP: ',
 '黑桃':'Spades','红桃':'Hearts','梅花':'Clubs','方块':'Diamonds','男':'Male','女':'Female',
 '基本牌':'Basic','普通锦囊':'Trick','延时锦囊':'Delayed trick','武器':'Weapon','防具':'Armor','进攻马':'Offensive horse','防御马':'Defensive horse',
 '攻击范围：':'Attack range: ','距离 −1':'Distance -1','距离 +1':'Distance +1','体力上限：':'Max HP: ',
 '体力 ':'HP ','身份牌':'Role cards','队伍牌':'Team cards','体力牌':'HP cards','武将 · ':'Heroes: ',
 '红队':'Red team','蓝队':'Blue team','主帅':'Commander','先锋':'Vanguard','队员':'Member','牌背':'Card back',
 '下方列出全部技能。自己的主动技能文字可直接点击发动。':'All skills are listed below. Click your active skill to use it.',
 '判定阶段有飞扬机会时点击发动；其他时机不能使用。':'Click to activate Feiyang when offered in your Judgment Phase. Unavailable at other times.',
 '保护主公，消灭反贼和内奸。':'Protect the Lord and eliminate all Rebels and the Renegade.',
 '降到0或以下时进入濒死，依次询问救援；无人救回才会阵亡。弃牌阶段的手牌上限通常为当前体力。':'At 0 HP or below, enter the dying state and request rescue in order. You die only if nobody saves you. Your Discard Phase hand limit is usually your current HP.',
 '地主\n独自击败两名农民即获胜。体力与上限＋1，先行动，不启用主公技。\n\n【飞扬】判定阶段开始时，可弃两张手牌并弃置自己判定区的一张牌。\n\n【跋扈】锁定技：准备阶段摸1张牌，出牌阶段使用杀的次数上限＋1。自动生效，无需点击。':'Landlord\nDefeat both Farmers to win. Gain 1 HP and max HP and act first. Lord skills are disabled.\n\n[Feiyang] At the start of your Judgment Phase, you may discard two hand cards and one of your judgment cards.\n\n[Bahu] Locked: draw one card in your Preparation Phase and gain one extra Slash use in your Play Phase. Automatic; no click needed.',
 '农民\n与另一名农民合作击败地主，任一农民阵亡不影响其阵营获胜。\n\n【共苦】队友阵亡后，可回复1点体力或摸两张牌。满体力时摸两张牌。\n\n不启用主公技。':'Farmer\nCooperate with the other Farmer to defeat the Landlord. Dead Farmers still share their side\'s victory.\n\n[Gongku] When your teammate dies, recover 1 HP or draw two cards. At full HP, draw two cards.\n\nLord skills are disabled.',
}


@lru_cache(None)
def translation_map():
    data=terminology()|TERMS
    path=Path(__file__).with_name('i18n')/'sanguosha_english.json'
    if path.exists():data.update(json.loads(path.read_text(encoding='utf8')))
    return data


@lru_cache(None)
def translate(text):
    data=translation_map()
    if text in data:return data[text]
    # Compose card labels, full rule paragraphs, role names and metadata from
    # reviewed terms; never guess translations for an unrecognized sentence.
    pattern='|'.join(map(re.escape,sorted(data,key=len,reverse=True)))
    result=re.sub(pattern,lambda m:data[m[0]],text)
    if re.search(r'[\u3400-\u9fff]',result):return None
    return result.translate(str.maketrans({'【':'[','】':']','（':' (','）':')','：':': ','，':', ','。':'.','／':'/','、':', '}))


def required(text):
    result=translate(text)
    if result is None:raise ValueError('Missing Sanguosha English: '+repr(text))
    return result


def localized(context,chinese,english,japanese=None,**style):
    import i18n
    record=i18n.entry('sanguosha',chinese,context,'layout')
    record['en_us']=english;record['allow_empty_en']=not bool(english);i18n._dirty=True
    if japanese is None:
        from japanese_localization import required
        japanese=required(chinese)
    record['ja_jp']=japanese
    fallback,args=chinese,[]  # Card ranks (e.g. heart Q) are not control bindings.
    result={'translate':record['key'],'fallback':fallback,**style}
    if args:result['with']=args
    return result


def paragraph_rows(text,english=False,width=36):
    rows=[]
    for paragraph in text.split('\n'):
        rows.extend((wrap(paragraph,width,break_long_words=False,break_on_hyphens=False) if english
                     else [paragraph[n:n+width] for n in range(0,len(paragraph),width)]) or [''])
    return rows


def panel(model,description,color,manifest,skills=()):
    """Keep each row exactly 434px in every locale, including skill links."""
    from sanguosha_codegen import INSPECT_PADDING_BASE as PAD
    from japanese_localization import required as ja,paragraph_rows as ja_rows
    zh_paragraphs=description.split('\n');en_paragraphs=required(description).split('\n')
    ja_paragraphs=ja(description).split('\n')
    assert len(zh_paragraphs)==len(en_paragraphs)==len(ja_paragraphs),(model,'paragraph count')
    groups=[(None,paragraph_rows(z),paragraph_rows(e,True),ja_rows(j)) for z,e,j in zip(zh_paragraphs,en_paragraphs,ja_paragraphs)]
    for skill in skills:
        chinese='【'+skill['name']+'】 '+skill['description']
        english='['+SKILL_EN[skill['key']][0]+'] '+SKILL_EN[skill['key']][1]
        japanese='【'+ja(skill['name'])+'】 '+ja(skill['description'])
        groups.append((skill, ['']+paragraph_rows(chinese), ['']+paragraph_rows(english,True), ['']+ja_rows(japanese)))
    extra=[];clicks={};row=0
    for section,(skill,zh,en,jp) in enumerate(groups):
        assert len(jp)<=max(len(zh),len(en)),(model,section,'Shorten Japanese to fit existing rows')
        for index in range(max(len(zh),len(en))):
            # Reserve the 16 image strips across the whole panel, rather than
            # stretching every skill section to the image height.
            if row:extra.append({'text':'\n'})
            extra.append({'text':manifest['fragments'][model][row] if row<16 else manifest['blank'],
                          'font':'card:sanguosha/inspect','color':'white','shadow_color':0})
            z=zh[index] if index<len(zh) else '';e=en[index] if index<len(en) else '';j=jp[index] if index<len(jp) else ''
            context='layout/'+model+'/'+str(section)+'/'+str(index)
            if skill:
                zl='【'+skill['name']+'】' if index==1 else ''
                el='['+SKILL_EN[skill['key']][0]+']' if index==1 else ''
                jl='【'+ja(skill['name'])+'】' if index==1 else ''
                component=localized(context+'/label',zl,el,jl,font='card:sanguosha/inspect_text',color='light_purple',bold=False)
                component['extra']=[localized(context+'/body',z[len(zl):]+chr(PAD+36-len(z)),
                    e[len(el):]+chr(PAD+36-len(e)),j[len(jl):]+chr(PAD+36-len(j)),color='white')]
                if z or e or j:clicks.setdefault(skill['key'],[]).append(len(extra))
                extra.append(component)
            else:
                extra.append(localized(context,z+chr(PAD+36-len(z)),e+chr(PAD+36-len(e)),j+chr(PAD+36-len(j)),
                                       font='card:sanguosha/inspect_text',color=color,bold=False))
            row+=1
    while row<16:
        if row:extra.append({'text':'\n'})
        extra.extend([{'text':manifest['fragments'][model][row],'font':'card:sanguosha/inspect','color':'white','shadow_color':0},
                      {'text':chr(PAD+36),'font':'card:sanguosha/inspect_text','bold':False}]);row+=1
    return extra,clicks


def card_lore(card):
    from japanese_localization import required as ja,paragraph_rows as ja_rows
    zh=wrap(card['description'],26);en=wrap(CARD_EN[card['key']][1],52,break_long_words=False)
    jp=ja_rows(ja(card['description']),width=26)
    assert len(jp)<=max(len(zh),len(en)),(card['key'],'Shorten Japanese to fit existing lore')
    return [localized('lore/'+card['key']+'/'+str(i),zh[i] if i<len(zh) else '',en[i] if i<len(en) else '',jp[i] if i<len(jp) else '',color='gray',italic=False)
            for i in range(max(len(zh),len(en)))]
