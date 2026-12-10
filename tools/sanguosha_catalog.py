"""三国杀：经典标准 25 将、标准含 EX 108 张及军争 52 张。

规则数据由 BWIKI 牌表核对；这里保存游戏事实和本项目编写的简明说明，
不从上游复制引擎代码。唯一牌号与展示类型不同，同牌面也能逐张选择。
"""
from collections import Counter

GAME_ID = 24
SUITS = ('spade', 'heart', 'club', 'diamond')
SUIT_NAMES = ('黑桃', '红桃', '梅花', '方块')
SUIT_CHARS = ('♠', '♥', '♣', '♦')
RANKS = ('', 'A', '2', '3', '4', '5', '6', '7', '8', '9', '10', 'J', 'Q', 'K')

# key、中文名、类别、目标规则、距离／攻击范围、说明。
CARD_ROWS = [
    ('slash','杀','basic','attack',1,'出牌阶段限一次，对攻击范围内一名其他角色使用；其需打出闪，否则受到1点普通伤害。'),
    ('jink','闪','basic','response',0,'响应杀时打出，抵消一次杀；不能在自己的出牌阶段单独使用。'),
    ('peach','桃','basic','heal',0,'出牌阶段回复自己1点体力；有人濒死时可对其使用桃。'),
    ('analeptic','酒','basic','self',0,'出牌阶段限一次，令本回合下一张杀的伤害加1；自己濒死时可使用酒回复1点体力。'),
    ('fire_slash','火杀','basic','attack',1,'按杀的次数与范围使用，造成火焰伤害，可通过铁索连环传导。'),
    ('thunder_slash','雷杀','basic','attack',1,'按杀的次数与范围使用，造成雷电伤害，可通过铁索连环传导。'),
    ('duel','决斗','trick','other',0,'目标先开始，双方轮流打出杀，先无法打出者受到另一方造成的1点伤害。'),
    ('dismantlement','过河拆桥','trick','zone',0,'弃置一名其他角色手牌、装备区或判定区内的一张牌。对方手牌只显示牌背。'),
    ('snatch','顺手牵羊','trick','zone',1,'获得距离1以内另一名角色手牌、装备区或判定区的一张牌。'),
    ('ex_nihilo','无中生有','trick','self',0,'摸两张牌。'),
    ('savage_assault','南蛮入侵','trick','all_other',0,'其他存活角色按行动顺序各打出一张杀，否则受到你造成的1点伤害。'),
    ('archery_attack','万箭齐发','trick','all_other',0,'其他存活角色按行动顺序各打出一张闪，否则受到你造成的1点伤害。'),
    ('god_salvation','桃园结义','trick','all',0,'包括自己在内，所有已受伤的存活角色按顺序回复1点体力。'),
    ('amazing_grace','五谷丰登','trick','all',0,'亮出与存活人数相同的牌，从你开始，每名角色依次选取一张，其余牌弃置。'),
    ('collateral','借刀杀人','trick','collateral',0,'先选有武器的另一角色，再选其攻击范围内的角色；前者需向后者使用杀，否则将武器交给你。'),
    ('nullification','无懈可击','trick','response',0,'抵消锦囊对一个目标的效果，也可抵消上一张无懈可击；不抵消整张群体锦囊对其他人的效果。'),
    ('fire_attack','火攻','trick','hand',0,'目标展示一张手牌；你可弃一张同花色手牌，对其造成1点火焰伤害。'),
    ('iron_chain','铁索连环','trick','chain',0,'选择一至两名角色，分别横置或解除横置其武将牌；也可不选目标重铸此牌并摸一张。处于连环状态的角色受到火焰或雷电属性伤害时，该伤害按同来源、同数值、同属性传导给其他连环角色。'),
    ('indulgence','乐不思蜀','delayed','other',0,'放入另一名角色判定区；其判定阶段若结果不是红桃，跳过本回合出牌阶段。'),
    ('supply_shortage','兵粮寸断','delayed','other',1,'放入距离1以内另一角色判定区；判定结果不是梅花则跳过摸牌阶段。'),
    ('lightning','闪电','delayed','self',0,'放入自己的判定区；黑桃2至9判定造成3点雷电伤害，否则传给下一个可接收闪电的存活角色。'),
    ('crossbow','诸葛连弩','weapon','self',1,'装备后，自己的出牌阶段使用杀不受通常的一次限制。'),
    ('double_sword','雌雄双股剑','weapon','self',2,'对异性角色使用杀时，可令其选择弃一张手牌，或让你摸一张。'),
    ('qinggang_sword','青釭剑','weapon','self',2,'你的杀在结算时无视目标的防具。'),
    ('blade','青龙偃月刀','weapon','self',3,'杀被闪抵消后，可向相同目标追加一张杀，不占通常的出杀次数。'),
    ('spear','丈八蛇矛','weapon','self',3,'可把两张手牌当一张杀使用或打出；两牌同为红／黑时视为该颜色，否则无色。'),
    ('axe','贯石斧','weapon','self',3,'杀被闪抵消后，可弃两张牌，令此杀仍然命中；不能弃置贯石斧自身支付。'),
    ('halberd','方天画戟','weapon','self',4,'使用最后一张手牌杀时，可至多指定三名合法目标。'),
    ('kylin_bow','麒麟弓','weapon','self',5,'杀造成伤害时，可弃置目标装备区的一匹马。'),
    ('ice_sword','寒冰剑','weapon','self',2,'杀将造成伤害时，可放弃伤害，改为依次弃置目标的两张手牌／装备。'),
    ('guding_blade','古锭刀','weapon','self',2,'你的杀对没有手牌的角色造成伤害时，伤害加1。'),
    ('fan','朱雀羽扇','weapon','self',4,'使用普通杀时可将其改为火杀。'),
    ('eight_diagram','八卦阵','armor','self',0,'需要闪时可判定，红色结果视为打出一张闪；失败后仍可正常打出闪。'),
    ('renwang_shield','仁王盾','armor','self',0,'黑色杀对你无效；青釭剑等无视防具效果除外。'),
    ('vine','藤甲','armor','self',0,'普通杀、南蛮入侵、万箭齐发对你无效；受到火焰伤害时伤害加1。'),
    ('silver_lion','白银狮子','armor','self',0,'单次受到的伤害最多为1；失去此装备时，若你仍存活且已受伤，回复1点体力。'),
    ('jueying','绝影','defhorse','self',0,'其他角色计算与你的距离时加1。'),
    ('dilu','的卢','defhorse','self',0,'其他角色计算与你的距离时加1。'),
    ('zhuahuangfeidian','爪黄飞电','defhorse','self',0,'其他角色计算与你的距离时加1。'),
    ('hualiu','骅骝','defhorse','self',0,'其他角色计算与你的距离时加1。'),
    ('chitu','赤兔','offhorse','self',0,'你计算与其他角色的距离时减1，最低为1。'),
    ('dayuan','大宛','offhorse','self',0,'你计算与其他角色的距离时减1，最低为1。'),
    ('zixing','紫骍','offhorse','self',0,'你计算与其他角色的距离时减1，最低为1。'),
]
CARDS = {row[0]:dict(zip(('key','name','category','target','range','description'),row),kind=i+1) for i,row in enumerate(CARD_ROWS)}
BY_NAME = {c['name']:c for c in CARDS.values()}

