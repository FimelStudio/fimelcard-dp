"""Japanese localization reviewed against the resource pack's Chinese text.

Only stored full phrases and documented label composition are accepted.
English is never a fallback for an untranslated Chinese sentence.
"""
from functools import lru_cache
from pathlib import Path
import json,re

ROOT=Path(__file__).resolve().parent/'i18n/japanese'
CJK=re.compile(r'[\u3400-\u9fff]')
GAME_NAMES={
 '三国杀':'三国殺','花火':'花火','情书':'ラブレター','璀璨宝石':'宝石の煌き',
 '阿瓦隆':'レジスタンス：アヴァロン','谍报风云':'デクリプト','骷髅牌':'スカル',
 '胡闹运动会':'マジカル・アスリート','卡坦岛':'カタン','命悬一线':'ito',
 '国际象棋':'チェス','中国象棋':'シャンチー','五子棋':'五目並べ','围棋':'囲碁',
 '斗地主':'闘地主','掼蛋':'掼蛋','飞行棋':'飛行棋','出包魔法师':'アブラカ…ワット？',
 '瞎掰王':'知ったかぶり王','临界点':'臨界点','问非所答':'かみ合わない答え',
 '赌命德州扑克':'命がけのテキサスホールデム','Fast Card':'Fast Card','UNO':'UNO',
}
LABELS={
 '关闭':'閉じる','返回':'戻る','返回游戏':'ゲームに戻る','游戏设置':'ゲーム設定','游戏规则':'遊び方',
 '牌桌皮肤':'卓の外観','椅子数量':'座席数','开启':'有効','关闭规则':'遊び方を閉じる',
 '确定':'決定','确认':'確認','取消':'取消','选择':'選択','未选择':'未選択','等待':'待機中',
 '普通':'通常','默认':'標準','随机':'無作為','全部':'すべて','合作':'協力','对抗':'対戦',
 '白色':'白','黑色':'黒','红色':'赤','蓝色':'青','绿色':'緑','黄色':'黄','紫色':'紫','橙色':'橙',
 '白方':'白側','黑方':'黒側','红方':'赤側','蓝方':'青側','红队':'赤組','蓝队':'青組',
 '黑桃':'スペード','红桃':'ハート','红心':'ハート','梅花':'クラブ','方块':'ダイヤ',
 'Joker':'ジョーカー','小王':'小ジョーカー','大王':'大ジョーカー',
 '单张':'１枚出し','对子':'ペア','三张':'３枚組','顺子':'連番','连对':'連続ペア','炸弹':'爆弾',
 '手牌':'手札','弃牌堆':'捨て札','牌堆':'山札','牌背':'裏面','未公开':'非公開',
 '胜利':'勝利','失败':'敗北','平局':'引き分け','胜者':'勝者','无':'なし',
 '歪浪Ylong':'歪浪Ylong','水晶Cesmos':'水晶Cesmos','橙子炒面包':'橙子炒面包',
 '人':'人','秒':'秒','点击发送':'押して送信','点击图标选择游戏；悬停查看人数。':'遊ぶゲームの図柄を選んでください。重ねると人数が表示されます。',
 '发送表情包':'スタンプを送る','发送语音':'音声を送る','表情包':'スタンプ','语音':'音声',
 '返回分类':'種類選択に戻る','下一页':'次のページ','上一页':'前のページ','返回游戏设置':'ゲーム設定に戻る',
 '游戏种类：':'ゲームの種類：','游戏人数：':'参加人数：','选择游戏':'ゲーム選択',
 '已选择：':'選択中：','牌桌':'ゲーム卓','规则介绍':'遊び方','三国杀':'三国殺',
 '身份':'身分戦','团战':'陣営戦','需八座桌，':'８人卓が必要・','仅八座桌':'８人卓のみ','人机':'CPU',
 '4人桌':'４人卓','8人桌':'８人卓','数据包':'データパック',
}

