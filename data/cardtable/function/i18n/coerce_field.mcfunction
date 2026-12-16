# 原中文：只将显示用字符串包装为翻译组件，不处理分数、座位和规则参数。
$data modify storage cardtable:i18n value set from $(source) $(target) $(path)
function cardtable:i18n/coerce
$data modify $(source) $(target) $(path) set from storage cardtable:i18n component