# 经典技能，以非界限突破的标准武将为准。
# 体力、性别、势力、技能 key / 名称 / 说明 / 使用时点。
HERO_ROWS = [
 ('caocao','曹操','wei',4,'male',[
  ('jianxiong','奸雄','每受到一次伤害后，可获得造成该伤害且仍在处理区的实体牌。','damaged'),
  ('hujia','护驾','主公技：需要闪时，可依次请求其他魏势力角色替你打出闪。','lord_response')]),
 ('simayi','司马懿','wei',3,'male',[
  ('fankui','反馈','受到伤害后，可从伤害来源的手牌或装备中获得一张牌。','damaged'),
  ('guicai','鬼才','判定牌生效前，可用一张手牌替换判定牌；原判定牌弃置。','judgment')]),
 ('xiahoudun','夏侯惇','wei',4,'male',[
  ('ganglie','刚烈','受到伤害后可判定；若不是红桃，令伤害来源选择弃两张手牌或受到你造成的1点普通伤害。','damaged')]),
 ('zhangliao','张辽','wei',4,'male',[
  ('tuxi','突袭','摸牌阶段可放弃通常的两张摸牌，改为从一至两名其他角色手中各获得一张牌。','draw')]),
 ('xuchu','许褚','wei',4,'male',[
  ('luoyi','裸衣','摸牌阶段可少摸一张，令你本回合以杀或决斗造成的伤害加1。','draw')]),
 ('guojia','郭嘉','wei',3,'male',[
  ('tiandu','天妒','你的判定结束后，可获得该判定牌。','judged'),
  ('yiji','遗计','每受到1点伤害后，可摸两张牌，并将这两张牌按自己的选择交给任意角色。','damaged')]),
 ('zhenji','甄姬','wei',3,'female',[
  ('qingguo','倾国','可把一张黑色手牌当闪打出。','convert'),
  ('luoshen','洛神','准备阶段可反复判定，黑色结果获得判定牌，红色结果结束；每次继续前可选择停止。','prepare')]),
 ('liubei','刘备','shu',4,'male',[
  ('rende','仁德','出牌阶段可将手牌交给其他角色；本阶段累计给出至少两张时，回复1点体力，每阶段仅回复一次。','active'),
  ('jijiang','激将','主公技：需要使用或打出杀时，可依次请求其他蜀势力角色代为打出。','lord_response')]),
 ('guanyu','关羽','shu',4,'male',[
  ('wusheng','武圣','可把自己的一张红色手牌或装备当杀使用或打出。','convert')]),
 ('zhangfei','张飞','shu',4,'male',[
  ('paoxiao','咆哮','锁定技：出牌阶段使用杀不受通常的一次限制。','passive')]),
 ('zhugeliang','诸葛亮','shu',3,'male',[
  ('guanxing','观星','准备阶段查看牌堆顶至多五张牌，张数等于存活人数；可任意安排放回牌堆顶或牌堆底的顺序。','prepare'),
  ('kongcheng','空城','锁定技：没有手牌时，不能成为杀或决斗的目标。','passive')]),
 ('zhaoyun','赵云','shu',4,'male',[
  ('longdan','龙胆','可把手牌中的杀当闪，或把闪当杀使用或打出。','convert')]),
 ('machao','马超','shu',4,'male',[
  ('mashu','马术','锁定技：你与其他角色的距离减1。','passive'),
  ('tieji','铁骑','对目标使用杀时可判定，红色结果令目标不能用闪响应这张杀。','slash')]),
 ('huangyueying','黄月英','shu',3,'female',[
  ('jizhi','集智','每使用一张非延时锦囊时，可摸一张牌。','trick'),
  ('qicai','奇才','锁定技：使用锦囊时不受距离限制，其他目标限制仍须满足。','passive')]),
 ('sunquan','孙权','wu',4,'male',[
  ('zhiheng','制衡','出牌阶段限一次，弃置任意数量的手牌和装备，再摸等量的牌。','active'),
  ('jiuyuan','救援','主公技：濒死时，其他吴势力角色对你使用的桃额外回复1点体力。','lord_passive')]),
 ('ganning','甘宁','wu',4,'male',[
  ('qixi','奇袭','可把一张黑色手牌或装备当过河拆桥使用。','convert')]),
 ('lvmeng','吕蒙','wu',4,'male',[
  ('keji','克己','若本回合出牌阶段没有使用或打出过杀，可跳过弃牌阶段。','discard')]),
 ('huanggai','黄盖','wu',4,'male',[
  ('kurou','苦肉','出牌阶段可失去1点体力，再摸两张牌；若进入濒死，先完成救援，存活后再摸牌。','active')]),
 ('zhouyu','周瑜','wu',3,'male',[
  ('yingzi','英姿','摸牌阶段可额外摸一张牌。','draw'),
  ('fanjian','反间','出牌阶段限一次，另一角色先猜花色，再获得你的一张随机手牌；若猜错，受到你造成的1点伤害。','active')]),
 ('daqiao','大乔','wu',3,'female',[
  ('guose','国色','可把一张方块手牌或装备当乐不思蜀使用。','convert'),
  ('liuli','流离','成为杀的目标时，可弃一张手牌或装备，将杀转移给你攻击范围内、且不是出杀者的另一合法角色。','targeted')]),
 ('luxun','陆逊','wu',3,'male',[
  ('qianxun','谦逊','锁定技：不能成为顺手牵羊或乐不思蜀的目标。','passive'),
  ('lianying','连营','失去最后一张手牌后，可摸一张牌。','hand_empty')]),
 ('sunshangxiang','孙尚香','wu',3,'female',[
  ('jieyin','结姻','出牌阶段限一次，弃两张手牌，与一名已受伤的其他男性角色各回复1点体力。','active'),
  ('xiaoji','枭姬','每失去一张装备区的牌后，可摸两张牌。','equipment_lost')]),
 ('huatuo','华佗','qun',3,'male',[
  ('jijiu','急救','自己的回合之外，可把一张红色手牌或装备当桃使用。','convert'),
  ('qingnang','青囊','出牌阶段限一次，弃一张手牌，让任意一名已受伤角色回复1点体力。','active')]),
 ('lvbu','吕布','qun',4,'male',[
  ('wushuang','无双','锁定技：杀需目标连续打出两张闪；决斗中，对方每次需连续打出两张杀。','passive')]),
 ('diaochan','貂蝉','qun',3,'female',[
  ('lijian','离间','出牌阶段限一次，弃一张手牌或装备，令两名其他男性角色进行一次决斗。','active'),
  ('biyue','闭月','结束阶段可摸一张牌。','finish')]),
]
from sanguosha_expansion_catalog import HERO_ROWS as EXPANSION_HERO_ROWS
HERO_ROWS += EXPANSION_HERO_ROWS
HEROES = [dict(id=i+1,key=r[0],name=r[1],kingdom=r[2],hp=r[3],gender=r[4],
              skills=[dict(zip(('key','name','description','timing'),s)) for s in r[5]]) for i,r in enumerate(HERO_ROWS)]
