# 保存到当前牌桌控制器；仅将动态索引用于宏，不把词语拼入命令。
data modify entity @s data.decrypto.keywords set value {}
data modify entity @s data.decrypto.keywords.white set value {"text":"","extra":[{"text":"1 "},{"text":""},{"text":"　2 "},{"text":""},{"text":"　3 "},{"text":""},{"text":"　4 "},{"text":""}]}
data modify storage cardtable:i18n value set from storage decrypto:words selected[0]
function cardtable:i18n/coerce
function cardtable:i18n/clear_content {"source":"entity","target":"@s","path":"data.decrypto.keywords.white.extra[1]"}
data modify entity @s data.decrypto.keywords.white.extra[1] merge from storage cardtable:i18n component
data modify storage cardtable:i18n value set from storage decrypto:words selected[1]
function cardtable:i18n/coerce
function cardtable:i18n/clear_content {"source":"entity","target":"@s","path":"data.decrypto.keywords.white.extra[3]"}
data modify entity @s data.decrypto.keywords.white.extra[3] merge from storage cardtable:i18n component
data modify storage cardtable:i18n value set from storage decrypto:words selected[2]
function cardtable:i18n/coerce
function cardtable:i18n/clear_content {"source":"entity","target":"@s","path":"data.decrypto.keywords.white.extra[5]"}
data modify entity @s data.decrypto.keywords.white.extra[5] merge from storage cardtable:i18n component
data modify storage cardtable:i18n value set from storage decrypto:words selected[3]
function cardtable:i18n/coerce
function cardtable:i18n/clear_content {"source":"entity","target":"@s","path":"data.decrypto.keywords.white.extra[7]"}
data modify entity @s data.decrypto.keywords.white.extra[7] merge from storage cardtable:i18n component
data modify entity @s data.decrypto.keywords.black set value {"text":"","extra":[{"text":"1 "},{"text":""},{"text":"　2 "},{"text":""},{"text":"　3 "},{"text":""},{"text":"　4 "},{"text":""}]}
data modify storage cardtable:i18n value set from storage decrypto:words selected[4]
function cardtable:i18n/coerce
function cardtable:i18n/clear_content {"source":"entity","target":"@s","path":"data.decrypto.keywords.black.extra[1]"}
data modify entity @s data.decrypto.keywords.black.extra[1] merge from storage cardtable:i18n component
data modify storage cardtable:i18n value set from storage decrypto:words selected[5]
function cardtable:i18n/coerce
function cardtable:i18n/clear_content {"source":"entity","target":"@s","path":"data.decrypto.keywords.black.extra[3]"}
data modify entity @s data.decrypto.keywords.black.extra[3] merge from storage cardtable:i18n component
data modify storage cardtable:i18n value set from storage decrypto:words selected[6]
function cardtable:i18n/coerce
function cardtable:i18n/clear_content {"source":"entity","target":"@s","path":"data.decrypto.keywords.black.extra[5]"}
data modify entity @s data.decrypto.keywords.black.extra[5] merge from storage cardtable:i18n component
data modify storage cardtable:i18n value set from storage decrypto:words selected[7]
function cardtable:i18n/coerce
function cardtable:i18n/clear_content {"source":"entity","target":"@s","path":"data.decrypto.keywords.black.extra[7]"}
data modify entity @s data.decrypto.keywords.black.extra[7] merge from storage cardtable:i18n component
