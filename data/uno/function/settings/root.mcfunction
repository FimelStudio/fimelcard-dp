# 原中文：["比赛模式\n"]
data modify storage uno:settings mode_row set value {"translate":"fimel_card.game.11.uno.settings.root.text_001","fallback":"比赛模式\n","color":"white","extra":[]}
# 原中文：["单局"]
function uno:settings/choice {"key":"mode","row":"mode_row","value":0,"code":1000,"label":{"translate":"fimel_card.game.11.uno.settings.root.label_001","fallback":"单局"}}
# 原中文：["固定局数"]
function uno:settings/choice {"key":"mode","row":"mode_row","value":1,"code":1001,"label":{"translate":"fimel_card.game.11.uno.settings.root.label_002","fallback":"固定局数"}}
# 原中文：["目标积分"]
function uno:settings/choice {"key":"mode","row":"mode_row","value":2,"code":1002,"label":{"translate":"fimel_card.game.11.uno.settings.root.label_003","fallback":"目标积分"}}
# 原中文：["固定局数（固定局数积分赛）\n"]
data modify storage uno:settings rounds_row set value {"translate":"fimel_card.game.11.uno.settings.root.text_002","fallback":"固定局数（固定局数积分赛）\n","color":"white","extra":[]}
# 原中文：["−5"]
function uno:settings/step {"key":"rounds","row":"rounds_row","offset":2000,"delta":-5,"min":1,"max":32,"label":{"text":"−5"}}
# 原中文：["−1"]
function uno:settings/step {"key":"rounds","row":"rounds_row","offset":2000,"delta":-1,"min":1,"max":32,"label":{"text":"−1"}}
# 原中文：["  $(rounds) 局  "]
$data modify storage uno:settings rounds_row.extra append value {"translate":"fimel_card.game.11.uno.settings.root.text_003","fallback":"  %1$s 局  ","with":[{"translate":"$(rounds)","fallback":"$(rounds)"}],"color":"gold","bold":true}
# 原中文：["+1"]
function uno:settings/step {"key":"rounds","row":"rounds_row","offset":2000,"delta":1,"min":1,"max":32,"label":{"text":"+1"}}
# 原中文：["+5"]
function uno:settings/step {"key":"rounds","row":"rounds_row","offset":2000,"delta":5,"min":1,"max":32,"label":{"text":"+5"}}
# 原中文：["目标积分（目标积分赛）\n"]
data modify storage uno:settings target_row set value {"translate":"fimel_card.game.11.uno.settings.root.text_004","fallback":"目标积分（目标积分赛）\n","color":"white","extra":[]}
# 原中文：["−500"]
function uno:settings/step {"key":"target_hundreds","row":"target_row","offset":3000,"delta":-5,"min":1,"max":10,"label":{"text":"−500"}}
# 原中文：["−100"]
function uno:settings/step {"key":"target_hundreds","row":"target_row","offset":3000,"delta":-1,"min":1,"max":10,"label":{"text":"−100"}}
# 原中文：["  $(target) 分  "]
$data modify storage uno:settings target_row.extra append value {"translate":"fimel_card.game.11.uno.settings.root.text_005","fallback":"  %1$s 分  ","with":[{"translate":"$(target)","fallback":"$(target)"}],"color":"gold","bold":true}
# 原中文：["+100"]
function uno:settings/step {"key":"target_hundreds","row":"target_row","offset":3000,"delta":1,"min":1,"max":10,"label":{"text":"+100"}}
# 原中文：["+500"]
function uno:settings/step {"key":"target_hundreds","row":"target_row","offset":3000,"delta":5,"min":1,"max":10,"label":{"text":"+500"}}
# 原中文：["自动喊 UNO\n"]
data modify storage uno:settings auto_row set value {"translate":"fimel_card.game.11.uno.settings.root.text_006","fallback":"自动喊 UNO\n","color":"white","extra":[]}
# 原中文：["手动喊"]
function uno:settings/choice {"key":"auto","row":"auto_row","value":0,"code":4000,"label":{"translate":"fimel_card.game.11.uno.settings.root.label_004","fallback":"手动喊"}}
# 原中文：["自动喊"]
function uno:settings/choice {"key":"auto","row":"auto_row","value":1,"code":4001,"label":{"translate":"fimel_card.game.11.uno.settings.root.label_005","fallback":"自动喊"}}
# 原中文：["+4 质疑\n"]
data modify storage uno:settings challenge_row set value {"translate":"fimel_card.game.11.uno.settings.root.text_007","fallback":"+4 质疑\n","color":"white","extra":[]}
# 原中文：["允许质疑"]
function uno:settings/choice {"key":"challenge","row":"challenge_row","value":1,"code":5001,"label":{"translate":"fimel_card.game.11.uno.settings.root.label_006","fallback":"允许质疑"}}
# 原中文：["禁止违规 +4"]
function uno:settings/choice {"key":"challenge","row":"challenge_row","value":0,"code":5000,"label":{"translate":"fimel_card.game.11.uno.settings.root.label_007","fallback":"禁止违规 +4"}}
# 原中文：["抓 UNO 时长（手动喊 UNO）\n"]
data modify storage uno:settings window_row set value {"translate":"fimel_card.game.11.uno.settings.root.text_008","fallback":"抓 UNO 时长（手动喊 UNO）\n","color":"white","extra":[]}
# 原中文：["−1"]
function uno:settings/step {"key":"seconds","row":"window_row","offset":6000,"delta":-1,"min":1,"max":5,"label":{"text":"−1"}}
# 原中文：["  $(seconds) 秒  "]
$data modify storage uno:settings window_row.extra append value {"translate":"fimel_card.game.11.uno.settings.root.text_009","fallback":"  %1$s 秒  ","with":[{"translate":"$(seconds)","fallback":"$(seconds)"}],"color":"gold","bold":true}
# 原中文：["+1"]
function uno:settings/step {"key":"seconds","row":"window_row","offset":6000,"delta":1,"min":1,"max":5,"label":{"text":"+1"}}
function uno:settings/root_show with storage uno:settings