HERO_BY_KEY = {h['key']:h for h in HEROES}
# Presentation order is separate from permanent IDs and source/audio scopes.
KINGDOM_ORDER = ('wei','shu','wu','qun')
DISPLAY_HEROES = sorted(HEROES,key=lambda h:(KINGDOM_ORDER.index(h['kingdom']),h['id']))
# Shared skills (e.g. Mashu) keep their original command IDs and description.
SKILLS = {}
for h in HEROES:
    for s in h['skills']:
        if s['key'] not in SKILLS:
            SKILLS[s['key']] = dict(s,hero=h['key'],id=len(SKILLS)+1)

# 每一行按 A～K 顺序；标准牌每点两张，附加四张 EX。
STANDARD = {
 'heart': '桃园结义/万箭齐发 闪/闪 桃/五谷丰登 桃/五谷丰登 麒麟弓/赤兔 桃/乐不思蜀 桃/无中生有 桃/无中生有 桃/无中生有 杀/杀 杀/无中生有 桃/过河拆桥 闪/爪黄飞电',
 'spade': '决斗/闪电 雌雄双股剑/八卦阵 过河拆桥/顺手牵羊 过河拆桥/顺手牵羊 青龙偃月刀/绝影 乐不思蜀/青釭剑 杀/南蛮入侵 杀/杀 杀/杀 杀/杀 顺手牵羊/无懈可击 过河拆桥/丈八蛇矛 南蛮入侵/大宛',
 'diamond': '诸葛连弩/决斗 闪/闪 闪/顺手牵羊 闪/顺手牵羊 闪/贯石斧 杀/闪 杀/闪 杀/闪 杀/闪 杀/闪 闪/闪 桃/方天画戟 杀/紫骍',
 'club': '决斗/诸葛连弩 杀/八卦阵 杀/过河拆桥 杀/过河拆桥 杀/的卢 杀/乐不思蜀 杀/南蛮入侵 杀/杀 杀/杀 杀/杀 杀/杀 借刀杀人/无懈可击 借刀杀人/无懈可击',
}
EX = [('heart',12,'闪电'),('spade',2,'寒冰剑'),('diamond',12,'无懈可击'),('club',2,'仁王盾')]
MANEUVERING = {
 'heart': '无懈可击 火攻 火攻 火杀 桃 桃 火杀 闪 闪 火杀 闪 闪 无懈可击',
 'club': '白银狮子 藤甲 酒 兵粮寸断 雷杀 雷杀 雷杀 雷杀 酒 铁索连环 铁索连环 铁索连环 铁索连环',
 'spade': '古锭刀 藤甲 酒 雷杀 雷杀 雷杀 雷杀 雷杀 酒 兵粮寸断 铁索连环 铁索连环 无懈可击',
 'diamond': '朱雀羽扇 桃 桃 火杀 火杀 闪 闪 闪 酒 闪 闪 火攻 骅骝',
}

