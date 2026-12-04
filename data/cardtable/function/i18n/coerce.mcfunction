# 原中文：将动态显示文字转为翻译组件；玩家输入及数字按原值显示。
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