@lru_cache(None)
def phrases(namespace):
    result=GAME_NAMES|LABELS
    proper=json.loads((ROOT/'proper_names.json').read_text(encoding='utf8'))
    result.update({k:v for k,v in proper.items() if namespace=='sanguosha' or len(k)>1})
    if namespace=='sanguosha':
        from sanguosha_catalog import HEROES,CARDS,SKILLS
        for item in list(CARDS.values())+list(SKILLS.values())+HEROES:
            result[item['name']]=proper.get(item['name'],item['name'])
    for name in (namespace,'common'):
        path=ROOT/(name+'.json')
        if path.is_file():result.update(json.loads(path.read_text(encoding='utf8')))
    result.update({name:value for name,value in proper.items() if namespace=='sanguosha' or len(name)>1})
    overrides=ROOT/'overrides.json'
    if overrides.exists():result.update(json.loads(overrides.read_text(encoding='utf8')).get(namespace,{}))
    # Deterministic labels for finite repeated card/amount controls. These
    # patterns do not translate arbitrary prose or gameplay identifiers.
    if namespace=='catan':
        resources={'木材':'木材','砖块':'レンガ','羊毛':'羊毛','粮食':'小麦','矿石':'鉱石'}
        for chinese,japanese in resources.items():
            for prefix,translated in [('弃 ','捨てる：'),('给 ','渡す：'),('索 ','求める：')]:
                for suffix in (' +',' −'):result[prefix+chinese+suffix]=translated+japanese+suffix
            for prefix,translated in [('支付 ','支払う：'),('换取 ','受け取る：'),('第一张 ','１枚目：'),('第二张 ','２枚目：'),('垄断 ','独占：')]:
                result[prefix+chinese]=translated+japanese
            result[chinese+'〔%1$s选择〕']=japanese+'〔%1$sで選択〕'
        result['确认垄断〔%1$s〕']='独占を確定〔%1$s〕'
    if namespace=='love_letter':
        names=['密偵','兵士','僧侶','男爵','侍女','王子','大臣','王','伯爵夫人','姫']
        for index,name in enumerate(['间谍','侍卫','牧师','男爵','侍女','王子','大臣','国王','女爵','公主']):
            for suffix in ('','：'):result[str(index)+' · '+name+suffix]=str(index)+'・'+names[index]+('：' if suffix else '')
    if namespace=='hanabi':
        for index in range(1,6):result['彩色'+str(index)]='虹色'+str(index)
    reviewed_labels={
      'doudizhu':{'不叫':'見送る','不出':'パス','叫地主':'地主を引き受ける','橙队':'橙組','青队':'水色組','对':'ペア'},
      'guandan':{'第':'第','队获胜':'組の勝利','贡还牌':'献上と返礼','级牌':'級札','不出':'パス'},
      'wenfei':{'数字':'数字','动物':'動物','食物':'食べ物','物品':'物','名人':'有名人'},
      'critical_point':{'票':'票'},
      'uno':{'未知牌':'不明のカード','变色':'色変更','单局':'１局勝負','手动喊':'手動宣言','自动喊':'自動宣言','红':'赤','黄':'黄','绿':'緑','蓝':'青','摸一张':'１枚引く'},
      'weiqi':{'落子中':'着手中','木色':'木目','不贴目':'コミなし','停一手':'パス','列':'列','行':'行','落子':'着手','上一手':'前の手','下一手':'次の手'},
      'chess':{'白':'白','黑':'黒','走子中':'手番中','将军':'チェック','木色':'木目','翡翠玉':'翡翠'},
      'xiangqi':{'红':'赤','黑':'黒','走子中':'手番中','将军':'王手','木色':'木目','揭棋':'揭棋（覆面駒）'},
      'bullshit':{'红鲱鱼':'レッド・ヘリング','拿拿龙':'拿拿龍','不觉闷':'不覚悶','老鼻子':'老鼻子','二刈子':'二刈子','白席人':'白席人','错金银':'金銀象嵌','色心':'色中心','干尸化':'ミイラ化','飞白':'飛白','客逝':'客逝','腹诽':'腹誹','自噬':'自食作用','肉蒲团':'肉蒲団','泰西斯':'テティス'}
    }
    result.update(reviewed_labels.get(namespace,{}))
    if namespace in ('chess','xiangqi'):
        pieces=({'兵':'ポーン','马':'ナイト','象':'ビショップ','车':'ルーク','后':'クイーン','王':'キング','国王':'キング','王后':'クイーン','皇后':'クイーン'} if namespace=='chess'
                else {'帅':'帥','将':'将','士':'士','仕':'仕','象':'象','相':'相','马':'馬','车':'車','炮':'炮','砲':'炮','兵':'兵','卒':'卒'})
        for source,name in pieces.items():
            result[source]=name
            for color,label in [('白','白'),('黑','黒'),('红','赤')]:result[color+source]=label+'の'+name
    for source in list(result):
        admin=re.fullmatch(r'有命令权限的管理员可在同维度牌桌8格内执行 (/function [a-z_]+:admin/abort)，中止最近一场本游戏并保留牌桌。普通玩家通过桌边菜单和游戏操作物游玩。',source)
        if admin:result[source]='管理者は、同じディメンションの卓から８ブロック以内で '+admin[1]+' を実行すると、最も近い対局を中止して卓を残せます。通常のプレイヤーは卓のメニューと操作用アイテムを使ってください。'
    if namespace=='sanguosha':
        review=json.loads((ROOT/'sanguosha_rules.json').read_text(encoding='utf8'))
        corrections=dict(review['labels'])
        for group,items in [('cards',CARDS.values()),('skills',SKILLS.values())]:
            for item in items:
                corrections[item['description']]=review[group][item['key']]
                if group=='skills':
                    label='【'+item['name']+'】'
                    for prefix in ('','\n',' '):
                        corrections[prefix+item['description']]=prefix+review[group][item['key']]
                        corrections[prefix+label+item['description']]=prefix+'【'+proper.get(item['name'],item['name'])+'】'+review[group][item['key']]
                        corrections[prefix+label+' '+item['description']]=prefix+'【'+proper.get(item['name'],item['name'])+'】 '+review[group][item['key']]
        result.update(corrections)
        # Reconstruct full inspection paragraphs and metadata from their
        # Japanese semantic sources rather than stale automatic drafts.
        for source in list(result):
            if '\n' in source:
                rows=source.split('\n')
                if all(row in result or not CJK.search(row) for row in rows):
                    result[source]='\n'.join(result.get(row,row) for row in rows)
    wording=json.loads((ROOT/'wording.json').read_text(encoding='utf8'))
    for source,value in result.items():
        for group in ('common',namespace):
            for original,replacement in wording.get(group,{}).items():value=value.replace(original,replacement)
        result[source]=value
    return result