IDENTITIES = {
 5: ('lord','loyalist','rebel','rebel','renegade'),
 6: ('lord','loyalist','rebel','rebel','rebel','renegade'),
 7: ('lord','loyalist','loyalist','rebel','rebel','rebel','renegade'),
 8: ('lord','loyalist','loyalist','rebel','rebel','rebel','rebel','renegade'),
}
ROLE_NAMES = {'lord':'主公','loyalist':'忠臣','rebel':'反贼','renegade':'内奸','red':'红队','blue':'蓝队','unknown':'?'}
ROLE_COLORS = {'lord':'gold','loyalist':'yellow','rebel':'red','renegade':'light_purple','red':'red','blue':'aqua','unknown':'gray'}


def deck():
    result=[]
    def add(suit,rank,name,package):
        c=BY_NAME[name]
        result.append(dict(c,id=len(result)+1,suit=SUITS.index(suit),rank=rank,
                           red=int(suit in ('heart','diamond')),package=package,
                           label=f'{name}({SUIT_CHARS[SUITS.index(suit)]}{RANKS[rank]})'))
    for suit,rows in STANDARD.items():
        assert len(rows.split())==13
        for rank,pair in enumerate(rows.split(),1):
            for name in pair.split('/'):add(suit,rank,name,'standard')
    for suit,rank,name in EX:add(suit,rank,name,'ex')
    for suit,rows in MANEUVERING.items():
        assert len(rows.split())==13
        for rank,name in enumerate(rows.split(),1):add(suit,rank,name,'maneuvering')
    assert len(result)==160
    assert Counter(c['suit'] for c in result)=={0:40,1:40,2:40,3:40}
    return result


if __name__=='__main__':
    print(f'{len(HEROES)} heroes; {len(SKILLS)} skills; {len(CARDS)} card faces; {len(deck())} physical cards')