@lru_cache(None)
def translate(namespace,chinese):
    words=phrases(namespace)
    if chinese in words:return words[chinese]
    if not CJK.search(chinese):return chinese
    if '\n' in chinese:
        rows=[translate(namespace,row) for row in chinese.split('\n')]
        if all(row is not None for row in rows):return '\n'.join(rows)
    match=re.fullmatch(r'表情 (\d+) · 点击发送',chinese)
    if match:return 'スタンプ '+match[1]+'・押して送信'
    # Labels may combine a reviewed game name, card name, suit, numeric value,
    # or icon. A sentence containing any unreviewed Chinese is rejected.
    pattern='|'.join(map(re.escape,sorted(words,key=len,reverse=True)))
    candidate=re.sub(pattern,lambda m:words[m[0]],chinese)
    # Japanese kanji in reviewed replacements must not be mistaken for missing
    # Chinese. Check unmatched source spans instead of the result's script.
    remainder=re.sub(pattern,'',chinese)
    if CJK.search(remainder):return None
    return candidate


def required(chinese,namespace='sanguosha'):
    result=translate(namespace,chinese)
    if result is None:raise ValueError('Missing Japanese phrase: '+repr(chinese))
    return result


def paragraph_rows(text,width=36):
    """Wrap full Japanese paragraphs without leading closing punctuation."""
    closing=set('、。，．！？：；）］｝〉》」』】ぁぃぅぇぉっゃゅょゎァィゥェォッャュョヮー々')
    opening=set('（［｛〈《「『【')
    result=[]
    for paragraph in text.split('\n'):
        while len(paragraph)>width:
            end=width
            while end>1 and (paragraph[end] in closing or paragraph[end-1] in opening):end-=1
            result.append(paragraph[:end]);paragraph=paragraph[end:]
        result.append(paragraph)
    return result


def template(record):
    if record['namespace']=='sanguosha' and record.get('kind')=='layout':
        if 'ja_jp' not in record:raise ValueError('Japanese layout not generated: '+record['key'])
        return record['ja_jp']
    import i18n
    chinese=i18n.language_template(record,'zh_cn')
    result=translate(record['namespace'],chinese)
    if result is None:raise ValueError('Japanese review required: '+record['key']+' '+repr(chinese))
    # Preserve numbered arguments even when Japanese changes their order.
    arguments=lambda s:sorted(re.findall(r'(?<!%)%(\d+)\$s',s))
    if arguments(chinese)!=arguments(result):raise ValueError('Japanese arguments changed: '+record['key'])
    for name in ('Fimel Card','Fimel Studio','Minecraft','Fast Card','UNO','BetterTitle'):
        if name in chinese and name not in result:raise ValueError('Japanese product name changed: '+record['key']+' '+name)
    if chinese=='关闭' and 'settings' in record.get('context',''):return '無効'
    return result
